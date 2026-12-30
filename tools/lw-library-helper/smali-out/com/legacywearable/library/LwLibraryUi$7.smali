.class Lcom/legacywearable/library/LwLibraryUi$7;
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

    .line 635
    iput-object p1, p0, Lcom/legacywearable/library/LwLibraryUi$7;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/legacywearable/library/LwLibraryUi$7;->val$row:Lcom/legacywearable/library/LwLibraryRow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 637
    iget-object v0, p0, Lcom/legacywearable/library/LwLibraryUi$7;->val$context:Landroid/content/Context;

    iget-object v1, p0, Lcom/legacywearable/library/LwLibraryUi$7;->val$row:Lcom/legacywearable/library/LwLibraryRow;

    invoke-static {v0, v1}, Lcom/legacywearable/library/LwLibraryActions;->export(Landroid/content/Context;Lcom/legacywearable/library/LwLibraryRow;)Ljava/lang/String;

    move-result-object v0

    .line 638
    if-eqz v0, :cond_f

    .line 639
    iget-object v1, p0, Lcom/legacywearable/library/LwLibraryUi$7;->val$context:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/legacywearable/library/LwLibraryActions;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 641
    :cond_f
    return-void
.end method
