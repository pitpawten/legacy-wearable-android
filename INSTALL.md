# Legacy Wearable setup guide

*Alpha release. Download the [latest Manager APK](https://github.com/pitpawten/legacy-wearable-android/releases/latest) or [`releases/legacy-wearable-setup-signed.apk`](releases/legacy-wearable-setup-signed.apk).*

Legacy Wearable connects a Gear S3 to a modern Samsung phone. It runs alongside the official Galaxy Wearable app, so you can keep using that for your Buds or a newer Galaxy Watch. This guide covers the alpha release. Legacy Wearable is not affiliated with or supported by Samsung.

Don't rely on SOS or other emergency features in this alpha.

## Before you start

- A **Samsung Galaxy phone** and a charged **Gear S3**. Keep them close together and turn on Bluetooth on the phone.
- Keep the official **Galaxy Wearable** app installed if you use it for Buds or a newer watch.
- If your Gear S3 is connected to another phone, disconnect it from that phone first.
- If **Auto Blocker** is on, Samsung will block the install. Turn it off in **Settings → Security and privacy → Auto Blocker**.
- Screenshots are from a Galaxy Z Fold7 on Android 17. Wording and layout may differ a little on your phone.

## Install Legacy Wearable Manager

### 1. Install the APK

Download [`legacy-wearable-setup-signed.apk`](releases/legacy-wearable-setup-signed.apk) to your phone and open it from your browser or file manager. If Android asks, allow that app to install unknown apps. Then tap **Install**.

![Install Legacy Wearable Manager](install/images/01-install-manager.png)

### 2. Get past the Play Protect check

Google Play Protect may show **App scan recommended** because the app comes from outside the Play Store. Tap **Scan app**, or **Install without scanning**. Your phone may ask for your fingerprint or PIN.

When the install finishes, tap **Open**.

![Play Protect scan prompt](install/images/02-scan-recommended.png)

## Install the three components

### 3. Start the install

Manager lists the three components Legacy Wearable needs:

- **Legacy Wearable App** is the app you open to pair your watch.
- **Legacy Plugin** runs the watch's home screen and settings.
- **Legacy Accessory** handles the Bluetooth connection and file transfers.

All three are required. Tap **Install All Missing**.

![Manager before anything is installed](install/images/03-install-all-missing.png)

### 4. Allow Manager to install apps

Turn on **Allow permission**, then go back. The install continues on its own. If it doesn't, tap **Install All Missing** again.

![Allow Manager to install apps](install/images/04-allow-installs.png)

### 5. Confirm each install

Manager installs one component at a time, starting with **Legacy Accessory**. Tap **Install** when asked.

If Play Protect shows **Unsafe app blocked**, tap **Install anyway**. On some phones you need to tap **More details** first. This warning appears because the components are built for an earlier version of Android. You may see **App scan recommended** here too.

After each component installs, it asks for permissions (steps 6 to 8). Then Manager moves on to the next one. Stay in Manager until all three are done.

![Confirm the install](install/images/05-install-component.png) ![Tap Install anyway](install/images/06-unsafe-app-blocked.png)

## Grant permissions

### 6. Legacy Accessory (1 of 3)

Tap **Continue** and allow each permission Android asks for:

- **Location:** leave **Precise** selected and choose **While using the app**.
- **Nearby devices**
- **Notifications**

Android keeps permissions separate for each app, so some prompts repeat for every component.

![Legacy Accessory permissions](install/images/07-perms-accessory.png)

### 7. Legacy Wearable App (2 of 3)

The install prompt calls this one **Legacy Wearable**. Tap **Continue** and allow **Location**, **Nearby devices**, **Notifications**, and **Phone**.

![Legacy Wearable App permissions](install/images/08-perms-wearable.png)

### 8. Legacy Plugin (3 of 3)

Tap **Continue** and allow each prompt. This component asks for the most because it handles what you see on the watch:

- **Location, Nearby devices, Notifications, and Phone** are required to connect.
- **Call logs, Contacts, and Calendar** put your calls, contacts, and events on the watch.
- **Music and audio** and **Photos and videos** let you send media to the watch.
- **SMS** comes last and lets you read texts on the watch.

Allow all of them for the full experience. If you deny an optional one, the app won't ask again. You can turn it on later in **Settings → Apps → Legacy Plugin → Permissions**.

If Android says the app was denied access to SMS, tap **Close** and keep going. Step 14 should grant that access.

![Legacy Plugin permissions](install/images/09-perms-plugin.png)

### 9. Turn on Notification access

Once all three components are installed, Manager asks for **Notification access**. Your watch needs this to receive notifications. It's separate from the earlier Notifications prompts.

- Tap **Open notification access**.
- Find **Legacy Plugin** and turn on its switch.
- Tap **Allow**.
- Go back. Legacy Wearable opens on its own.

If Android blocks the switch, see **If Android blocks a permission** below.

![Turn on Legacy Plugin](install/images/10-notification-list.png) ![Tap Allow](install/images/11-notification-allow.png)

## Pair your Gear S3

### 10. Open Legacy Wearable

Tap **Continue** on the welcome screen. The pictures here come from the original app and show newer devices. You can ignore them.

![Welcome screen](install/images/12-welcome.png)

### 11. Select your watch

Wait for your **Gear S3** to appear and tap it. Other nearby devices may show up too. Use Legacy Wearable only for the Gear S3.

![Tap your Gear S3](install/images/13-select-watch.png)

### 12. Confirm the pairing code

Check that the code on your phone matches the one on your watch. Tap **Pair** on the phone and confirm on the watch.

![Confirm matching codes](install/images/14-pairing-code.png)

### 13. Wait for the first sync

Keep the app open while it shows **Finishing pairing…**. It waits here while your apps, settings, and watch faces sync. This usually takes a minute or two.

The **Galaxy Wearable** banner at the top is left over from the original app.

![Finishing pairing](install/images/15-finishing-pairing.png)

### 14. Allow access to your watch

When the home screen opens, Android asks whether to allow **Legacy Plugin** to access your Gear S3. Tap **Agree**. This lets you send texts from the watch and keeps messaging working fully.

Next, if Android asks **Stop optimizing battery usage?**, tap **OK**. This helps the watch stay connected in the background.

![Tap Agree](install/images/16-allow-watch-access.png)

### 15. You're connected

The home screen shows your watch's battery level and **Connected via Bluetooth**. Give contacts a minute to finish syncing.

From now on, open **Legacy Wearable** to manage your watch. **Legacy Wearable Manager**, the icon with the wrench, is only for installing, updating, or removing the components. Legacy Plugin and Legacy Accessory run in the background and appear in **Settings → Apps**.

![The connected home screen](install/images/17-connected.png)

## After setup

### Recommended settings

- **Phone calls:** Tap **Phone calls off — tap to enable** on the home screen, tap **Open Bluetooth**, and turn on calls for the watch. Only one watch, headset, or car can handle calls at a time.
- **Background location:** In **Settings → Apps → Legacy Plugin → Permissions → Location**, choose **Allow all the time**. This helps weather and Find my phone work in the background.
- **Battery:** If the watch disconnects in the background, set battery usage to **Unrestricted** for **Legacy Wearable**, **Legacy Plugin**, and **Legacy Accessory**.
- **Weather units:** A new install picks °F or °C from your phone's region. You can change it in the weather settings.

### Sending texts from the watch

Tapping **Agree** in step 14 should also turn on full SMS access. With it, you can start a new text from the watch, for example by opening a contact and choosing Message, and text back when rejecting a call. Without it, you can still see text notifications and reply to them.

If you can't send texts from the watch, turn on the permission yourself. You may need this if you set up Legacy Wearable before version 0.3.7 and then updated, because the update doesn't show that prompt again.

- Open **Settings → Apps → Legacy Plugin**.
- Tap the **⋮** menu and choose **Allow restricted settings**, if it's there. Confirm with your PIN or fingerprint if asked.
- Open **Permissions → SMS** and choose **Allow**.

If **Allow restricted settings** is missing and SMS is greyed out, open **Permissions → SMS** once, then go back and check the **⋮** menu again.

If the watch offers to send a long text as a multimedia message, accept. Legacy Wearable sends it as a regular text.

### If Android blocks a permission

Android may block Notification access or SMS for apps installed outside the Play Store. Try turning the setting on once. Then open **Settings → Apps → Legacy Plugin**, tap the **⋮** menu, choose **Allow restricted settings**, and try again.

If you skipped Notification access, open Manager and tap **Open Legacy Wearable app** to get the prompt again.

### Troubleshooting

- **An install failed:** Tap **Retry** on that component, or **Install All Missing**.
- **A required permission won't prompt again:** Tap **Open app settings**, allow it, and go back.
- **Pairing fails before a code appears:** Try again. If it keeps failing, open your phone's Bluetooth settings briefly, then return to Legacy Wearable and retry.
- **The watch looks disconnected after pairing:** Tap **Connect** once.
- **A spinner won't stop, or tiles are grey while connected:** Close the app from recent apps and reopen it.
- **No notifications while using the phone:** By default they may be held back while the phone is unlocked. Lock the phone to test, or change that option in the app's notification settings.
- **Blank custom face previews:** Some custom faces show an empty circle on the phone. They still work on the watch.

### Updating or removing Legacy Wearable

To update, install the new Manager APK over the old one, open Manager, and tap **Update suite**.

To remove everything, tap **Uninstall all** in Manager, then uninstall Manager. The official Galaxy Wearable app is left alone. Uninstalling **Legacy Plugin** or clearing its data deletes the backups and Library files stored in it, so export any Library files you want to keep first.

## Reporting problems

Please include:

- Phone model and Android / One UI version
- Gear S3 model number
- What you did and what happened
- What Manager shows for each component, if installing failed
- Whether your Buds or other Galaxy Watch still work
- Logs for bug reports: **Legacy Wearable Manager** (wrench icon) → **Export logs**, then attach the zip. If you are already connected in the app, **Legacy Wearable → Settings → About Legacy Wearable → Export logs** also works. Do not use the hidden full logcat dump on the version line; that path clears logcat.

## Known limitations

### Encrypted RCS chats on Android 17

Android 17 keeps messages from **end-to-end encrypted RCS chats** private, and only approved apps can read them. Tapping **Agree** in step 14 should give Legacy Wearable that access, so new messages from these chats can appear in the message list on your watch. That's the list you see when you open a contact and choose Message.

If you skipped that prompt, or set up Legacy Wearable before version 0.3.7 and then updated it, these messages stay out of the list. Turning on the SMS permission yourself doesn't change this.

- **What still works without access:** New messages from these chats arrive on the watch as notifications, and you can reply from the notification. Texts you send from the watch appear in its message list.
- **Which chats are affected:** Any conversation that uses end-to-end encryption, whatever the message says. In Google Messages, a lock icon marks an encrypted chat. Google Messages encrypts chats by default when everyone in the chat supports it.
- **Which chats aren't affected:** According to Google, regular SMS, MMS, and unencrypted RCS chats remain available. Phones running Android 16 or earlier don't have this restriction.

### Other messaging limits

- You can't send group or picture messages from the Messages app on the watch. Reply from the message's notification instead.
- Reading or deleting a text on the watch may not update it on the phone.
- Some newer emoji show up blank on the watch.
