.class public final Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;
.super Ljava/lang/Object;
.source "LwPhoneCallStatusHelper.java"


# static fields
.field private static final LINE_CHECKING:Ljava/lang/String; = "Phone calls\u2026"

.field private static final LINE_OFF:Ljava/lang/String; = "Phone calls off \u2014 tap to enable"

.field private static final LINE_ON:Ljava/lang/String; = "Phone calls on"

.field private static final MAIN:Landroid/os/Handler;

.field private static final PREFIX_CHECKING:Ljava/lang/String; = "Phone calls\u2026"

.field private static final PREFIX_OFF:Ljava/lang/String; = "Phone calls off"

.field private static final PREFIX_ON:Ljava/lang/String; = "Phone calls on"

.field private static final TAG:Ljava/lang/String; = "LwPhoneCallStatus"

.field private static sAppCtx:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private static sHeadset:Landroid/bluetooth/BluetoothHeadset;

.field private static sProxyRequested:Z

.field private static sReceiver:Landroid/content/BroadcastReceiver;

.field private static sStatusTv:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 41
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->sStatusTv:Ljava/lang/ref/WeakReference;

    .line 42
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->sAppCtx:Ljava/lang/ref/WeakReference;

    .line 46
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)V
    .registers 1

    .line 32
    invoke-static {p0}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->confirmAndEnable(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$102(Landroid/bluetooth/BluetoothHeadset;)Landroid/bluetooth/BluetoothHeadset;
    .registers 1

    .line 32
    sput-object p0, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->sHeadset:Landroid/bluetooth/BluetoothHeadset;

    return-object p0
.end method

.method static synthetic access$200()Landroid/os/Handler;
    .registers 1

    .line 32
    sget-object v0, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$302(Z)Z
    .registers 1

    .line 32
    sput-boolean p0, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->sProxyRequested:Z

    return p0
.end method

.method static synthetic access$400(Landroid/content/Context;)V
    .registers 1

    .line 32
    invoke-static {p0}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->openWatchBluetoothProfiles(Landroid/content/Context;)V

    return-void
.end method

.method private static confirmAndEnable(Landroid/content/Context;)V
    .registers 4

    .line 285
    if-nez p0, :cond_3

    .line 286
    return-void

    .line 290
    :cond_3
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 291
    const-string v1, "Enable phone calls"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 292
    const-string v1, "Android only lets system settings change call audio. Next you\'ll open this watch\'s Bluetooth page \u2014 turn on Phone calls.\n\nOnly one external device (such as a watch, headset, or car) can handle phone calls at a time. Enabling this watch may stop calls on another paired device until you switch back."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 293
    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$5;

    invoke-direct {v1, p0}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$5;-><init>(Landroid/content/Context;)V

    .line 294
    const-string p0, "Open Bluetooth"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 300
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 301
    return-void
.end method

.method public static decorate(Landroid/content/Context;Landroid/widget/TextView;)V
    .registers 9

    .line 52
    if-eqz p0, :cond_98

    if-nez p1, :cond_6

    goto/16 :goto_98

    .line 55
    :cond_6
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->sAppCtx:Ljava/lang/ref/WeakReference;

    .line 56
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->sStatusTv:Ljava/lang/ref/WeakReference;

    .line 58
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 59
    if-nez v0, :cond_21

    const-string v0, ""

    goto :goto_25

    :cond_21
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_25
    invoke-static {v0}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->stripPhoneCallLines(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 60
    invoke-static {v0}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->looksConnected(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-nez v1, :cond_3b

    .line 61
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 62
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 63
    invoke-static {p0}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->ensureReceiver(Landroid/content/Context;)V

    .line 64
    return-void

    .line 67
    :cond_3b
    invoke-static {p0}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->ensureHeadsetProxy(Landroid/content/Context;)V

    .line 68
    invoke-static {p0}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->ensureReceiver(Landroid/content/Context;)V

    .line 70
    invoke-static {p0}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->isPhoneCallsActive(Landroid/content/Context;)Ljava/lang/Boolean;

    move-result-object p0

    .line 73
    const/4 v1, 0x1

    if-nez p0, :cond_5a

    .line 74
    nop

    .line 75
    nop

    .line 77
    sget-object p0, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->MAIN:Landroid/os/Handler;

    new-instance v4, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$1;

    invoke-direct {v4}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$1;-><init>()V

    const-wide/16 v5, 0x320

    invoke-virtual {p0, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const-string p0, "Phone calls\u2026"

    const/4 v4, 0x0

    goto :goto_69

    .line 80
    :cond_5a
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_65

    .line 81
    nop

    .line 82
    const-string p0, "Phone calls on"

    const/4 v4, 0x0

    goto :goto_69

    .line 84
    :cond_65
    nop

    .line 85
    const-string p0, "Phone calls off \u2014 tap to enable"

    const/4 v4, 0x1

    .line 88
    :goto_69
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "\n"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 89
    if-eqz v4, :cond_91

    .line 90
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 91
    new-instance p0, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$2;

    invoke-direct {p0}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$2;-><init>()V

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_97

    .line 98
    :cond_91
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 99
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 101
    :goto_97
    return-void

    .line 53
    :cond_98
    :goto_98
    return-void
.end method

.method private static ensureHeadsetProxy(Landroid/content/Context;)V
    .registers 4

    .line 141
    sget-object v0, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->sHeadset:Landroid/bluetooth/BluetoothHeadset;

    if-nez v0, :cond_20

    sget-boolean v0, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->sProxyRequested:Z

    if-eqz v0, :cond_9

    goto :goto_20

    .line 144
    :cond_9
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    .line 145
    if-nez v0, :cond_10

    .line 146
    return-void

    .line 148
    :cond_10
    const/4 v1, 0x1

    sput-boolean v1, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->sProxyRequested:Z

    .line 149
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    new-instance v2, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$3;

    invoke-direct {v2}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$3;-><init>()V

    invoke-virtual {v0, p0, v2, v1}, Landroid/bluetooth/BluetoothAdapter;->getProfileProxy(Landroid/content/Context;Landroid/bluetooth/BluetoothProfile$ServiceListener;I)Z

    .line 169
    return-void

    .line 142
    :cond_20
    :goto_20
    return-void
.end method

.method private static ensureReceiver(Landroid/content/Context;)V
    .registers 4

    .line 172
    sget-object v0, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->sReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_5

    .line 173
    return-void

    .line 175
    :cond_5
    new-instance v0, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$4;

    invoke-direct {v0}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$4;-><init>()V

    sput-object v0, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->sReceiver:Landroid/content/BroadcastReceiver;

    .line 183
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 184
    const-string v1, "android.bluetooth.headset.profile.action.CONNECTION_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 185
    const-string v1, "android.bluetooth.adapter.action.CONNECTION_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 187
    :try_start_1b
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_2c

    .line 188
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sget-object v1, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->sReceiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x4

    invoke-virtual {p0, v1, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_35

    .line 190
    :cond_2c
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sget-object v1, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->sReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_35} :catch_36

    .line 195
    :goto_35
    goto :goto_41

    .line 192
    :catch_36
    move-exception p0

    .line 193
    const-string v0, "LwPhoneCallStatus"

    const-string v1, "registerReceiver failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 194
    const/4 p0, 0x0

    sput-object p0, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->sReceiver:Landroid/content/BroadcastReceiver;

    .line 196
    :goto_41
    return-void
.end method

.method private static isActivePhoneCallDevice(Landroid/bluetooth/BluetoothDevice;)Ljava/lang/Boolean;
    .registers 9

    .line 229
    const/4 v0, 0x0

    :try_start_1
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v1

    .line 230
    if-eqz v1, :cond_4b

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-ge v2, v3, :cond_e

    goto :goto_4b

    .line 234
    :cond_e
    const-class v2, Landroid/bluetooth/BluetoothAdapter;

    const-string v3, "getActiveDevices"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 235
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v3, v4, v7

    invoke-virtual {v2, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 236
    instance-of v2, v1, Ljava/util/List;

    if-eqz v2, :cond_4a

    .line 237
    check-cast v1, Ljava/util/List;

    .line 238
    nop

    :goto_31
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v7, v2, :cond_47

    .line 239
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 240
    invoke-virtual {p0, v2}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_44

    .line 241
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    .line 238
    :cond_44
    add-int/lit8 v7, v7, 0x1

    goto :goto_31

    .line 245
    :cond_47
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_49} :catch_4c

    return-object p0

    .line 248
    :cond_4a
    goto :goto_4d

    .line 231
    :cond_4b
    :goto_4b
    return-object v0

    .line 247
    :catch_4c
    move-exception p0

    .line 249
    :goto_4d
    return-object v0
.end method

.method private static isPhoneCallsActive(Landroid/content/Context;)Ljava/lang/Boolean;
    .registers 4

    .line 200
    const-string v0, "LwPhoneCallStatus"

    invoke-static {p0}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->resolveWatchDevice(Landroid/content/Context;)Landroid/bluetooth/BluetoothDevice;

    move-result-object p0

    .line 201
    if-nez p0, :cond_b

    .line 202
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0

    .line 204
    :cond_b
    sget-object v1, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->sHeadset:Landroid/bluetooth/BluetoothHeadset;

    if-nez v1, :cond_11

    .line 205
    const/4 p0, 0x0

    return-object p0

    .line 208
    :cond_11
    :try_start_11
    sget-object v1, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->sHeadset:Landroid/bluetooth/BluetoothHeadset;

    invoke-virtual {v1, p0}, Landroid/bluetooth/BluetoothHeadset;->getConnectionState(Landroid/bluetooth/BluetoothDevice;)I

    move-result v1

    .line 209
    const/4 v2, 0x2

    if-ne v1, v2, :cond_24

    .line 211
    invoke-static {p0}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->isActivePhoneCallDevice(Landroid/bluetooth/BluetoothDevice;)Ljava/lang/Boolean;

    move-result-object p0

    .line 212
    if-eqz p0, :cond_21

    .line 213
    return-object p0

    .line 215
    :cond_21
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    .line 217
    :cond_24
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;
    :try_end_26
    .catch Ljava/lang/SecurityException; {:try_start_11 .. :try_end_26} :catch_30
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_26} :catch_27

    return-object p0

    .line 221
    :catch_27
    move-exception p0

    .line 222
    const-string v1, "isPhoneCallsActive failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 223
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0

    .line 218
    :catch_30
    move-exception p0

    .line 219
    const-string v1, "BLUETOOTH_CONNECT denied"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 220
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0
.end method

.method private static looksConnected(Ljava/lang/String;)Z
    .registers 3

    .line 113
    const/4 v0, 0x0

    if-eqz p0, :cond_22

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_22

    .line 116
    :cond_a
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 117
    const-string v1, "connected via"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_20

    const-string v1, "connected remotely"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_21

    :cond_20
    const/4 v0, 0x1

    :cond_21
    return v0

    .line 114
    :cond_22
    :goto_22
    return v0
.end method

.method private static openBluetoothSettingsFallback(Landroid/content/Context;)V
    .registers 4

    .line 368
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.BLUETOOTH_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 369
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 370
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 371
    const-string v0, "Open this watch \u2192 turn on Phone calls"

    invoke-static {p0, v0}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_14} :catch_15

    .line 375
    goto :goto_22

    .line 372
    :catch_15
    move-exception v0

    .line 373
    const-string v1, "LwPhoneCallStatus"

    const-string v2, "BT settings fallback failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 374
    const-string v0, "Open Settings \u2192 Bluetooth \u2192 this watch \u2192 Phone calls"

    invoke-static {p0, v0}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 376
    :goto_22
    invoke-static {}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->scheduleRefreshAfterSettings()V

    .line 377
    return-void
.end method

.method private static openWatchBluetoothProfiles(Landroid/content/Context;)V
    .registers 5

    .line 304
    invoke-static {p0}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->resolveWatchDevice(Landroid/content/Context;)Landroid/bluetooth/BluetoothDevice;

    move-result-object v0

    .line 305
    if-nez v0, :cond_f

    .line 306
    const-string v0, "Watch Bluetooth address not found"

    invoke-static {p0, v0}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 307
    invoke-static {p0}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->openBluetoothSettingsFallback(Landroid/content/Context;)V

    .line 308
    return-void

    .line 310
    :cond_f
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v1

    .line 311
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Opening BT profiles for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "LwPhoneCallStatus"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 316
    invoke-static {p0, v0, v1}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->tryStartProfiles(Landroid/content/Context;Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 317
    const-string v0, "Turn on Phone calls for this watch"

    invoke-static {p0, v0}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 318
    invoke-static {}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->scheduleRefreshAfterSettings()V

    .line 319
    return-void

    .line 321
    :cond_3a
    invoke-static {p0}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->openBluetoothSettingsFallback(Landroid/content/Context;)V

    .line 322
    return-void
.end method

.method private static putSamsungDeviceDetailExtras(Landroid/content/Intent;Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)V
    .registers 7

    .line 326
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 327
    const-string v1, "device_address"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 328
    const-string v2, "isCalledFromSetting"

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 329
    const-string v2, ":settings:show_fragment_args"

    invoke-virtual {p0, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    .line 331
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 332
    const-string v2, "device"

    invoke-virtual {v0, v2, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 333
    invoke-virtual {p0, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    .line 334
    const-string v0, "android.bluetooth.device.extra.DEVICE"

    invoke-virtual {p0, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 335
    invoke-virtual {p0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 336
    return-void
.end method

.method public static refresh()V
    .registers 2

    .line 104
    sget-object v0, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->sStatusTv:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 105
    sget-object v1, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->sAppCtx:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    .line 106
    if-eqz v0, :cond_19

    if-nez v1, :cond_15

    goto :goto_19

    .line 109
    :cond_15
    invoke-static {v1, v0}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->decorate(Landroid/content/Context;Landroid/widget/TextView;)V

    .line 110
    return-void

    .line 107
    :cond_19
    :goto_19
    return-void
.end method

.method private static resolveWatchDevice(Landroid/content/Context;)Landroid/bluetooth/BluetoothDevice;
    .registers 9

    .line 253
    const-string v0, "LwPhoneCallStatus"

    .line 255
    const/4 v1, 0x0

    :try_start_3
    const-string v2, "com.samsung.android.gearoplugin.util.HostManagerUtils"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 256
    const-string v3, "getCurrentDeviceID"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Landroid/content/Context;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Object;

    aput-object p0, v3, v7

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_21} :catch_22

    .line 259
    goto :goto_29

    .line 257
    :catch_22
    move-exception p0

    .line 258
    const-string v2, "getCurrentDeviceID failed"

    invoke-static {v0, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object p0, v1

    .line 260
    :goto_29
    if-eqz p0, :cond_6f

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0xb

    if-ge v2, v3, :cond_34

    goto :goto_6f

    .line 264
    :cond_34
    :try_start_34
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v2

    .line 265
    if-nez v2, :cond_3b

    .line 266
    return-object v1

    .line 269
    :cond_3b
    invoke-virtual {v2}, Landroid/bluetooth/BluetoothAdapter;->getBondedDevices()Ljava/util/Set;

    move-result-object v3

    .line 270
    if-eqz v3, :cond_5d

    .line 271
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_45
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/bluetooth/BluetoothDevice;

    .line 272
    invoke-virtual {v4}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5c

    .line 273
    return-object v4

    .line 275
    :cond_5c
    goto :goto_45

    .line 277
    :cond_5d
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;

    move-result-object p0
    :try_end_67
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_67} :catch_68

    return-object p0

    .line 278
    :catch_68
    move-exception p0

    .line 279
    const-string v2, "resolveWatchDevice failed"

    invoke-static {v0, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 280
    return-object v1

    .line 261
    :cond_6f
    :goto_6f
    return-object v1
.end method

.method private static scheduleRefreshAfterSettings()V
    .registers 4

    .line 380
    sget-object v0, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$6;

    invoke-direct {v1}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$6;-><init>()V

    const-wide/16 v2, 0x9c4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 383
    sget-object v0, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$7;

    invoke-direct {v1}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$7;-><init>()V

    const-wide/16 v2, 0x1770

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 386
    return-void
.end method

.method private static stripPhoneCallLines(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 121
    if-eqz p0, :cond_4a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_4a

    .line 124
    :cond_9
    const-string v0, "\n"

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    .line 125
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 126
    const/4 v1, 0x0

    :goto_16
    array-length v2, p0

    if-ge v1, v2, :cond_45

    .line 127
    aget-object v2, p0, v1

    .line 128
    const-string v3, "Phone calls on"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_42

    const-string v3, "Phone calls off"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_42

    .line 129
    const-string v3, "Phone calls\u2026"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_34

    .line 130
    goto :goto_42

    .line 132
    :cond_34
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_3f

    .line 133
    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 135
    :cond_3f
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    :cond_42
    :goto_42
    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    .line 137
    :cond_45
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 122
    :cond_4a
    :goto_4a
    const-string p0, ""

    return-object p0
.end method

.method private static toast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 390
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c} :catch_d

    .line 392
    goto :goto_e

    .line 391
    :catch_d
    move-exception p0

    .line 393
    :goto_e
    return-void
.end method

.method private static tryStartProfiles(Landroid/content/Context;Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)Z
    .registers 10

    .line 343
    const-string v0, "com.samsung.settings.DEVICE_PROFILES_SETTINGS"

    const-string v1, "LwPhoneCallStatus"

    const/4 v2, 0x1

    const/high16 v3, 0x10000000

    :try_start_7
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 344
    const-string v5, "com.android.settings"

    const-string v6, "com.android.settings.Settings$SecBluetoothDeviceDetailsSettingsActivity"

    invoke-virtual {v4, v5, v6}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 345
    invoke-static {v4, p1, p2}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->putSamsungDeviceDetailExtras(Landroid/content/Intent;Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)V

    .line 346
    invoke-virtual {v4, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 347
    invoke-virtual {p0, v4}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 348
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "started com.samsung.settings.DEVICE_PROFILES_SETTINGS with fragment args for "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_32} :catch_33

    .line 349
    return v2

    .line 350
    :catch_33
    move-exception v4

    .line 351
    const-string v5, "tryStartProfiles explicit failed"

    invoke-static {v1, v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 354
    :try_start_39
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 355
    invoke-static {v4, p1, p2}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->putSamsungDeviceDetailExtras(Landroid/content/Intent;Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)V

    .line 356
    invoke-virtual {v4, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 357
    invoke-virtual {p0, v4}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 358
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "started com.samsung.settings.DEVICE_PROFILES_SETTINGS (action-only) for "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_39 .. :try_end_5d} :catch_5e

    .line 359
    return v2

    .line 360
    :catch_5e
    move-exception p0

    .line 361
    const-string p1, "tryStartProfiles action-only failed"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 362
    const/4 p0, 0x0

    return p0
.end method
