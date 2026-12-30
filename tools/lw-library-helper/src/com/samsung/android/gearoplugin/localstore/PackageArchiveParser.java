package com.samsung.android.gearoplugin.localstore;

import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;

import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.util.Locale;
import java.util.zip.ZipEntry;
import java.util.zip.ZipException;
import java.util.zip.ZipFile;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;

/**
 * Validates a user-supplied {@code .wgt} or {@code .tpk} and reads Tizen
 * metadata. Does not copy the file and does not decode images.
 *
 * <p>Watch-face detection looks for a category or metadata token containing
 * {@code wearable_clock}, {@code watchface}, {@code watch-face}, or
 * {@code watch_face}. Anything else with a valid id is {@code app}.
 */
public final class PackageArchiveParser {
    private static final int MAX_MANIFEST_BYTES = 1024 * 1024;
    private static final String CONFIG_XML = "config.xml";
    private static final String TIZEN_MANIFEST = "tizen-manifest.xml";

    private PackageArchiveParser() {
    }

    public static ValidateResult validate(File file) {
        if (file == null) {
            return ValidateResult.fail("missing file");
        }
        if (!file.isFile()) {
            return ValidateResult.fail("not a regular file");
        }
        long len = file.length();
        if (len <= 0L) {
            return ValidateResult.fail("empty file");
        }
        if (len > LocalStorePaths.MAX_PACKAGE_BYTES) {
            return ValidateResult.fail("package exceeds size limit");
        }
        String ext = extensionOf(file.getName());
        if (!"wgt".equals(ext) && !"tpk".equals(ext)) {
            return ValidateResult.fail("unsupported extension");
        }

        ZipFile zip = null;
        try {
            zip = new ZipFile(file);
            String prefer = "tpk".equals(ext) ? TIZEN_MANIFEST : CONFIG_XML;
            String fallback = "tpk".equals(ext) ? CONFIG_XML : TIZEN_MANIFEST;
            ZipEntry entry = findRootEntry(zip, prefer);
            String used = prefer;
            if (entry == null) {
                entry = findRootEntry(zip, fallback);
                used = fallback;
            }
            if (entry == null || entry.isDirectory()) {
                return ValidateResult.fail("missing config.xml or tizen-manifest.xml");
            }
            byte[] xml = readCapped(zip.getInputStream(entry), MAX_MANIFEST_BYTES);
            if (xml == null) {
                return ValidateResult.fail("manifest too large");
            }
            LocalPackageRecord rec = parseManifest(xml);
            if (rec.id.length() == 0) {
                return ValidateResult.fail("missing package id");
            }
            if (!isSafeId(rec.id)) {
                return ValidateResult.fail("package id rejected");
            }
            if (rec.name.length() == 0) {
                rec.name = rec.id;
            }
            if (rec.version.length() == 0) {
                rec.version = "0";
            }
            rec.type = rec.watchfaceHint ? LocalPackageRecord.TYPE_WATCHFACE : LocalPackageRecord.TYPE_APP;
            rec.sourceFormat = TIZEN_MANIFEST.equalsIgnoreCase(entry.getName()) ? "tpk" : "wgt";
            rec.fileName = rec.id + "." + ext;
            rec.sizeBytes = len;
            applyCompatWarning(rec);
            return ValidateResult.ok(rec);
        } catch (ZipException ex) {
            return ValidateResult.fail("not a zip archive");
        } catch (Exception ex) {
            return ValidateResult.fail("unreadable package");
        } finally {
            close(zip);
        }
    }

    static boolean isSafeId(String id) {
        if (id == null || id.length() == 0 || id.length() > 128) {
            return false;
        }
        for (int i = 0; i < id.length(); i++) {
            char c = id.charAt(i);
            boolean ok = (c >= 'a' && c <= 'z')
                    || (c >= 'A' && c <= 'Z')
                    || (c >= '0' && c <= '9')
                    || c == '.' || c == '_' || c == '-';
            if (!ok) {
                return false;
            }
            if (i == 0 && (c == '.' || c == '-' || (c >= '0' && c <= '9'))) {
                return false;
            }
        }
        return true;
    }

    static void applyCompatWarning(LocalPackageRecord rec) {
        rec.compatWarning = "";
        String api = rec.apiVersion;
        if (api == null || api.length() == 0) {
            return;
        }
        int major = leadingInt(api);
        int dot = api.indexOf('.');
        int minor = 0;
        if (dot >= 0 && dot + 1 < api.length()) {
            minor = leadingInt(api.substring(dot + 1));
        }
        if (major > 5 || (major == 5 && minor >= 5)) {
            rec.compatWarning = "api-version " + api + " may not target Gear S3";
        }
    }

    private static int leadingInt(String s) {
        int n = 0;
        int i = 0;
        if (s == null || s.length() == 0 || s.charAt(0) < '0' || s.charAt(0) > '9') {
            return -1;
        }
        while (i < s.length()) {
            char c = s.charAt(i);
            if (c < '0' || c > '9') {
                break;
            }
            n = n * 10 + (c - '0');
            i++;
            if (n > 1000) {
                return n;
            }
        }
        return n;
    }

    private static LocalPackageRecord parseManifest(byte[] xml) throws Exception {
        DocumentBuilderFactory dbf = DocumentBuilderFactory.newInstance();
        dbf.setNamespaceAware(true);
        dbf.setExpandEntityReferences(false);
        try {
            dbf.setFeature("http://apache.org/xml/features/disallow-doctype-decl", true);
        } catch (Exception ignored) {
            // Platform parser may not advertise this feature. Still refuse to
            // expand entities via setExpandEntityReferences(false).
        }
        try {
            dbf.setFeature("http://xml.org/sax/features/external-general-entities", false);
        } catch (Exception ignored) {
        }
        try {
            dbf.setFeature("http://xml.org/sax/features/external-parameter-entities", false);
        } catch (Exception ignored) {
        }
        DocumentBuilder builder = dbf.newDocumentBuilder();
        Document doc = builder.parse(new ByteArrayInputStream(xml));
        Element root = doc.getDocumentElement();
        LocalPackageRecord rec = new LocalPackageRecord();
        if (root != null) {
            walk(root, rec);
        }
        return rec;
    }

