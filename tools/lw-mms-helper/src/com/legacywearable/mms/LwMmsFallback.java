package com.legacywearable.mms;

import android.content.Context;
import android.content.pm.PackageManager;
import android.os.Build;
import android.util.Log;

import com.samsung.accessory.saproviders.samessage.SAAccessoryConfig;
import com.samsung.accessory.saproviders.samessage.sync.SASapServiceManager;
import com.samsung.accessory.saproviders.samessage.transaction.SAMmsMessageSender;
import com.samsung.accessory.saproviders.samessage.utils.SAMessageDefaultChecker;
import com.samsung.accessory.saproviders.samessage.utils.SAMessagePermissionCheck;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;

/**
 * Handles MMS send requests from the watch when the plugin has no working MMS sender.
 * A text-only message to one phone number goes out through the stock SMS path.
 * Anything else is reported to the watch as failed.
 */
public final class LwMmsFallback {
    private static final String TAG = "LwMmsFallback";
    private static final String[] COPY_KEYS = {"correlationTag", "objectId", "creator"};

    private LwMmsFallback() {}

    /** Returns true when the request was handled and the stock sender must be skipped. */
    public static boolean handle(Context context, String path) {
        try {
            if (context == null || path == null || keepStock(context)) return false;
        } catch (Throwable t) {
            Log.w(TAG, "check failed, using stock sender", t);
            return false;
        }

        JSONObject req;
        int msgId;
        long sendId;
        int simId;
        try {
            req = new JSONObject(read(path));
            msgId = req.getInt("msgid");
            sendId = req.getLong("sendId");
            simId = req.getInt("simId");
        } catch (Throwable t) {
            Log.w(TAG, "unreadable request, using stock sender", t);
            return false;
        }

        String sms = null;
        try {
            sms = toSmsRequest(context, req, msgId, sendId, simId);
        } catch (Throwable t) {
            Log.w(TAG, "could not prepare SMS", t);
        }

        if (sms != null) {
            try {
                if (SASapServiceManager.lwSendSmsRequest(sms)) {
                    Log.i(TAG, "sent MMS request " + msgId + " as SMS");
                    new File(path).delete();
                    return true;
                }
                Log.w(TAG, "SMS path refused request " + msgId);
            } catch (Throwable t) {
                Log.w(TAG, "SMS path failed", t);
            }
        }

        try {
            SAMmsMessageSender sender = new SAMmsMessageSender(path);
            sender.initData(context);
            sender.messageFailedToSend();
            Log.i(TAG, "reported MMS request " + msgId + " as failed");
        } catch (Throwable t) {
            Log.w(TAG, "could not report failure", t);
        }
        return true;
    }

    private static boolean keepStock(Context context) {
        SAMessageDefaultChecker checker = SAMessageDefaultChecker.getInstance(context);
        if (checker.isPreloadAndroidMessageDefault()) {
            return SAMessagePermissionCheck.hasExternalMessagingApiPermissionCheck();
        }
        // Same condition under which SASmsMessageSender hands SMS to Samsung Messages.
        return checker.isSamsungMessageDefault(checker.getDefaultSmsPackage())
                && SAAccessoryConfig.isSecDevice() && SAAccessoryConfig.isOverPeaceDevice();
    }

    private static String toSmsRequest(Context context, JSONObject req, int msgId, long sendId, int simId)
            throws Exception {
        String body = req.optString("body", "");
        if (body.trim().isEmpty()) return skip("no text");

        JSONObject att = req.getJSONObject("attachmentList");
        JSONArray files = att.optJSONArray("fileList");
        if (att.optInt("fileNum", 0) > 0 || (files != null && files.length() > 0)) return skip("has attachment");

        String to;
        if (SAAccessoryConfig.getEnableSupportGroupMMS()) {
            JSONArray list = req.getJSONArray("phoneNumber");
            if (list.length() != 1) return skip(list.length() + " recipients");
            to = list.getJSONObject(0).optString("number", "");
        } else {
            to = req.optString("recipients", "");
        }
        to = to.trim();
        if (!to.matches("\\+?[0-9 ().\\-]*[0-9][0-9 ().\\-]*")) return skip("recipient is not one phone number");

        if (!SAMessagePermissionCheck.hasSMSReadPermissionCheck()) return skip("no READ_SMS");
        if (Build.VERSION.SDK_INT >= 23
                && context.checkSelfPermission("android.permission.SEND_SMS") != PackageManager.PERMISSION_GRANTED) {
            return skip("no SEND_SMS");
        }

        JSONObject sms = new JSONObject();
        sms.put("action", "send_message");
        sms.put("recipients", to);
        sms.put("body", body);
        sms.put("msgid", msgId);
        sms.put("sendId", sendId);
        sms.put("simId", simId);
        for (String k : COPY_KEYS) {
            if (req.has(k) && !req.isNull(k)) sms.put(k, req.getString(k));
        }
        return sms.toString();
    }

    private static String skip(String why) {
        Log.i(TAG, "not sending as SMS: " + why);
        return null;
    }

    private static String read(String path) throws Exception {
        FileInputStream in = new FileInputStream(path);
        try {
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
            return out.toString("UTF-8");
        } finally {
            in.close();
        }
    }
}
