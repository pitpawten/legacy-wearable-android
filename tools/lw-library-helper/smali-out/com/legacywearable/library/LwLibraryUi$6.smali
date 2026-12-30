.class Lcom/legacywearable/library/LwLibraryUi$6;
.super Ljava/lang/Object;
.source "LwLibraryUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/library/LwLibraryUi;->showPopup(Landroid/content/Context;Landroid/view/View;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V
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
.method constructor <init>(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 628
    iput-object p1, p0, Lcom/legacywearable/library/LwLibraryUi$6;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/legacywearable/library/LwLibraryUi$6;->val$root:Landroid/view/View;

    iput-object p3, p0, Lcom/legacywearable/library/LwLibraryUi$6;->val$row:Lcom/legacywearable/library/LwLibraryRow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 630
    iget-object v0, p0, Lcom/legacywearable/library/LwLibraryUi$6;->val$context:Landroid/content/Context;

    iget-object v1, p0, Lcom/legacywearable/library/LwLibraryUi$6;->val$root:Landroid/view/View;

    iget-object v2, p0, Lcom/legacywearable/library/LwLibraryUi$6;->val$row:Lcom/legacywearable/library/LwLibraryRow;

    # invokes: Lcom/legacywearable/library/LwLibraryUi;->beginUninstall(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V
    invoke-static {v0, v1, v2}, Lcom/legacywearable/library/LwLibraryUi;->access$500(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V

    .line 631
    return-void
.end method
