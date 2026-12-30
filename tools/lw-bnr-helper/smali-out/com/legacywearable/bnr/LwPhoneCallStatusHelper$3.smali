.class Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$3;
.super Ljava/lang/Object;
.source "LwPhoneCallStatusHelper.java"

# interfaces
.implements Landroid/bluetooth/BluetoothProfile$ServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->ensureHeadsetProxy(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 149
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(ILandroid/bluetooth/BluetoothProfile;)V
    .registers 4

    .line 152
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1b

    .line 153
    check-cast p2, Landroid/bluetooth/BluetoothHeadset;

    # setter for: Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->sHeadset:Landroid/bluetooth/BluetoothHeadset;
    invoke-static {p2}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->access$102(Landroid/bluetooth/BluetoothHeadset;)Landroid/bluetooth/BluetoothHeadset;

    .line 154
    const-string p1, "LwPhoneCallStatus"

    const-string p2, "HEADSET proxy connected"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    # getter for: Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->access$200()Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$3$1;

    invoke-direct {p2, p0}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$3$1;-><init>(Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$3;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 159
    :cond_1b
    return-void
.end method

.method public onServiceDisconnected(I)V
    .registers 3

    .line 163
    const/4 v0, 0x1

    if-ne p1, v0, :cond_b

    .line 164
    const/4 p1, 0x0

    # setter for: Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->sHeadset:Landroid/bluetooth/BluetoothHeadset;
    invoke-static {p1}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->access$102(Landroid/bluetooth/BluetoothHeadset;)Landroid/bluetooth/BluetoothHeadset;

    .line 165
    const/4 p1, 0x0

    # setter for: Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->sProxyRequested:Z
    invoke-static {p1}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->access$302(Z)Z

    .line 167
    :cond_b
    return-void
.end method
