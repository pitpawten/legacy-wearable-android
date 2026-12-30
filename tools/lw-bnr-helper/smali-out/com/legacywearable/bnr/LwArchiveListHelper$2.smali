.class Lcom/legacywearable/bnr/LwArchiveListHelper$2;
.super Ljava/lang/Object;
.source "LwArchiveListHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/bnr/LwArchiveListHelper;->wireTopActions(Landroid/content/Context;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$root:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 105
    iput-object p1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$2;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$2;->val$root:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 107
    iget-object p1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$2;->val$context:Landroid/content/Context;

    iget-object v0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$2;->val$root:Landroid/view/View;

    # invokes: Lcom/legacywearable/bnr/LwArchiveListHelper;->beginRestoreFromTop(Landroid/content/Context;Landroid/view/View;)V
    invoke-static {p1, v0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->access$100(Landroid/content/Context;Landroid/view/View;)V

    .line 108
    return-void
.end method
