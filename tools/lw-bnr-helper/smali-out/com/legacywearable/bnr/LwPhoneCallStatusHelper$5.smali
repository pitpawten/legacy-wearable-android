.class Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$5;
.super Ljava/lang/Object;
.source "LwPhoneCallStatusHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->confirmAndEnable(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 294
    iput-object p1, p0, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$5;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 297
    iget-object p1, p0, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$5;->val$context:Landroid/content/Context;

    # invokes: Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->openWatchBluetoothProfiles(Landroid/content/Context;)V
    invoke-static {p1}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->access$400(Landroid/content/Context;)V

    .line 298
    return-void
.end method
