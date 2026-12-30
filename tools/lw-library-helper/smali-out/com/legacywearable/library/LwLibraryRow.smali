.class public final Lcom/legacywearable/library/LwLibraryRow;
.super Ljava/lang/Object;
.source "LwLibraryRow.java"


# static fields
.field public static final FILTER_ALL:Ljava/lang/String; = "all"

.field public static final FILTER_APP:Ljava/lang/String; = "app"

.field public static final FILTER_FACE:Ljava/lang/String; = "face"

.field public static final STATE_BOTH:Ljava/lang/String; = "both"

.field public static final STATE_PHONE:Ljava/lang/String; = "phone"

.field public static final STATE_WATCH:Ljava/lang/String; = "watch"


# instance fields
.field public final compatWarning:Ljava/lang/String;

.field public final id:Ljava/lang/String;

.field public final name:Ljava/lang/String;

.field public final preload:Z

.field public final previewFile:Ljava/lang/String;

.field public final record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

.field public final removable:Z

.field public final state:Ljava/lang/String;

.field public final type:Ljava/lang/String;

.field public final version:Ljava/lang/String;

.field public final watchKind:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;Ljava/lang/String;Ljava/lang/String;ZZ)V
    .registers 13

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/legacywearable/library/LwLibraryRow;->id:Ljava/lang/String;

    .line 34
    if-eqz p2, :cond_f

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_e

    goto :goto_f

    :cond_e
    move-object p1, p2

    :cond_f
    :goto_f
    iput-object p1, p0, Lcom/legacywearable/library/LwLibraryRow;->name:Ljava/lang/String;

    .line 35
    const-string p1, ""

    if-nez p3, :cond_16

    move-object p3, p1

    :cond_16
    iput-object p3, p0, Lcom/legacywearable/library/LwLibraryRow;->version:Ljava/lang/String;

    .line 36
    iput-object p4, p0, Lcom/legacywearable/library/LwLibraryRow;->type:Ljava/lang/String;

    .line 37
    iput-object p5, p0, Lcom/legacywearable/library/LwLibraryRow;->state:Ljava/lang/String;

    .line 38
    if-nez p6, :cond_1f

    move-object p6, p1

    :cond_1f
    iput-object p6, p0, Lcom/legacywearable/library/LwLibraryRow;->watchKind:Ljava/lang/String;

    .line 39
    iput-object p7, p0, Lcom/legacywearable/library/LwLibraryRow;->record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    .line 40
    if-nez p8, :cond_26

    move-object p8, p1

    :cond_26
    iput-object p8, p0, Lcom/legacywearable/library/LwLibraryRow;->previewFile:Ljava/lang/String;

    .line 41
    if-nez p9, :cond_2b

    move-object p9, p1

    :cond_2b
    iput-object p9, p0, Lcom/legacywearable/library/LwLibraryRow;->compatWarning:Ljava/lang/String;

    .line 42
    iput-boolean p10, p0, Lcom/legacywearable/library/LwLibraryRow;->preload:Z

    .line 43
    iput-boolean p11, p0, Lcom/legacywearable/library/LwLibraryRow;->removable:Z

    .line 44
    return-void
.end method


# virtual methods
.method public hasLocalFile()Z
    .registers 3

    .line 47
    iget-object v0, p0, Lcom/legacywearable/library/LwLibraryRow;->record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/legacywearable/library/LwLibraryRow;->state:Ljava/lang/String;

    .line 48
    const-string v1, "phone"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    const-string v0, "both"

    iget-object v1, p0, Lcom/legacywearable/library/LwLibraryRow;->state:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    :cond_18
    const/4 v0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    .line 47
    :goto_1b
    return v0
.end method

