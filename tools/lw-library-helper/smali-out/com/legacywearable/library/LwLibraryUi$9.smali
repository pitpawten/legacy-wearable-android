.class Lcom/legacywearable/library/LwLibraryUi$9;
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

.field final synthetic val$row:Lcom/legacywearable/library/LwLibraryRow;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/legacywearable/library/LwLibraryRow;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 655
    iput-object p1, p0, Lcom/legacywearable/library/LwLibraryUi$9;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/legacywearable/library/LwLibraryUi$9;->val$row:Lcom/legacywearable/library/LwLibraryRow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 657
    iget-object v0, p0, Lcom/legacywearable/library/LwLibraryUi$9;->val$context:Landroid/content/Context;

    iget-object v1, p0, Lcom/legacywearable/library/LwLibraryUi$9;->val$row:Lcom/legacywearable/library/LwLibraryRow;

    # invokes: Lcom/legacywearable/library/LwLibraryUi;->showDetails(Landroid/content/Context;Lcom/legacywearable/library/LwLibraryRow;)V
    invoke-static {v0, v1}, Lcom/legacywearable/library/LwLibraryUi;->access$700(Landroid/content/Context;Lcom/legacywearable/library/LwLibraryRow;)V

    .line 658
    return-void
.end method
