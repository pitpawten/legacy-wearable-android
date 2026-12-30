.class Lcom/legacywearable/library/LwLibraryUi$2;
.super Ljava/lang/Object;
.source "LwLibraryUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/library/LwLibraryUi;->tab(Landroid/content/Context;IILjava/lang/String;Ljava/lang/String;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$filter:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 358
    iput-object p1, p0, Lcom/legacywearable/library/LwLibraryUi$2;->val$filter:Ljava/lang/String;

    iput-object p2, p0, Lcom/legacywearable/library/LwLibraryUi$2;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 360
    iget-object v0, p0, Lcom/legacywearable/library/LwLibraryUi$2;->val$filter:Ljava/lang/String;

    # setter for: Lcom/legacywearable/library/LwLibraryUi;->sFilter:Ljava/lang/String;
    invoke-static {v0}, Lcom/legacywearable/library/LwLibraryUi;->access$102(Ljava/lang/String;)Ljava/lang/String;

    .line 361
    # invokes: Lcom/legacywearable/library/LwLibraryUi;->findRoot(Landroid/view/View;)Landroid/view/View;
    invoke-static {p1}, Lcom/legacywearable/library/LwLibraryUi;->access$200(Landroid/view/View;)Landroid/view/View;

    move-result-object p1

    .line 362
    iget-object v0, p0, Lcom/legacywearable/library/LwLibraryUi$2;->val$context:Landroid/content/Context;

    invoke-static {p1, v0}, Lcom/legacywearable/library/LwLibraryUi;->refresh(Landroid/view/View;Landroid/content/Context;)V

    .line 363
    return-void
.end method