    private static void walk(Element el, LocalPackageRecord rec) {
        applyElement(el, rec);
        NodeList kids = el.getChildNodes();
        for (int i = 0; i < kids.getLength(); i++) {
            Node n = kids.item(i);
            if (n instanceof Element) {
                walk((Element) n, rec);
            }
        }
    }

    private static void applyElement(Element el, LocalPackageRecord rec) {
        String local = localName(el);
        if ("manifest".equals(local)) {
            if (rec.id.length() == 0) {
                String pkg = attr(el, "package");
                if (pkg.length() > 0) {
                    rec.id = pkg;
                }
            }
            if (rec.version.length() == 0) {
                String version = attr(el, "version");
                if (version.length() > 0) {
                    rec.version = version;
                }
            }
            if (rec.apiVersion.length() == 0) {
                String api = attr(el, "api-version");
                if (api.length() > 0) {
                    rec.apiVersion = api;
                }
            }
        } else if ("widget".equals(local)) {
            if (rec.version.length() == 0) {
                String version = attr(el, "version");
                if (version.length() > 0) {
                    rec.version = version;
                }
            }
        } else if ("application".equals(local)) {
            String id = attr(el, "id");
            String pkg = attr(el, "package");
            if (id.length() > 0) {
                rec.id = id;
            } else if (pkg.length() > 0 && rec.id.length() == 0) {
                rec.id = pkg;
            }
            if (rec.apiVersion.length() == 0) {
                String req = attr(el, "required_version");
                if (req.length() > 0) {
                    rec.apiVersion = req;
                }
            }
        } else if ("ui-application".equals(local) || "service-application".equals(local)) {
            String appid = attr(el, "appid");
            if (appid.length() > 0) {
                rec.id = appid;
            }
        } else if ("name".equals(local) || "label".equals(local)) {
            if (rec.name.length() == 0) {
                String text = textOf(el);
                if (text.length() > 0) {
                    rec.name = text;
                }
            }
        } else if ("icon".equals(local)) {
            if (rec.iconPath.length() == 0) {
                String src = attr(el, "src");
                if (src.length() == 0) {
                    src = textOf(el);
                }
                rec.iconPath = src;
            }
        } else if ("category".equals(local)) {
            if (isWatchfaceToken(attr(el, "name"))) {
                rec.watchfaceHint = true;
            }
        } else if ("metadata".equals(local)) {
            if (isWatchfaceToken(attr(el, "key")) || isWatchfaceToken(attr(el, "value"))) {
                rec.watchfaceHint = true;
            }
        }
    }

    static boolean isWatchfaceToken(String value) {
        if (value == null || value.length() == 0) {
            return false;
        }
        String s = value.toLowerCase(Locale.US);
        return s.indexOf("wearable_clock") >= 0
                || s.indexOf("watchface") >= 0
                || s.indexOf("watch-face") >= 0
                || s.indexOf("watch_face") >= 0;
    }

    private static String localName(Element el) {
        String local = el.getLocalName();
        if (local == null || local.length() == 0) {
            local = el.getNodeName();
            int colon = local.indexOf(':');
            if (colon >= 0) {
                local = local.substring(colon + 1);
            }
        }
        return local;
    }

    private static String attr(Element el, String name) {
        String v = el.getAttribute(name);
        if (v == null) {
            return "";
        }
        return v.trim();
    }

    private static String textOf(Element el) {
        String t = el.getTextContent();
        if (t == null) {
            return "";
        }
        return t.trim();
    }

    private static ZipEntry findRootEntry(ZipFile zip, String name) {
        ZipEntry direct = zip.getEntry(name);
        if (direct != null && isRootName(direct.getName())) {
            return direct;
        }
        java.util.Enumeration<? extends ZipEntry> entries = zip.entries();
        while (entries.hasMoreElements()) {
            ZipEntry z = entries.nextElement();
            String n = z.getName();
            if (isRootName(n) && n.equalsIgnoreCase(name)) {
                return z;
            }
        }
        return null;
    }

    private static boolean isRootName(String name) {
        return name != null
                && name.indexOf('/') < 0
                && name.indexOf('\\') < 0
                && name.indexOf("..") < 0;
    }

    private static String extensionOf(String name) {
        int dot = name.lastIndexOf('.');
        if (dot < 0 || dot == name.length() - 1) {
            return "";
        }
        return name.substring(dot + 1).toLowerCase(Locale.US);
    }

    /** @return bytes, or null if the stream exceeds {@code max} */
    private static byte[] readCapped(InputStream in, int max) throws IOException {
        try {
            byte[] buf = new byte[4096];
            int total = 0;
            java.io.ByteArrayOutputStream bos = new java.io.ByteArrayOutputStream();
            int n;
            while ((n = in.read(buf)) >= 0) {
                total += n;
                if (total > max) {
                    return null;
                }
                bos.write(buf, 0, n);
            }
            return bos.toByteArray();
        } finally {
            try {
                in.close();
            } catch (IOException ignored) {
            }
        }
    }

    private static void close(ZipFile zip) {
        if (zip != null) {
            try {
                zip.close();
            } catch (IOException ignored) {
            }
        }
    }
}
