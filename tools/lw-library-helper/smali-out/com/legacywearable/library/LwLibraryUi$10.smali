.class Lcom/legacywearable/library/LwLibraryUi$10;
.super Ljava/lang/Object;
.source "LwLibraryUi.java"

# interfaces
.implements Landroid/widget/PopupWindow$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/library/LwLibraryUi;->showPopup(Landroid/content/Context;Landroid/view/View;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$anchor:Landroid/view/View;

.field final synthetic val$pw:Landroid/widget/PopupWindow;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/widget/PopupWindow;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 667
    iput-object p1, p0, Lcom/legacywearable/library/LwLibraryUi$10;->val$anchor:Landroid/view/View;

    iput-object p2, p0, Lcom/legacywearable/library/LwLibraryUi$10;->val$pw:Landroid/widget/PopupWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss()V
    .registers 4

    .line 669
    iget-object v0, p0, Lcom/legacywearable/library/LwLibraryUi$10;->val$anchor:Landroid/view/View;

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 670
    # getter for: Lcom/legacywearable/library/LwLibraryUi;->sPopup:Landroid/widget/PopupWindow;
    invoke-static {}, Lcom/legacywearable/library/LwLibraryUi;->access$800()Landroid/widget/PopupWindow;

    move-result-object v0

    iget-object v1, p0, Lcom/legacywearable/library/LwLibraryUi$10;->val$pw:Landroid/widget/PopupWindow;

    if-ne v0, v1, :cond_17

    .line 671
    const/4 v0, 0x0

    # setter for: Lcom/legacywearable/library/LwLibraryUi;->sPopup:Landroid/widget/PopupWindow;
    invoke-static {v0}, Lcom/legacywearable/library/LwLibraryUi;->access$802(Landroid/widget/PopupWindow;)Landroid/widget/PopupWindow;

    .line 673
    :cond_17
    return-void
.end method
