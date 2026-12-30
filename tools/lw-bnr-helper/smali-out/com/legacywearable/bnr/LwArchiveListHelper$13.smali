.class Lcom/legacywearable/bnr/LwArchiveListHelper$13;
.super Ljava/lang/Object;
.source "LwArchiveListHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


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


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 454
    iput-object p1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$13;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$13;->val$archive:Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 456
    iget-object v0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$13;->val$context:Landroid/content/Context;

    iget-object v1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$13;->val$archive:Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    iget-object v1, v1, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->dir:Ljava/io/File;

    invoke-static {v0, v1}, Lcom/legacywearable/bnr/LwArchivePacker;->reseedLayout(Landroid/content/Context;Ljava/io/File;)V

    .line 457
    iget-object v0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$13;->val$context:Landroid/content/Context;

    invoke-static {v0}, Lcom/legacywearable/bnr/LwArchivePacker;->applyLayoutToWatch(Landroid/content/Context;)V

    .line 458
    return-void
.end method
