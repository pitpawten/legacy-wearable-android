.class Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$4;
.super Landroid/content/BroadcastReceiver;
.source "LwPhoneCallStatusHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->ensureReceiver(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 175
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 178
    # getter for: Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->access$200()Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$4$1;

    invoke-direct {p2, p0}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$4$1;-><init>(Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$4;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 181
    return-void
.end method
