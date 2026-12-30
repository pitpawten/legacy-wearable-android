.class Lcom/legacywearable/library/LwLibraryUi$15;
.super Ljava/lang/Object;
.source "LwLibraryUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/library/LwLibraryUi;->scheduleRefreshPasses(Landroid/view/View;Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$last:Z

.field final synthetic val$pass:I

.field final synthetic val$root:Landroid/view/View;


# direct methods
.method constructor <init>(ILandroid/content/Context;ZLandroid/view/View;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 820
    iput p1, p0, Lcom/legacywearable/library/LwLibraryUi$15;->val$pass:I

    iput-object p2, p0, Lcom/legacywearable/library/LwLibraryUi$15;->val$context:Landroid/content/Context;

    iput-boolean p3, p0, Lcom/legacywearable/library/LwLibraryUi$15;->val$last:Z

    iput-object p4, p0, Lcom/legacywearable/library/LwLibraryUi$15;->val$root:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 822
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "post-op refresh pass "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/legacywearable/library/LwLibraryUi$15;->val$pass:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LwLibraryUi"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 823
    iget-object v0, p0, Lcom/legacywearable/library/LwLibraryUi$15;->val$context:Landroid/content/Context;

    # invokes: Lcom/legacywearable/library/LwLibraryUi;->checkPendingOps(Landroid/content/Context;)V
    invoke-static {v0}, Lcom/legacywearable/library/LwLibraryUi;->access$1100(Landroid/content/Context;)V

    .line 824
    iget-boolean v0, p0, Lcom/legacywearable/library/LwLibraryUi$15;->val$last:Z

    if-eqz v0, :cond_40

    # getter for: Lcom/legacywearable/library/LwLibraryUi;->sPendingInstallId:Ljava/lang/String;
    invoke-static {}, Lcom/legacywearable/library/LwLibraryUi;->access$1200()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2f

    # getter for: Lcom/legacywearable/library/LwLibraryUi;->sPendingUninstallId:Ljava/lang/String;
    invoke-static {}, Lcom/legacywearable/library/LwLibraryUi;->access$1300()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_40

    .line 826
    :cond_2f
    iget-object v0, p0, Lcom/legacywearable/library/LwLibraryUi$15;->val$context:Landroid/content/Context;

    const-string v1, "Still working \u2014 check the watch"

    invoke-static {v0, v1}, Lcom/legacywearable/library/LwLibraryActions;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 827
    const/4 v0, 0x0

    # setter for: Lcom/legacywearable/library/LwLibraryUi;->sPendingInstallId:Ljava/lang/String;
    invoke-static {v0}, Lcom/legacywearable/library/LwLibraryUi;->access$1202(Ljava/lang/String;)Ljava/lang/String;

    .line 828
    # setter for: Lcom/legacywearable/library/LwLibraryUi;->sPendingUninstallId:Ljava/lang/String;
    invoke-static {v0}, Lcom/legacywearable/library/LwLibraryUi;->access$1302(Ljava/lang/String;)Ljava/lang/String;

    .line 829
    # setter for: Lcom/legacywearable/library/LwLibraryUi;->sPendingUninstallName:Ljava/lang/String;
    invoke-static {v0}, Lcom/legacywearable/library/LwLibraryUi;->access$1402(Ljava/lang/String;)Ljava/lang/String;

    .line 831
    :cond_40
    # getter for: Lcom/legacywearable/library/LwLibraryUi;->sBoundRoot:Landroid/view/View;
    invoke-static {}, Lcom/legacywearable/library/LwLibraryUi;->access$1500()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_4b

    # getter for: Lcom/legacywearable/library/LwLibraryUi;->sBoundRoot:Landroid/view/View;
    invoke-static {}, Lcom/legacywearable/library/LwLibraryUi;->access$1500()Landroid/view/View;

    move-result-object v0

    goto :goto_4d

    :cond_4b
    iget-object v0, p0, Lcom/legacywearable/library/LwLibraryUi$15;->val$root:Landroid/view/View;

    .line 832
    :goto_4d
    iget-object v1, p0, Lcom/legacywearable/library/LwLibraryUi$15;->val$context:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/legacywearable/library/LwLibraryUi;->refresh(Landroid/view/View;Landroid/content/Context;)V

    .line 833
    return-void
.end method
