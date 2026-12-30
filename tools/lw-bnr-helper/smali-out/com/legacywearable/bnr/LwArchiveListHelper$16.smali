.class Lcom/legacywearable/bnr/LwArchiveListHelper$16;
.super Ljava/lang/Object;
.source "LwArchiveListHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/bnr/LwArchiveListHelper;->onRestoreSignal(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;Ljava/lang/String;)V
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
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 502
    iput-object p1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$16;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$16;->val$root:Landroid/view/View;

    iput-object p3, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$16;->val$archive:Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 504
    iget-object v0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$16;->val$context:Landroid/content/Context;

    iget-object v1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$16;->val$root:Landroid/view/View;

    iget-object v2, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$16;->val$archive:Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    # invokes: Lcom/legacywearable/bnr/LwArchiveListHelper;->finishRestoreUi(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V
    invoke-static {v0, v1, v2}, Lcom/legacywearable/bnr/LwArchiveListHelper;->access$1300(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V

    .line 505
    return-void
.end method
