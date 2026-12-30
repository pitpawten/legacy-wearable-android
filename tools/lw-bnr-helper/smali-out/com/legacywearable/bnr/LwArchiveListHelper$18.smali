.class Lcom/legacywearable/bnr/LwArchiveListHelper$18;
.super Ljava/lang/Object;
.source "LwArchiveListHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/bnr/LwArchiveListHelper;->confirmDeleteSelected(Landroid/content/Context;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$root:Landroid/view/View;

.field final synthetic val$selected:Ljava/util/List;


# direct methods
.method constructor <init>(Ljava/util/List;Landroid/content/Context;Landroid/view/View;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 586
    iput-object p1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$18;->val$selected:Ljava/util/List;

    iput-object p2, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$18;->val$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$18;->val$root:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 588
    const/4 p1, 0x0

    const/4 p2, 0x0

    :goto_2
    iget-object v0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$18;->val$selected:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p2, v0, :cond_2f

    .line 589
    iget-object v0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$18;->val$selected:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    iget-object v0, v0, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->dir:Ljava/io/File;

    # invokes: Lcom/legacywearable/bnr/LwArchiveListHelper;->deleteRecursive(Ljava/io/File;)V
    invoke-static {v0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->access$1500(Ljava/io/File;)V

    .line 590
    # getter for: Lcom/legacywearable/bnr/LwArchiveListHelper;->SELECTED:Ljava/util/Set;
    invoke-static {}, Lcom/legacywearable/bnr/LwArchiveListHelper;->access$700()Ljava/util/Set;

    move-result-object v0

    iget-object v1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$18;->val$selected:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    iget-object v1, v1, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->dir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 588
    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    .line 592
    :cond_2f
    iget-object p2, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$18;->val$context:Landroid/content/Context;

    .line 593
    iget-object v0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$18;->val$selected:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3d

    const-string v0, "Backup deleted"

    goto :goto_3f

    :cond_3d
    const-string v0, "Backups deleted"

    .line 592
    :goto_3f
    invoke-static {p2, v0, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 594
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 595
    iget-object p1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$18;->val$context:Landroid/content/Context;

    iget-object p2, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$18;->val$root:Landroid/view/View;

    # invokes: Lcom/legacywearable/bnr/LwArchiveListHelper;->refreshList(Landroid/content/Context;Landroid/view/View;)V
    invoke-static {p1, p2}, Lcom/legacywearable/bnr/LwArchiveListHelper;->access$800(Landroid/content/Context;Landroid/view/View;)V

    .line 596
    return-void
.end method
