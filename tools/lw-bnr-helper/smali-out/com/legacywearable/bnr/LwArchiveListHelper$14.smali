.class Lcom/legacywearable/bnr/LwArchiveListHelper$14;
.super Landroid/content/BroadcastReceiver;
.source "LwArchiveListHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/bnr/LwArchiveListHelper;->watchRestoreFinish(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$archive:Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$root:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V
    .registers 4

    .line 461
    iput-object p1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$14;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$14;->val$root:Landroid/view/View;

    iput-object p3, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$14;->val$archive:Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7

    .line 463
    if-eqz p2, :cond_7

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    goto :goto_8

    :cond_7
    const/4 p1, 0x0

    .line 464
    :goto_8
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "restore finish broadcast: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "LwArchiveListHelper"

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 465
    iget-object p2, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$14;->val$context:Landroid/content/Context;

    iget-object v0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$14;->val$root:Landroid/view/View;

    iget-object v1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$14;->val$archive:Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "broadcast:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    # invokes: Lcom/legacywearable/bnr/LwArchiveListHelper;->onRestoreSignal(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;Ljava/lang/String;)V
    invoke-static {p2, v0, v1, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->access$1200(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;Ljava/lang/String;)V

    .line 466
    return-void
.end method
