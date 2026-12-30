.class Lcom/legacywearable/library/LwLibraryEntry$1;
.super Ljava/lang/Object;
.source "LwLibraryEntry.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/library/LwLibraryEntry;->open(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$filter:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 44
    iput-object p1, p0, Lcom/legacywearable/library/LwLibraryEntry$1;->val$filter:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    .line 46
    const-string p1, "addDataToIntent"

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2e

    if-eqz p3, :cond_2e

    array-length p1, p3

    if-lez p1, :cond_2e

    const/4 p1, 0x0

    aget-object p2, p3, p1

    instance-of p2, p2, Landroid/content/Intent;

    if-eqz p2, :cond_2e

    .line 48
    aget-object p2, p3, p1

    check-cast p2, Landroid/content/Intent;

    const-string v0, "lw_library_type"

    iget-object v1, p0, Lcom/legacywearable/library/LwLibraryEntry$1;->val$filter:Ljava/lang/String;

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 49
    aget-object p1, p3, p1

    check-cast p1, Landroid/content/Intent;

    const-string p2, "fagmentExtra"

    iget-object p3, p0, Lcom/legacywearable/library/LwLibraryEntry$1;->val$filter:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 51
    :cond_2e
    const/4 p1, 0x0

    return-object p1
.end method
