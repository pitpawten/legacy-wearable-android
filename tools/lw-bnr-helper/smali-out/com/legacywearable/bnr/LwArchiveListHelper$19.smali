.class Lcom/legacywearable/bnr/LwArchiveListHelper$19;
.super Ljava/lang/Object;
.source "LwArchiveListHelper.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/bnr/LwArchiveListHelper;->scan(Landroid/content/Context;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 645
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)I
    .registers 6

    .line 647
    iget-wide v0, p2, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->createdAtMs:J

    iget-wide p1, p1, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->createdAtMs:J

    sub-long/2addr v0, p1

    .line 648
    const-wide/16 p1, 0x0

    cmp-long v2, v0, p1

    if-gez v2, :cond_d

    const/4 p1, -0x1

    return p1

    .line 649
    :cond_d
    if-lez v2, :cond_11

    const/4 p1, 0x1

    return p1

    .line 650
    :cond_11
    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 645
    check-cast p1, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    check-cast p2, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    invoke-virtual {p0, p1, p2}, Lcom/legacywearable/bnr/LwArchiveListHelper$19;->compare(Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)I

    move-result p1

    return p1
.end method
