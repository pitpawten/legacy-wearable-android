.class Lcom/legacywearable/library/LwLibraryUi$3;
.super Ljava/lang/Object;
.source "LwLibraryUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/library/LwLibraryUi;->buildRow(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$line:Landroid/widget/LinearLayout;

.field final synthetic val$root:Landroid/view/View;

.field final synthetic val$row:Lcom/legacywearable/library/LwLibraryRow;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;Lcom/legacywearable/library/LwLibraryRow;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 446
    iput-object p1, p0, Lcom/legacywearable/library/LwLibraryUi$3;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/legacywearable/library/LwLibraryUi$3;->val$root:Landroid/view/View;

    iput-object p3, p0, Lcom/legacywearable/library/LwLibraryUi$3;->val$line:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lcom/legacywearable/library/LwLibraryUi$3;->val$row:Lcom/legacywearable/library/LwLibraryRow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 448
    iget-object p1, p0, Lcom/legacywearable/library/LwLibraryUi$3;->val$context:Landroid/content/Context;

    iget-object v0, p0, Lcom/legacywearable/library/LwLibraryUi$3;->val$root:Landroid/view/View;

    iget-object v1, p0, Lcom/legacywearable/library/LwLibraryUi$3;->val$line:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/legacywearable/library/LwLibraryUi$3;->val$row:Lcom/legacywearable/library/LwLibraryRow;

    # invokes: Lcom/legacywearable/library/LwLibraryUi;->showPopup(Landroid/content/Context;Landroid/view/View;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V
    invoke-static {p1, v0, v1, v2}, Lcom/legacywearable/library/LwLibraryUi;->access$300(Landroid/content/Context;Landroid/view/View;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V

    .line 449
    return-void
.end method
