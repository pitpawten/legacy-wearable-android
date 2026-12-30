.class Lcom/legacywearable/bnr/LwArchiveListHelper$6;
.super Ljava/lang/Object;
.source "LwArchiveListHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/bnr/LwArchiveListHelper;->confirmAndBackup(Landroid/content/Context;Landroid/view/View;)V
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

    .line 269
    iput-object p1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$6;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$6;->val$root:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 271
    iget-object p1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$6;->val$context:Landroid/content/Context;

    iget-object p2, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$6;->val$root:Landroid/view/View;

    # invokes: Lcom/legacywearable/bnr/LwArchiveListHelper;->runBackup(Landroid/content/Context;Landroid/view/View;)V
    invoke-static {p1, p2}, Lcom/legacywearable/bnr/LwArchiveListHelper;->access$500(Landroid/content/Context;Landroid/view/View;)V

    .line 272
    return-void
.end method
