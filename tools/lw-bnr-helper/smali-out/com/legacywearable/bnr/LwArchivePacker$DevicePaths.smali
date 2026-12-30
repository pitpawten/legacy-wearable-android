.class final Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;
.super Ljava/lang/Object;
.source "LwArchivePacker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/legacywearable/bnr/LwArchivePacker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DevicePaths"
.end annotation


# instance fields
.field final deContext:Landroid/content/Context;

.field final deviceId:Ljava/lang/String;

.field final hmBackupModelDir:Ljava/io/File;

.field final mac:Ljava/lang/String;

.field final model:Ljava/lang/String;

.field final modelDir:Ljava/io/File;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Ljava/io/File;)V
    .registers 6

    .line 639
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 640
    iput-object p1, p0, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->deContext:Landroid/content/Context;

    .line 641
    iput-object p2, p0, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->mac:Ljava/lang/String;

    .line 642
    iput-object p3, p0, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->model:Ljava/lang/String;

    .line 643
    const-string p1, ":"

    const-string p3, ""

    invoke-virtual {p2, p1, p3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->deviceId:Ljava/lang/String;

    .line 644
    iput-object p4, p0, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->modelDir:Ljava/io/File;

    .line 645
    iput-object p5, p0, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->hmBackupModelDir:Ljava/io/File;

    .line 646
    return-void
.end method

.method static resolve(Landroid/content/Context;)Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;
    .registers 10

    .line 649
    invoke-virtual {p0}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object v1

    .line 650
    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    .line 651
    const/4 v3, 0x0

    if-eqz v2, :cond_ec

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_13

    goto/16 :goto_ec

    .line 654
    :cond_13
    nop

    .line 656
    const/4 v4, 0x0

    :try_start_15
    const-string v0, "com.samsung.android.gearoplugin.util.HostManagerUtils"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 657
    const-string v5, "getCurrentDeviceID"

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Class;

    const-class v8, Landroid/content/Context;

    aput-object v8, v7, v4

    invoke-virtual {v0, v5, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v5, v6, [Ljava/lang/Object;

    aput-object p0, v5, v4

    invoke-virtual {v0, v3, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_32} :catch_33

    .line 659
    goto :goto_35

    .line 658
    :catch_33
    move-exception v0

    move-object p0, v3

    .line 660
    :goto_35
    nop

    .line 661
    if-eqz p0, :cond_44

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_44

    .line 662
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v2, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_45

    .line 664
    :cond_44
    move-object v0, v3

    :goto_45
    if-eqz v0, :cond_4d

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_7a

    .line 665
    :cond_4d
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    .line 666
    if-eqz v2, :cond_7a

    .line 667
    const/4 v5, 0x0

    :goto_54
    array-length v6, v2

    if-ge v5, v6, :cond_7a

    .line 668
    aget-object v6, v2, v5

    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_77

    aget-object v6, v2, v5

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x3a

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-lez v6, :cond_77

    .line 669
    aget-object v0, v2, v5

    .line 670
    aget-object p0, v2, v5

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    .line 671
    move-object v2, p0

    goto :goto_7b

    .line 667
    :cond_77
    add-int/lit8 v5, v5, 0x1

    goto :goto_54

    .line 676
    :cond_7a
    move-object v2, p0

    :goto_7b
    if-eqz v0, :cond_eb

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-nez p0, :cond_85

    goto/16 :goto_eb

    .line 679
    :cond_85
    nop

    .line 680
    nop

    .line 681
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 682
    if-eqz p0, :cond_b3

    .line 683
    nop

    :goto_8e
    array-length v5, p0

    if-ge v4, v5, :cond_b3

    .line 684
    aget-object v5, p0, v4

    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_b0

    aget-object v5, p0, v4

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "SM-"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_b0

    .line 685
    aget-object v5, p0, v4

    .line 686
    aget-object p0, p0, v4

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    .line 687
    goto :goto_b5

    .line 683
    :cond_b0
    add-int/lit8 v4, v4, 0x1

    goto :goto_8e

    .line 691
    :cond_b3
    move-object p0, v3

    move-object v5, p0

    :goto_b5
    const-string v4, "unknown"

    if-nez v5, :cond_cb

    .line 693
    new-instance p0, Ljava/io/File;

    const-string v5, "clocklist.xml"

    invoke-direct {p0, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_ca

    .line 694
    nop

    .line 695
    move-object v5, v0

    move-object v3, v4

    goto :goto_cc

    .line 697
    :cond_ca
    return-object v3

    .line 691
    :cond_cb
    move-object v3, p0

    .line 700
    :goto_cc
    new-instance p0, Ljava/io/File;

    const-string v6, "hmBackup"

    invoke-direct {p0, v0, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 701
    if-eqz v3, :cond_e2

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e2

    .line 702
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object p0, v0

    goto :goto_e3

    :cond_e2
    nop

    .line 703
    :goto_e3
    new-instance v0, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;

    move-object v4, v5

    move-object v5, p0

    invoke-direct/range {v0 .. v5}, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Ljava/io/File;)V

    return-object v0

    .line 677
    :cond_eb
    :goto_eb
    return-object v3

    .line 652
    :cond_ec
    :goto_ec
    return-object v3
.end method
