.class Lcom/legacywearable/bnr/LwArchiveListHelper$20;
.super Ljava/lang/Object;
.source "LwArchiveListHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/bnr/LwArchiveListHelper;->buildRow(Landroid/content/Context;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;Landroid/view/View;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$bindRoot:Landroid/view/View;

.field final synthetic val$box:Landroid/widget/CheckBox;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$path:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/widget/CheckBox;Ljava/lang/String;Landroid/content/Context;Landroid/view/View;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 714
    iput-object p1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$20;->val$box:Landroid/widget/CheckBox;

    iput-object p2, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$20;->val$path:Ljava/lang/String;

    iput-object p3, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$20;->val$context:Landroid/content/Context;

    iput-object p4, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$20;->val$bindRoot:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 716
    iget-object p1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$20;->val$box:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_12

    .line 717
    # getter for: Lcom/legacywearable/bnr/LwArchiveListHelper;->SELECTED:Ljava/util/Set;
    invoke-static {}, Lcom/legacywearable/bnr/LwArchiveListHelper;->access$700()Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$20;->val$path:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1b

    .line 719
    :cond_12
    # getter for: Lcom/legacywearable/bnr/LwArchiveListHelper;->SELECTED:Ljava/util/Set;
    invoke-static {}, Lcom/legacywearable/bnr/LwArchiveListHelper;->access$700()Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$20;->val$path:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 721
    :goto_1b
    iget-object p1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$20;->val$context:Landroid/content/Context;

    iget-object v0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$20;->val$bindRoot:Landroid/view/View;

    iget-object v1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$20;->val$context:Landroid/content/Context;

    # invokes: Lcom/legacywearable/bnr/LwArchiveListHelper;->scan(Landroid/content/Context;)Ljava/util/List;
    invoke-static {v1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->access$1700(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    # invokes: Lcom/legacywearable/bnr/LwArchiveListHelper;->updateActionBar(Landroid/content/Context;Landroid/view/View;Ljava/util/List;)V
    invoke-static {p1, v0, v1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->access$1800(Landroid/content/Context;Landroid/view/View;Ljava/util/List;)V

    .line 722
    return-void
.end method
