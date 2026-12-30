.class Lcom/legacywearable/library/LwLibraryUi$1;
.super Ljava/lang/Object;
.source "LwLibraryUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/library/LwLibraryUi;->buildEmpty(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 322
    iput-object p1, p0, Lcom/legacywearable/library/LwLibraryUi$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 324
    iget-object p1, p0, Lcom/legacywearable/library/LwLibraryUi$1;->val$context:Landroid/content/Context;

    const/4 v0, 0x0

    # invokes: Lcom/legacywearable/library/LwLibraryUi;->resolveActivity(Ljava/lang/Object;Landroid/content/Context;)Landroid/app/Activity;
    invoke-static {v0, p1}, Lcom/legacywearable/library/LwLibraryUi;->access$000(Ljava/lang/Object;Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p1

    .line 325
    invoke-static {v0, p1}, Lcom/legacywearable/library/LwLibraryActions;->startImport(Ljava/lang/Object;Landroid/app/Activity;)V

    .line 326
    return-void
.end method
