.class Lcom/legacywearable/library/LwLibraryUi$16;
.super Landroid/content/BroadcastReceiver;
.source "LwLibraryUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/library/LwLibraryUi;->bindInstallReceiver(Landroid/content/Context;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 872
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 874
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "install/uninstall broadcast: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 875
    if-eqz p2, :cond_12

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    goto :goto_14

    :cond_12
    const-string p2, "null"

    :goto_14
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 874
    const-string p2, "LwLibraryUi"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 876
    # getter for: Lcom/legacywearable/library/LwLibraryUi;->sBoundRoot:Landroid/view/View;
    invoke-static {}, Lcom/legacywearable/library/LwLibraryUi;->access$1500()Landroid/view/View;

    move-result-object p1

    .line 877
    if-eqz p1, :cond_35

    .line 878
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    # invokes: Lcom/legacywearable/library/LwLibraryUi;->checkPendingOps(Landroid/content/Context;)V
    invoke-static {p2}, Lcom/legacywearable/library/LwLibraryUi;->access$1100(Landroid/content/Context;)V

    .line 879
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/legacywearable/library/LwLibraryUi;->refresh(Landroid/view/View;Landroid/content/Context;)V

    .line 881
    :cond_35
    return-void
.end method
