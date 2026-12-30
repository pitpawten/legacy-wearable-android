.class public final Lcom/legacywearable/library/LwLibraryCatalog;
.super Ljava/lang/Object;
.source "LwLibraryCatalog.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static filter(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/legacywearable/library/LwLibraryRow;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/legacywearable/library/LwLibraryRow;",
            ">;"
        }
    .end annotation

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 78
    const/4 v1, 0x0

    :goto_6
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2d

    .line 79
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/legacywearable/library/LwLibraryRow;

    .line 80
    if-eqz v2, :cond_2a

    iget-object v3, v2, Lcom/legacywearable/library/LwLibraryRow;->name:Ljava/lang/String;

    if-eqz v3, :cond_2a

    iget-object v3, v2, Lcom/legacywearable/library/LwLibraryRow;->name:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_21

    .line 81
    goto :goto_2a

    .line 83
    :cond_21
    invoke-virtual {v2, p1}, Lcom/legacywearable/library/LwLibraryRow;->matchesFilter(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2a

    .line 84
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 78
    :cond_2a
    :goto_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 87
    :cond_2d
    return-object v0
.end method

.method public static load(Landroid/content/Context;)Ljava/util/List;
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/legacywearable/library/LwLibraryRow;",
            ">;"
        }
    .end annotation

    .line 20
    invoke-static/range {p0 .. p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->list(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 21
    invoke-static/range {p0 .. p0}, Lcom/legacywearable/library/LwWatchInventory;->load(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v1

    .line 22
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 23
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 25
    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_14
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_b1

    .line 26
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    move-object v14, v6

    check-cast v14, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    .line 27
    if-eqz v14, :cond_ad

    iget-object v6, v14, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    if-eqz v6, :cond_ad

    iget-object v6, v14, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_31

    .line 28
    goto/16 :goto_ad

    .line 30
    :cond_31
    iget-object v6, v14, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 31
    iget-object v6, v14, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/legacywearable/library/LwWatchInventory$Entry;

    .line 32
    if-eqz v6, :cond_43

    const-string v7, "both"

    goto :goto_45

    :cond_43
    const-string v7, "phone"

    :goto_45
    move-object v12, v7

    .line 33
    const-string v7, ""

    if-eqz v6, :cond_4e

    iget-object v8, v6, Lcom/legacywearable/library/LwWatchInventory$Entry;->kind:Ljava/lang/String;

    move-object v13, v8

    goto :goto_4f

    :cond_4e
    move-object v13, v7

    .line 34
    :goto_4f
    iget-object v8, v14, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->name:Ljava/lang/String;

    if-eqz v8, :cond_5f

    iget-object v8, v14, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->name:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_5f

    iget-object v8, v14, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->name:Ljava/lang/String;

    move-object v9, v8

    goto :goto_67

    .line 35
    :cond_5f
    if-eqz v6, :cond_64

    iget-object v8, v6, Lcom/legacywearable/library/LwWatchInventory$Entry;->name:Ljava/lang/String;

    goto :goto_66

    :cond_64
    iget-object v8, v14, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    :goto_66
    move-object v9, v8

    .line 36
    :goto_67
    const/4 v8, 0x1

    if-eqz v6, :cond_71

    iget-boolean v10, v6, Lcom/legacywearable/library/LwWatchInventory$Entry;->preload:Z

    if-eqz v10, :cond_71

    const/16 v17, 0x1

    goto :goto_73

    :cond_71
    const/16 v17, 0x0

    .line 37
    :goto_73
    if-eqz v6, :cond_7d

    iget-boolean v10, v6, Lcom/legacywearable/library/LwWatchInventory$Entry;->removable:Z

    if-eqz v10, :cond_7a

    goto :goto_7d

    :cond_7a
    const/16 v18, 0x0

    goto :goto_7f

    :cond_7d
    :goto_7d
    const/16 v18, 0x1

    .line 39
    :goto_7f
    if-eqz v6, :cond_97

    iget-object v6, v14, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->lastInstallStatus:Ljava/lang/String;

    const-string v8, "success"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_97

    .line 40
    iget-object v6, v14, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    move-object/from16 v10, p0

    invoke-static {v10, v6, v8, v7}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->setInstallStatus(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    .line 41
    iput-object v8, v14, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->lastInstallStatus:Ljava/lang/String;

    .line 42
    iput-object v7, v14, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->lastInstallError:Ljava/lang/String;

    goto :goto_99

    .line 39
    :cond_97
    move-object/from16 v10, p0

    .line 44
    :goto_99
    new-instance v7, Lcom/legacywearable/library/LwLibraryRow;

    iget-object v8, v14, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    iget-object v10, v14, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->version:Ljava/lang/String;

    iget-object v11, v14, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->type:Ljava/lang/String;

    iget-object v15, v14, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->previewFile:Ljava/lang/String;

    iget-object v6, v14, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->compatWarning:Ljava/lang/String;

    move-object/from16 v16, v6

    invoke-direct/range {v7 .. v18}, Lcom/legacywearable/library/LwLibraryRow;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;Ljava/lang/String;Ljava/lang/String;ZZ)V

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 25
    :cond_ad
    :goto_ad
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_14

    .line 48
    :cond_b1
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_b9
    :goto_b9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_12c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 49
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d0

    .line 50
    goto :goto_b9

    .line 52
    :cond_d0
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/legacywearable/library/LwWatchInventory$Entry;

    .line 53
    iget-object v4, v1, Lcom/legacywearable/library/LwWatchInventory$Entry;->id:Ljava/lang/String;

    if-eqz v4, :cond_b9

    iget-object v4, v1, Lcom/legacywearable/library/LwWatchInventory$Entry;->id:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :cond_b9

    iget-object v4, v1, Lcom/legacywearable/library/LwWatchInventory$Entry;->id:Ljava/lang/String;

    const/16 v5, 0x2e

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-gez v4, :cond_ed

    .line 54
    goto :goto_b9

    .line 56
    :cond_ed
    const-string v4, "face"

    iget-object v5, v1, Lcom/legacywearable/library/LwWatchInventory$Entry;->kind:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_fb

    .line 57
    const-string v4, "watchface"

    move-object v9, v4

    goto :goto_fe

    .line 58
    :cond_fb
    const-string v4, "app"

    move-object v9, v4

    .line 59
    :goto_fe
    iget-object v4, v1, Lcom/legacywearable/library/LwWatchInventory$Entry;->name:Ljava/lang/String;

    if-eqz v4, :cond_10d

    iget-object v4, v1, Lcom/legacywearable/library/LwWatchInventory$Entry;->name:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_10d

    iget-object v4, v1, Lcom/legacywearable/library/LwWatchInventory$Entry;->name:Ljava/lang/String;

    goto :goto_10f

    :cond_10d
    iget-object v4, v1, Lcom/legacywearable/library/LwWatchInventory$Entry;->id:Ljava/lang/String;

    :goto_10f
    move-object v7, v4

    .line 60
    new-instance v5, Lcom/legacywearable/library/LwLibraryRow;

    iget-object v6, v1, Lcom/legacywearable/library/LwWatchInventory$Entry;->id:Ljava/lang/String;

    iget-object v11, v1, Lcom/legacywearable/library/LwWatchInventory$Entry;->kind:Ljava/lang/String;

    iget-boolean v15, v1, Lcom/legacywearable/library/LwWatchInventory$Entry;->preload:Z

    iget-boolean v1, v1, Lcom/legacywearable/library/LwWatchInventory$Entry;->removable:Z

    const-string v8, ""

    const-string v10, "watch"

    const/4 v12, 0x0

    const-string v13, ""

    const-string v14, ""

    move/from16 v16, v1

    invoke-direct/range {v5 .. v16}, Lcom/legacywearable/library/LwLibraryRow;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;Ljava/lang/String;Ljava/lang/String;ZZ)V

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 62
    goto :goto_b9

    .line 64
    :cond_12c
    new-instance v0, Lcom/legacywearable/library/LwLibraryCatalog$1;

    invoke-direct {v0}, Lcom/legacywearable/library/LwLibraryCatalog$1;-><init>()V

    invoke-static {v3, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 73
    return-object v3
.end method
