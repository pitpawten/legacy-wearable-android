.class Lcom/legacywearable/library/LwLibraryCatalog$1;
.super Ljava/lang/Object;
.source "LwLibraryCatalog.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/library/LwLibraryCatalog;->load(Landroid/content/Context;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/legacywearable/library/LwLibraryRow;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/legacywearable/library/LwLibraryRow;Lcom/legacywearable/library/LwLibraryRow;)I
    .registers 5

    .line 66
    iget-object v0, p1, Lcom/legacywearable/library/LwLibraryRow;->name:Ljava/lang/String;

    iget-object v1, p2, Lcom/legacywearable/library/LwLibraryRow;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    .line 67
    if-eqz v0, :cond_b

    .line 68
    return v0

    .line 70
    :cond_b
    iget-object p1, p1, Lcom/legacywearable/library/LwLibraryRow;->id:Ljava/lang/String;

    iget-object p2, p2, Lcom/legacywearable/library/LwLibraryRow;->id:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 64
    check-cast p1, Lcom/legacywearable/library/LwLibraryRow;

    check-cast p2, Lcom/legacywearable/library/LwLibraryRow;

    invoke-virtual {p0, p1, p2}, Lcom/legacywearable/library/LwLibraryCatalog$1;->compare(Lcom/legacywearable/library/LwLibraryRow;Lcom/legacywearable/library/LwLibraryRow;)I

    move-result p1

    return p1
.end method
