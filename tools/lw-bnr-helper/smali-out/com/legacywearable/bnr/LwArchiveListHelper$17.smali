.class Lcom/legacywearable/bnr/LwArchiveListHelper$17;
.super Ljava/lang/Object;
.source "LwArchiveListHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/bnr/LwArchiveListHelper;->shareSelected(Landroid/content/Context;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$selected:Ljava/util/List;


# direct methods
.method constructor <init>(Ljava/util/List;Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 564
    iput-object p1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$17;->val$selected:Ljava/util/List;

    iput-object p2, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$17;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 566
    const/4 p1, 0x0

    :goto_1
    iget-object p2, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$17;->val$selected:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-ge p1, p2, :cond_19

    .line 567
    iget-object p2, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$17;->val$context:Landroid/content/Context;

    iget-object v0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$17;->val$selected:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    # invokes: Lcom/legacywearable/bnr/LwArchiveListHelper;->shareArchive(Landroid/content/Context;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V
    invoke-static {p2, v0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->access$1400(Landroid/content/Context;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V

    .line 566
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 569
    :cond_19
    return-void
.end method