.method public isFace()Z
    .registers 3

    .line 91
    const-string v0, "watchface"

    iget-object v1, p0, Lcom/legacywearable/library/LwLibraryRow;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    iget-object v0, p0, Lcom/legacywearable/library/LwLibraryRow;->watchKind:Ljava/lang/String;

    .line 92
    const-string v1, "face"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_17

    :cond_15
    const/4 v0, 0x0

    goto :goto_18

    :cond_17
    :goto_17
    const/4 v0, 0x1

    .line 91
    :goto_18
    return v0
.end method

.method public matchesFilter(Ljava/lang/String;)Z
    .registers 6

    .line 61
    const/4 v0, 0x1

    if-eqz p1, :cond_5e

    const-string v1, "all"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_5e

    .line 64
    :cond_c
    const-string v1, "face"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2c

    .line 65
    const-string p1, "watchface"

    iget-object v2, p0, Lcom/legacywearable/library/LwLibraryRow;->type:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2a

    iget-object p1, p0, Lcom/legacywearable/library/LwLibraryRow;->watchKind:Ljava/lang/String;

    .line 66
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_28

    goto :goto_2a

    :cond_28
    const/4 v0, 0x0

    goto :goto_2b

    :cond_2a
    :goto_2a
    nop

    .line 65
    :goto_2b
    return v0

    .line 68
    :cond_2c
    const-string v1, "app"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5d

    .line 69
    iget-object p1, p0, Lcom/legacywearable/library/LwLibraryRow;->type:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5b

    iget-object p1, p0, Lcom/legacywearable/library/LwLibraryRow;->watchKind:Ljava/lang/String;

    .line 70
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5b

    iget-object p1, p0, Lcom/legacywearable/library/LwLibraryRow;->watchKind:Ljava/lang/String;

    .line 71
    const-string v1, "ime"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5b

    iget-object p1, p0, Lcom/legacywearable/library/LwLibraryRow;->type:Ljava/lang/String;

    .line 72
    const-string v1, "unknown"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_59

    goto :goto_5b

    :cond_59
    const/4 v0, 0x0

    goto :goto_5c

    :cond_5b
    :goto_5b
    nop

    .line 69
    :goto_5c
    return v0

    .line 74
    :cond_5d
    return v0

    .line 62
    :cond_5e
    :goto_5e
    return v0
.end method

.method public stateLabel()Ljava/lang/String;
    .registers 3

    .line 78
    const-string v0, "phone"

    iget-object v1, p0, Lcom/legacywearable/library/LwLibraryRow;->state:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 79
    const-string v0, "Phone only"

    return-object v0

    .line 81
    :cond_d
    const-string v0, "watch"

    iget-object v1, p0, Lcom/legacywearable/library/LwLibraryRow;->state:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 82
    iget-boolean v0, p0, Lcom/legacywearable/library/LwLibraryRow;->preload:Z

    if-eqz v0, :cond_1e

    const-string v0, "On watch \u00b7 built-in"

    goto :goto_20

    :cond_1e
    const-string v0, "On watch"

    :goto_20
    return-object v0

    .line 84
    :cond_21
    const-string v0, "both"

    iget-object v1, p0, Lcom/legacywearable/library/LwLibraryRow;->state:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 85
    const-string v0, "Both"

    return-object v0

    .line 87
    :cond_2e
    iget-object v0, p0, Lcom/legacywearable/library/LwLibraryRow;->state:Ljava/lang/String;

    return-object v0
.end method

.method public uninstallNeedsFileWarning()Z
    .registers 3

    .line 56
    invoke-virtual {p0}, Lcom/legacywearable/library/LwLibraryRow;->hasLocalFile()Z

    move-result v0

    if-nez v0, :cond_1c

    iget-object v0, p0, Lcom/legacywearable/library/LwLibraryRow;->state:Ljava/lang/String;

    .line 57
    const-string v1, "watch"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    const-string v0, "both"

    iget-object v1, p0, Lcom/legacywearable/library/LwLibraryRow;->state:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    :cond_1a
    const/4 v0, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v0, 0x0

    .line 56
    :goto_1d
    return v0
.end method
