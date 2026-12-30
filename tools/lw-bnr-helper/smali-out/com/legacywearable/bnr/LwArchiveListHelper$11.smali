.class Lcom/legacywearable/bnr/LwArchiveListHelper$11;
.super Landroid/os/Handler;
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
.method constructor <init>(Landroid/os/Looper;Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V
    .registers 5

    .line 429
    iput-object p2, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$11;->val$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$11;->val$root:Landroid/view/View;

    iput-object p4, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$11;->val$archive:Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 5

    .line 431
    if-eqz p1, :cond_1a

    iget p1, p1, Landroid/os/Message;->what:I

    const/16 v0, 0x1003

    if-ne p1, v0, :cond_1a

    .line 432
    const-string p1, "LwArchiveListHelper"

    const-string v0, "setRestoreListener RESTORE_COMPLETE (0x1003)"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 433
    iget-object p1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$11;->val$context:Landroid/content/Context;

    iget-object v0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$11;->val$root:Landroid/view/View;

    iget-object v1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$11;->val$archive:Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    const-string v2, "listener"

    # invokes: Lcom/legacywearable/bnr/LwArchiveListHelper;->onRestoreSignal(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;Ljava/lang/String;)V
    invoke-static {p1, v0, v1, v2}, Lcom/legacywearable/bnr/LwArchiveListHelper;->access$1200(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;Ljava/lang/String;)V

    .line 435
    :cond_1a
    return-void
.end method
