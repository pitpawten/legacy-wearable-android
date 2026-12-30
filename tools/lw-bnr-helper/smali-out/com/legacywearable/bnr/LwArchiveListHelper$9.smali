.class Lcom/legacywearable/bnr/LwArchiveListHelper$9;
.super Ljava/lang/Object;
.source "LwArchiveListHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/bnr/LwArchiveListHelper;->confirmRestore(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$archive:Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$root:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 370
    iput-object p1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$9;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$9;->val$root:Landroid/view/View;

    iput-object p3, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$9;->val$archive:Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 372
    iget-object p1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$9;->val$context:Landroid/content/Context;

    iget-object p2, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$9;->val$root:Landroid/view/View;

    iget-object v0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$9;->val$archive:Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    # invokes: Lcom/legacywearable/bnr/LwArchiveListHelper;->runRestore(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V
    invoke-static {p1, p2, v0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->access$1000(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V

    .line 373
    return-void
.end method
