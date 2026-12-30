.class Lcom/legacywearable/library/LwLibraryUi$14;
.super Ljava/lang/Object;
.source "LwLibraryUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/library/LwLibraryUi;->confirmRemove(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$root:Landroid/view/View;

.field final synthetic val$row:Lcom/legacywearable/library/LwLibraryRow;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/legacywearable/library/LwLibraryRow;Landroid/view/View;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 766
    iput-object p1, p0, Lcom/legacywearable/library/LwLibraryUi$14;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/legacywearable/library/LwLibraryUi$14;->val$row:Lcom/legacywearable/library/LwLibraryRow;

    iput-object p3, p0, Lcom/legacywearable/library/LwLibraryUi$14;->val$root:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 768
    iget-object v0, p0, Lcom/legacywearable/library/LwLibraryUi$14;->val$context:Landroid/content/Context;

    iget-object v1, p0, Lcom/legacywearable/library/LwLibraryUi$14;->val$row:Lcom/legacywearable/library/LwLibraryRow;

    invoke-static {v0, v1}, Lcom/legacywearable/library/LwLibraryActions;->removeFromLibrary(Landroid/content/Context;Lcom/legacywearable/library/LwLibraryRow;)Z

    move-result v0

    .line 769
    iget-object v1, p0, Lcom/legacywearable/library/LwLibraryUi$14;->val$context:Landroid/content/Context;

    if-eqz v0, :cond_f

    const-string v0, "Removed"

    goto :goto_11

    :cond_f
    const-string v0, "Remove failed"

    :goto_11
    invoke-static {v1, v0}, Lcom/legacywearable/library/LwLibraryActions;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 770
    iget-object v0, p0, Lcom/legacywearable/library/LwLibraryUi$14;->val$root:Landroid/view/View;

    iget-object v1, p0, Lcom/legacywearable/library/LwLibraryUi$14;->val$context:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/legacywearable/library/LwLibraryUi;->refresh(Landroid/view/View;Landroid/content/Context;)V

    .line 771
    return-void
.end method
