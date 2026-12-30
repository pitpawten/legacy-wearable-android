.class Lcom/legacywearable/library/LwLibraryUi$11;
.super Ljava/lang/Object;
.source "LwLibraryUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/library/LwLibraryUi;->addMenuItem(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;IZLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$action:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 697
    iput-object p1, p0, Lcom/legacywearable/library/LwLibraryUi$11;->val$action:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 699
    # invokes: Lcom/legacywearable/library/LwLibraryUi;->dismissPopup()V
    invoke-static {}, Lcom/legacywearable/library/LwLibraryUi;->access$900()V

    .line 700
    iget-object p1, p0, Lcom/legacywearable/library/LwLibraryUi$11;->val$action:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 701
    return-void
.end method
