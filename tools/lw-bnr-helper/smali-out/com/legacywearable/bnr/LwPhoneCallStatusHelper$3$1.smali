.class Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$3$1;
.super Ljava/lang/Object;
.source "LwPhoneCallStatusHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$3;->onServiceConnected(ILandroid/bluetooth/BluetoothProfile;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$3;


# direct methods
.method constructor <init>(Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$3;)V
    .registers 2

    .line 155
    iput-object p1, p0, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$3$1;->this$0:Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .line 156
    invoke-static {}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->refresh()V

    return-void
.end method
