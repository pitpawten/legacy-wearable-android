.class public final Lcom/samsung/android/gearoplugin/localstore/LocalStore;
.super Ljava/lang/Object;
.source "LocalStore.java"


# static fields
.field private static final COPY_BUF:I = 0x2000

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAX_ICON_BYTES:J = 0x200000L

.field private static final MAX_INDEX_BYTES:I = 0x200000

.field private static final TAG:Ljava/lang/String; = "LocalStore"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 39
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->LOCK:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    return-void
.end method

.method static copyFile(Ljava/io/File;Ljava/io/File;)Z
    .registers 6

    .line 686
    nop

    .line 687
    nop

    .line 689
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_4
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_9} :catch_3d
    .catchall {:try_start_4 .. :try_end_9} :catchall_3a

    .line 690
    :try_start_9
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_e} :catch_36
    .catchall {:try_start_9 .. :try_end_e} :catchall_32

    .line 691
    const/16 p1, 0x2000

    :try_start_10
    new-array p1, p1, [B

    .line 693
    :goto_12
    invoke-virtual {v2, p1}, Ljava/io/FileInputStream;->read([B)I

    move-result v1

    if-ltz v1, :cond_1c

    .line 694
    invoke-virtual {p0, p1, v0, v1}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_12

    .line 696
    :cond_1c
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->flush()V
    :try_end_1f
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_1f} :catch_30
    .catchall {:try_start_10 .. :try_end_1f} :catchall_2e

    .line 697
    nop

    .line 702
    nop

    .line 704
    :try_start_21
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_21 .. :try_end_24} :catch_25

    .line 706
    goto :goto_26

    .line 705
    :catch_25
    move-exception p1

    .line 708
    :goto_26
    nop

    .line 710
    :try_start_27
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_2a} :catch_2b

    .line 712
    goto :goto_2c

    .line 711
    :catch_2b
    move-exception p0

    .line 697
    :goto_2c
    const/4 p0, 0x1

    return p0

    .line 702
    :catchall_2e
    move-exception p1

    goto :goto_34

    .line 698
    :catch_30
    move-exception p1

    goto :goto_38

    .line 702
    :catchall_32
    move-exception p1

    move-object p0, v1

    :goto_34
    move-object v1, v2

    goto :goto_57

    .line 698
    :catch_36
    move-exception p1

    move-object p0, v1

    :goto_38
    move-object v1, v2

    goto :goto_3f

    .line 702
    :catchall_3a
    move-exception p1

    move-object p0, v1

    goto :goto_57

    .line 698
    :catch_3d
    move-exception p1

    move-object p0, v1

    .line 699
    :goto_3f
    :try_start_3f
    const-string v2, "LocalStore"

    const-string v3, "copy failed"

    invoke-static {v2, v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_46
    .catchall {:try_start_3f .. :try_end_46} :catchall_56

    .line 700
    nop

    .line 702
    if-eqz v1, :cond_4e

    .line 704
    :try_start_49
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_4c
    .catch Ljava/io/IOException; {:try_start_49 .. :try_end_4c} :catch_4d

    .line 706
    goto :goto_4e

    .line 705
    :catch_4d
    move-exception p1

    .line 708
    :cond_4e
    :goto_4e
    if-eqz p0, :cond_55

    .line 710
    :try_start_50
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_53
    .catch Ljava/io/IOException; {:try_start_50 .. :try_end_53} :catch_54

    .line 712
    goto :goto_55

    .line 711
    :catch_54
    move-exception p0

    .line 700
    :cond_55
    :goto_55
    return v0

    .line 702
    :catchall_56
    move-exception p1

    :goto_57
    if-eqz v1, :cond_5e

    .line 704
    :try_start_59
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_5c
    .catch Ljava/io/IOException; {:try_start_59 .. :try_end_5c} :catch_5d

    .line 706
    goto :goto_5e

    .line 705
    :catch_5d
    move-exception v0

    .line 708
    :cond_5e
    :goto_5e
    if-eqz p0, :cond_65

    .line 710
    :try_start_60
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_63
    .catch Ljava/io/IOException; {:try_start_60 .. :try_end_63} :catch_64

    .line 712
    goto :goto_65

    .line 711
    :catch_64
    move-exception p0

    .line 714
    :cond_65
    :goto_65
    throw p1
.end method

.method private static copyStreamLimited(Ljava/io/InputStream;Ljava/io/File;J)Z
    .registers 13

    .line 718
    nop

    .line 720
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_8} :catch_3c
    .catchall {:try_start_3 .. :try_end_8} :catchall_3a

    .line 721
    const/16 v3, 0x2000

    :try_start_a
    new-array v3, v3, [B

    .line 722
    const-wide/16 v4, 0x0

    .line 724
    :goto_e
    invoke-virtual {p0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v6

    if-ltz v6, :cond_28

    .line 725
    int-to-long v7, v6

    add-long/2addr v4, v7

    .line 726
    cmp-long v7, v4, p2

    if-lez v7, :cond_24

    .line 727
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_1d} :catch_37
    .catchall {:try_start_a .. :try_end_1d} :catchall_34

    .line 728
    nop

    .line 729
    :try_start_1e
    invoke-static {p1}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->deleteQuietly(Ljava/io/File;)V
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_21} :catch_3c
    .catchall {:try_start_1e .. :try_end_21} :catchall_3a

    .line 730
    nop

    .line 740
    nop

    .line 730
    return v0

    .line 732
    :cond_24
    :try_start_24
    invoke-virtual {v2, v3, v0, v6}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_e

    .line 734
    :cond_28
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V
    :try_end_2b
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_2b} :catch_37
    .catchall {:try_start_24 .. :try_end_2b} :catchall_34

    .line 735
    nop

    .line 740
    nop

    .line 742
    :try_start_2d
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_30
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_30} :catch_31

    .line 744
    goto :goto_32

    .line 743
    :catch_31
    move-exception p0

    .line 735
    :goto_32
    const/4 p0, 0x1

    return p0

    .line 740
    :catchall_34
    move-exception p0

    move-object v1, v2

    goto :goto_4d

    .line 736
    :catch_37
    move-exception p0

    move-object v1, v2

    goto :goto_3d

    .line 740
    :catchall_3a
    move-exception p0

    goto :goto_4d

    .line 736
    :catch_3c
    move-exception p0

    .line 737
    :goto_3d
    :try_start_3d
    const-string p1, "LocalStore"

    const-string p2, "stream copy failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_44
    .catchall {:try_start_3d .. :try_end_44} :catchall_3a

    .line 738
    nop

    .line 740
    if-eqz v1, :cond_4c

    .line 742
    :try_start_47
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_4a
    .catch Ljava/io/IOException; {:try_start_47 .. :try_end_4a} :catch_4b

    .line 744
    goto :goto_4c

    .line 743
    :catch_4b
    move-exception p0

    .line 738
    :cond_4c
    :goto_4c
    return v0

    .line 740
    :goto_4d
    if-eqz v1, :cond_54

    .line 742
    :try_start_4f
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_52
    .catch Ljava/io/IOException; {:try_start_4f .. :try_end_52} :catch_53

    .line 744
    goto :goto_54

    .line 743
    :catch_53
    move-exception p1

    .line 746
    :cond_54
    :goto_54
    throw p0
.end method

.method private static deleteChild(Ljava/io/File;Ljava/lang/String;)V
    .registers 3

    .line 658
    invoke-static {p1}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->isSafeChildName(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 659
    return-void

    .line 661
    :cond_7
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->deleteQuietly(Ljava/io/File;)V

    .line 662
    return-void
.end method

.method private static deleteQuietly(Ljava/io/File;)V
    .registers 3

    .line 776
    if-eqz p0, :cond_2a

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2a

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result v0

    if-nez v0, :cond_2a

    .line 777
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "could not delete "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "LocalStore"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 779
    :cond_2a
    return-void
.end method

.method private static extensionOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 678
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 679
    if-ltz v0, :cond_1e

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ne v0, v1, :cond_11

    goto :goto_1e

    .line 682
    :cond_11
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 680
    :cond_1e
    :goto_1e
    const-string p0, ""

    return-object p0
.end method

.method private static extractPreview(Ljava/io/File;Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;Ljava/io/File;)Ljava/lang/String;
    .registers 13

    .line 540
    const-string v0, ""

    if-eqz p1, :cond_15a

    iget-object v1, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->iconPath:Ljava/lang/String;

    if-eqz v1, :cond_15a

    iget-object v1, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->iconPath:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_12

    goto/16 :goto_15a

    .line 543
    :cond_12
    iget-object v1, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->iconPath:Ljava/lang/String;

    const/16 v2, 0x5c

    const/16 v3, 0x2f

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    .line 544
    :goto_1c
    const-string v2, "./"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2a

    .line 545
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1c

    .line 547
    :cond_2a
    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "LocalStore"

    if-nez v2, :cond_154

    const-string v2, ".."

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_154

    invoke-static {v1}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->isSafeZipPath(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_44

    goto/16 :goto_154

    .line 551
    :cond_44
    nop

    .line 552
    nop

    .line 554
    const/4 v2, 0x0

    :try_start_47
    new-instance v4, Ljava/util/zip/ZipFile;

    invoke-direct {v4, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_4c
    .catch Ljava/lang/Exception; {:try_start_47 .. :try_end_4c} :catch_12e
    .catchall {:try_start_47 .. :try_end_4c} :catchall_12b

    .line 555
    :try_start_4c
    invoke-virtual {v4, v1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p0

    .line 556
    if-eqz p0, :cond_11e

    invoke-virtual {p0}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_5a

    goto/16 :goto_11e

    .line 559
    :cond_5a
    invoke-virtual {p0}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v5
    :try_end_5e
    .catch Ljava/lang/Exception; {:try_start_4c .. :try_end_5e} :catch_129
    .catchall {:try_start_4c .. :try_end_5e} :catchall_127

    .line 560
    const-wide/32 v7, 0x200000

    cmp-long v9, v5, v7

    if-lez v9, :cond_6e

    .line 561
    nop

    .line 591
    nop

    .line 597
    nop

    .line 599
    :try_start_68
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V
    :try_end_6b
    .catch Ljava/io/IOException; {:try_start_68 .. :try_end_6b} :catch_6c

    .line 601
    goto :goto_6d

    .line 600
    :catch_6c
    move-exception p0

    .line 561
    :goto_6d
    return-object v0

    .line 563
    :cond_6e
    :try_start_6e
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p1, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {v1}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->previewExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 564
    invoke-static {p1}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->isSafeChildName(Ljava/lang/String;)Z

    move-result v1
    :try_end_89
    .catch Ljava/lang/Exception; {:try_start_6e .. :try_end_89} :catch_129
    .catchall {:try_start_6e .. :try_end_89} :catchall_127

    if-nez v1, :cond_94

    .line 565
    nop

    .line 591
    nop

    .line 597
    nop

    .line 599
    :try_start_8e
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V
    :try_end_91
    .catch Ljava/io/IOException; {:try_start_8e .. :try_end_91} :catch_92

    .line 601
    goto :goto_93

    .line 600
    :catch_92
    move-exception p0

    .line 565
    :goto_93
    return-object v0

    .line 567
    :cond_94
    :try_start_94
    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    .line 568
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 569
    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, ".importing"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, p2, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 570
    invoke-virtual {v4, p0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v2

    .line 571
    invoke-static {v2, v5, v7, v8}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->copyStreamLimited(Ljava/io/InputStream;Ljava/io/File;J)Z

    move-result p0

    if-nez p0, :cond_d0

    .line 572
    invoke-static {v5}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->deleteQuietly(Ljava/io/File;)V
    :try_end_c1
    .catch Ljava/lang/Exception; {:try_start_94 .. :try_end_c1} :catch_129
    .catchall {:try_start_94 .. :try_end_c1} :catchall_127

    .line 573
    nop

    .line 591
    if-eqz v2, :cond_c9

    .line 593
    :try_start_c4
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_c7
    .catch Ljava/io/IOException; {:try_start_c4 .. :try_end_c7} :catch_c8

    .line 595
    goto :goto_c9

    .line 594
    :catch_c8
    move-exception p0

    .line 597
    :cond_c9
    :goto_c9
    nop

    .line 599
    :try_start_ca
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V
    :try_end_cd
    .catch Ljava/io/IOException; {:try_start_ca .. :try_end_cd} :catch_ce

    .line 601
    goto :goto_cf

    .line 600
    :catch_ce
    move-exception p0

    .line 573
    :goto_cf
    return-object v0

    .line 575
    :cond_d0
    :try_start_d0
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_ee

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result p0

    if-nez p0, :cond_ee

    .line 576
    invoke-static {v5}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->deleteQuietly(Ljava/io/File;)V
    :try_end_df
    .catch Ljava/lang/Exception; {:try_start_d0 .. :try_end_df} :catch_129
    .catchall {:try_start_d0 .. :try_end_df} :catchall_127

    .line 577
    nop

    .line 591
    if-eqz v2, :cond_e7

    .line 593
    :try_start_e2
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_e5
    .catch Ljava/io/IOException; {:try_start_e2 .. :try_end_e5} :catch_e6

    .line 595
    goto :goto_e7

    .line 594
    :catch_e6
    move-exception p0

    .line 597
    :cond_e7
    :goto_e7
    nop

    .line 599
    :try_start_e8
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V
    :try_end_eb
    .catch Ljava/io/IOException; {:try_start_e8 .. :try_end_eb} :catch_ec

    .line 601
    goto :goto_ed

    .line 600
    :catch_ec
    move-exception p0

    .line 577
    :goto_ed
    return-object v0

    .line 579
    :cond_ee
    :try_start_ee
    invoke-virtual {v5, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-nez p0, :cond_10f

    .line 580
    invoke-static {v5, v1}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->copyFile(Ljava/io/File;Ljava/io/File;)Z

    move-result p0

    if-nez p0, :cond_10c

    .line 581
    invoke-static {v5}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->deleteQuietly(Ljava/io/File;)V
    :try_end_fd
    .catch Ljava/lang/Exception; {:try_start_ee .. :try_end_fd} :catch_129
    .catchall {:try_start_ee .. :try_end_fd} :catchall_127

    .line 582
    nop

    .line 591
    if-eqz v2, :cond_105

    .line 593
    :try_start_100
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_103
    .catch Ljava/io/IOException; {:try_start_100 .. :try_end_103} :catch_104

    .line 595
    goto :goto_105

    .line 594
    :catch_104
    move-exception p0

    .line 597
    :cond_105
    :goto_105
    nop

    .line 599
    :try_start_106
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V
    :try_end_109
    .catch Ljava/io/IOException; {:try_start_106 .. :try_end_109} :catch_10a

    .line 601
    goto :goto_10b

    .line 600
    :catch_10a
    move-exception p0

    .line 582
    :goto_10b
    return-object v0

    .line 584
    :cond_10c
    :try_start_10c
    invoke-static {v5}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->deleteQuietly(Ljava/io/File;)V
    :try_end_10f
    .catch Ljava/lang/Exception; {:try_start_10c .. :try_end_10f} :catch_129
    .catchall {:try_start_10c .. :try_end_10f} :catchall_127

    .line 586
    :cond_10f
    nop

    .line 591
    if-eqz v2, :cond_117

    .line 593
    :try_start_112
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_115
    .catch Ljava/io/IOException; {:try_start_112 .. :try_end_115} :catch_116

    .line 595
    goto :goto_117

    .line 594
    :catch_116
    move-exception p0

    .line 597
    :cond_117
    :goto_117
    nop

    .line 599
    :try_start_118
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V
    :try_end_11b
    .catch Ljava/io/IOException; {:try_start_118 .. :try_end_11b} :catch_11c

    .line 601
    goto :goto_11d

    .line 600
    :catch_11c
    move-exception p0

    .line 586
    :goto_11d
    return-object p1

    .line 557
    :cond_11e
    :goto_11e
    nop

    .line 591
    nop

    .line 597
    nop

    .line 599
    :try_start_121
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V
    :try_end_124
    .catch Ljava/io/IOException; {:try_start_121 .. :try_end_124} :catch_125

    .line 601
    goto :goto_126

    .line 600
    :catch_125
    move-exception p0

    .line 557
    :goto_126
    return-object v0

    .line 591
    :catchall_127
    move-exception p0

    goto :goto_145

    .line 587
    :catch_129
    move-exception p0

    goto :goto_130

    .line 591
    :catchall_12b
    move-exception p0

    move-object v4, v2

    goto :goto_145

    .line 587
    :catch_12e
    move-exception p0

    move-object v4, v2

    .line 588
    :goto_130
    :try_start_130
    const-string p1, "preview extract skipped"

    invoke-static {v3, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_135
    .catchall {:try_start_130 .. :try_end_135} :catchall_127

    .line 589
    nop

    .line 591
    if-eqz v2, :cond_13d

    .line 593
    :try_start_138
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_13b
    .catch Ljava/io/IOException; {:try_start_138 .. :try_end_13b} :catch_13c

    .line 595
    goto :goto_13d

    .line 594
    :catch_13c
    move-exception p0

    .line 597
    :cond_13d
    :goto_13d
    if-eqz v4, :cond_144

    .line 599
    :try_start_13f
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V
    :try_end_142
    .catch Ljava/io/IOException; {:try_start_13f .. :try_end_142} :catch_143

    .line 601
    goto :goto_144

    .line 600
    :catch_143
    move-exception p0

    .line 589
    :cond_144
    :goto_144
    return-object v0

    .line 591
    :goto_145
    if-eqz v2, :cond_14c

    .line 593
    :try_start_147
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_14a
    .catch Ljava/io/IOException; {:try_start_147 .. :try_end_14a} :catch_14b

    .line 595
    goto :goto_14c

    .line 594
    :catch_14b
    move-exception p1

    .line 597
    :cond_14c
    :goto_14c
    if-eqz v4, :cond_153

    .line 599
    :try_start_14e
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V
    :try_end_151
    .catch Ljava/io/IOException; {:try_start_14e .. :try_end_151} :catch_152

    .line 601
    goto :goto_153

    .line 600
    :catch_152
    move-exception p1

    .line 603
    :cond_153
    :goto_153
    throw p0

    .line 548
    :cond_154
    :goto_154
    const-string p0, "skipping unsafe icon path"

    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 549
    return-object v0

    .line 541
    :cond_15a
    :goto_15a
    return-object v0
.end method

.method public static find(Landroid/content/Context;Ljava/lang/String;)Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;
    .registers 2

    .line 291
    if-nez p1, :cond_4

    .line 292
    const/4 p0, 0x0

    return-object p0

    .line 294
    :cond_4
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->list(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    .line 295
    invoke-static {p0, p1}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->findIn(Ljava/util/List;Ljava/lang/String;)Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    move-result-object p0

    return-object p0
.end method

.method private static findIn(Ljava/util/List;Ljava/lang/String;)Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;"
        }
    .end annotation

    .line 437
    const/4 v0, 0x0

    if-eqz p0, :cond_20

    if-nez p1, :cond_6

    goto :goto_20

    .line 440
    :cond_6
    const/4 v1, 0x0

    :goto_7
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1f

    .line 441
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    .line 442
    iget-object v3, v2, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1c

    .line 443
    return-object v2

    .line 440
    :cond_1c
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 446
    :cond_1f
    return-object v0

    .line 438
    :cond_20
    :goto_20
    return-object v0
.end method

.method static idFromFileName(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 372
    nop

    .line 373
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 374
    const/4 v2, 0x0

    if-lez v1, :cond_e

    .line 375
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 377
    :cond_e
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->isSafeId(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 378
    return-object p0

    .line 380
    :cond_15
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "file-"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 381
    const/4 v3, 0x0

    :goto_1d
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_60

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    const/16 v5, 0x78

    if-ge v4, v5, :cond_60

    .line 382
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 383
    const/16 v5, 0x61

    const/16 v6, 0x5f

    if-lt v4, v5, :cond_39

    const/16 v5, 0x7a

    if-le v4, v5, :cond_54

    :cond_39
    const/16 v5, 0x41

    if-lt v4, v5, :cond_41

    const/16 v5, 0x5a

    if-le v4, v5, :cond_54

    :cond_41
    const/16 v5, 0x30

    if-lt v4, v5, :cond_49

    const/16 v5, 0x39

    if-le v4, v5, :cond_54

    :cond_49
    if-eq v4, v0, :cond_54

    if-eq v4, v6, :cond_54

    const/16 v5, 0x2d

    if-ne v4, v5, :cond_52

    goto :goto_54

    :cond_52
    const/4 v5, 0x0

    goto :goto_55

    :cond_54
    :goto_54
    const/4 v5, 0x1

    .line 387
    :goto_55
    if-eqz v5, :cond_58

    goto :goto_5a

    :cond_58
    const/16 v4, 0x5f

    :goto_5a
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 381
    add-int/lit8 v3, v3, 0x1

    goto :goto_1d

    .line 389
    :cond_60
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 390
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->isSafeId(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6d

    .line 391
    const-string p0, "file-unknown"

    return-object p0

    .line 393
    :cond_6d
    return-object p0
.end method

.method public static importPackage(Landroid/content/Context;Ljava/io/File;)Lcom/samsung/android/gearoplugin/localstore/ValidateResult;
    .registers 11

    .line 48
    sget-object v0, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 49
    if-nez p0, :cond_d

    .line 50
    :try_start_5
    const-string p0, "missing context"

    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->fail(Ljava/lang/String;)Lcom/samsung/android/gearoplugin/localstore/ValidateResult;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 52
    :cond_d
    invoke-static {p1}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->validate(Ljava/io/File;)Lcom/samsung/android/gearoplugin/localstore/ValidateResult;

    move-result-object v1

    .line 53
    iget-boolean v2, v1, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->ok:Z

    if-eqz v2, :cond_fa

    iget-object v2, v1, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;
    :try_end_17
    .catchall {:try_start_5 .. :try_end_17} :catchall_fc

    if-nez v2, :cond_1b

    goto/16 :goto_fa

    .line 57
    :cond_1b
    :try_start_1b
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStorePaths;->ensureDirs(Landroid/content/Context;)V

    .line 58
    iget-object v2, v1, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    .line 59
    iget-object v3, v2, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->fileName:Ljava/lang/String;

    invoke-static {v3}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->isSafeChildName(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_30

    .line 60
    const-string p0, "package id rejected"

    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->fail(Ljava/lang/String;)Lcom/samsung/android/gearoplugin/localstore/ValidateResult;

    move-result-object p0
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_2e} :catch_ea
    .catchall {:try_start_1b .. :try_end_2e} :catchall_fc

    :try_start_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_fc

    return-object p0

    .line 62
    :cond_30
    :try_start_30
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStorePaths;->packagesDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v3

    .line 63
    new-instance v4, Ljava/io/File;

    iget-object v5, v2, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->fileName:Ljava/lang/String;

    invoke-direct {v4, v3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 64
    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v2, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->fileName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ".importing"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v3, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 65
    invoke-static {p1, v5}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->copyFile(Ljava/io/File;Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_66

    .line 66
    invoke-static {v5}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->deleteQuietly(Ljava/io/File;)V

    .line 67
    const-string p0, "copy failed"

    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->fail(Ljava/lang/String;)Lcom/samsung/android/gearoplugin/localstore/ValidateResult;

    move-result-object p0
    :try_end_64
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_64} :catch_ea
    .catchall {:try_start_30 .. :try_end_64} :catchall_fc

    :try_start_64
    monitor-exit v0
    :try_end_65
    .catchall {:try_start_64 .. :try_end_65} :catchall_fc

    return-object p0

    .line 69
    :cond_66
    :try_start_66
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_7d

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    move-result p1

    if-nez p1, :cond_7d

    .line 70
    invoke-static {v5}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->deleteQuietly(Ljava/io/File;)V

    .line 71
    const-string p0, "could not replace package"

    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->fail(Ljava/lang/String;)Lcom/samsung/android/gearoplugin/localstore/ValidateResult;

    move-result-object p0
    :try_end_7b
    .catch Ljava/lang/Exception; {:try_start_66 .. :try_end_7b} :catch_ea
    .catchall {:try_start_66 .. :try_end_7b} :catchall_fc

    :try_start_7b
    monitor-exit v0
    :try_end_7c
    .catchall {:try_start_7b .. :try_end_7c} :catchall_fc

    return-object p0

    .line 73
    :cond_7d
    :try_start_7d
    invoke-virtual {v5, v4}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_98

    .line 74
    invoke-static {v5, v4}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->copyFile(Ljava/io/File;Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_94

    .line 75
    invoke-static {v5}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->deleteQuietly(Ljava/io/File;)V

    .line 76
    const-string p0, "could not replace package"

    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->fail(Ljava/lang/String;)Lcom/samsung/android/gearoplugin/localstore/ValidateResult;

    move-result-object p0
    :try_end_92
    .catch Ljava/lang/Exception; {:try_start_7d .. :try_end_92} :catch_ea
    .catchall {:try_start_7d .. :try_end_92} :catchall_fc

    :try_start_92
    monitor-exit v0
    :try_end_93
    .catchall {:try_start_92 .. :try_end_93} :catchall_fc

    return-object p0

    .line 78
    :cond_94
    :try_start_94
    invoke-static {v5}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->deleteQuietly(Ljava/io/File;)V

    goto :goto_9b

    .line 80
    :cond_98
    invoke-static {v5}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->deleteQuietly(Ljava/io/File;)V

    .line 83
    :goto_9b
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v5

    iput-wide v5, v2, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->sizeBytes:J

    .line 84
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->fileName:Ljava/lang/String;

    .line 85
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStorePaths;->previewsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    invoke-static {v4, v2, p1}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->extractPreview(Ljava/io/File;Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    .line 86
    if-nez p1, :cond_b3

    const-string p1, ""

    :cond_b3
    iput-object p1, v2, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->previewFile:Ljava/lang/String;

    .line 88
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->readIndexOrEmpty(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    .line 89
    iget-object v3, v2, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    invoke-static {p1, v3}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->findIn(Ljava/util/List;Ljava/lang/String;)Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    move-result-object v3

    .line 90
    if-eqz v3, :cond_ce

    iget-wide v4, v3, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->addedAt:J

    const-wide/16 v6, 0x0

    cmp-long v8, v4, v6

    if-lez v8, :cond_ce

    .line 91
    iget-wide v3, v3, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->addedAt:J

    iput-wide v3, v2, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->addedAt:J

    goto :goto_d4

    .line 93
    :cond_ce
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, v2, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->addedAt:J

    .line 98
    :goto_d4
    const-string v3, "none"

    iput-object v3, v2, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->lastInstallStatus:Ljava/lang/String;

    .line 99
    const-string v3, ""

    iput-object v3, v2, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->lastInstallError:Ljava/lang/String;

    .line 100
    const-string v3, ""

    iput-object v3, v2, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->iconPath:Ljava/lang/String;

    .line 101
    invoke-static {p1, v2}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->upsert(Ljava/util/List;Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;)V

    .line 102
    invoke-static {p0, p1}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->writeIndex(Landroid/content/Context;Ljava/util/List;)V

    .line 103
    iput-object v2, v1, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;
    :try_end_e8
    .catch Ljava/lang/Exception; {:try_start_94 .. :try_end_e8} :catch_ea
    .catchall {:try_start_94 .. :try_end_e8} :catchall_fc

    .line 104
    :try_start_e8
    monitor-exit v0

    return-object v1

    .line 105
    :catch_ea
    move-exception p0

    .line 106
    const-string p1, "LocalStore"

    const-string v1, "import failed"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 107
    const-string p0, "import failed"

    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->fail(Ljava/lang/String;)Lcom/samsung/android/gearoplugin/localstore/ValidateResult;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 54
    :cond_fa
    :goto_fa
    monitor-exit v0

    return-object v1

    .line 109
    :catchall_fc
    move-exception p0

    monitor-exit v0
    :try_end_fe
    .catchall {:try_start_e8 .. :try_end_fe} :catchall_fc

    throw p0
.end method

.method private static invalidRecord(Ljava/io/File;Ljava/lang/String;Ljava/util/HashMap;)Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;",
            ">;)",
            "Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;"
        }
    .end annotation

    .line 353
    new-instance v0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    invoke-direct {v0}, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;-><init>()V

    .line 354
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->idFromFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    .line 355
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->name:Ljava/lang/String;

    .line 356
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->fileName:Ljava/lang/String;

    .line 357
    const-string v1, "unknown"

    iput-object v1, v0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->type:Ljava/lang/String;

    .line 358
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->extensionOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->sourceFormat:Ljava/lang/String;

    .line 359
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->sizeBytes:J

    .line 360
    const-string v1, "none"

    iput-object v1, v0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->lastInstallStatus:Ljava/lang/String;

    .line 361
    if-nez p1, :cond_37

    const-string p1, "unreadable package"

    :cond_37
    iput-object p1, v0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->lastInstallError:Ljava/lang/String;

    .line 362
    iget-object p1, v0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    .line 363
    if-eqz p1, :cond_50

    iget-wide v1, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->addedAt:J

    const-wide/16 v3, 0x0

    cmp-long p2, v1, v3

    if-lez p2, :cond_50

    .line 364
    iget-wide p0, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->addedAt:J

    iput-wide p0, v0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->addedAt:J

    goto :goto_56

    .line 366
    :cond_50
    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide p0

    iput-wide p0, v0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->addedAt:J

    .line 368
    :goto_56
    return-object v0
.end method

.method static isAllowedStatus(Ljava/lang/String;)Z
    .registers 2

    .line 420
    const-string v0, "none"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_23

    .line 421
    const-string v0, "pending"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_23

    .line 422
    const-string v0, "success"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_23

    .line 423
    const-string v0, "failed"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    goto :goto_23

    :cond_21
    const/4 p0, 0x0

    goto :goto_24

    :cond_23
    :goto_23
    const/4 p0, 0x1

    .line 420
    :goto_24
    return p0
.end method

.method private static isCanonicalName(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 409
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".wgt"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_35

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ".tpk"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_33

    goto :goto_35

    :cond_33
    const/4 p0, 0x0

    goto :goto_36

    :cond_35
    :goto_35
    const/4 p0, 0x1

    :goto_36
    return p0
.end method

.method static isSafeChildName(Ljava/lang/String;)Z
    .registers 4

    .line 665
    const/4 v0, 0x0

    if-eqz p0, :cond_37

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_37

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xb4

    if-le v1, v2, :cond_12

    goto :goto_37

    .line 668
    :cond_12
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2e

    if-ne v1, v2, :cond_1b

    .line 669
    return v0

    .line 671
    :cond_1b
    const/16 v1, 0x2f

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_36

    const/16 v1, 0x5c

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_36

    const-string v1, ".."

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_34

    goto :goto_36

    .line 674
    :cond_34
    const/4 p0, 0x1

    return p0

    .line 672
    :cond_36
    :goto_36
    return v0

    .line 666
    :cond_37
    :goto_37
    return v0
.end method

.method private static isSafeZipPath(Ljava/lang/String;)Z
    .registers 5

    .line 607
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3d

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0xb4

    if-le v0, v2, :cond_10

    goto :goto_3d

    .line 610
    :cond_10
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 611
    const/4 v0, 0x0

    :goto_17
    array-length v2, p0

    if-ge v0, v2, :cond_3b

    .line 612
    aget-object v2, p0, v0

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_3a

    const-string v2, "."

    aget-object v3, p0, v0

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3a

    const-string v2, ".."

    aget-object v3, p0, v0

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_37

    goto :goto_3a

    .line 611
    :cond_37
    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    .line 613
    :cond_3a
    :goto_3a
    return v1

    .line 616
    :cond_3b
    const/4 p0, 0x1

    return p0

    .line 608
    :cond_3d
    :goto_3d
    return v1
.end method

.method public static list(Landroid/content/Context;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;",
            ">;"
        }
    .end annotation

    .line 267
    sget-object v0, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 268
    if-nez p0, :cond_c

    .line 269
    :try_start_5
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    monitor-exit v0

    return-object p0

    .line 271
    :cond_c
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStorePaths;->indexFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    .line 272
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_19

    .line 273
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->rebuild(Landroid/content/Context;)I
    :try_end_19
    .catchall {:try_start_5 .. :try_end_19} :catchall_3f

    .line 276
    :cond_19
    :try_start_19
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->readIndex(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_1d} :catch_1f
    .catchall {:try_start_19 .. :try_end_1d} :catchall_3f

    :try_start_1d
    monitor-exit v0

    return-object p0

    .line 277
    :catch_1f
    move-exception v1

    .line 278
    const-string v2, "LocalStore"

    const-string v3, "index unreadable, rebuilding"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 279
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->rebuild(Landroid/content/Context;)I
    :try_end_2a
    .catchall {:try_start_1d .. :try_end_2a} :catchall_3f

    .line 281
    :try_start_2a
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->readIndex(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_2e} :catch_30
    .catchall {:try_start_2a .. :try_end_2e} :catchall_3f

    :try_start_2e
    monitor-exit v0

    return-object p0

    .line 282
    :catch_30
    move-exception p0

    .line 283
    const-string v1, "LocalStore"

    const-string v2, "index still unreadable"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 284
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    monitor-exit v0

    return-object p0

    .line 287
    :catchall_3f
    move-exception p0

    monitor-exit v0
    :try_end_41
    .catchall {:try_start_2e .. :try_end_41} :catchall_3f

    throw p0
.end method

.method private static normalizeStatus(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 413
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->isAllowedStatus(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 414
    return-object p0

    .line 416
    :cond_7
    const-string p0, "none"

    return-object p0
.end method

.method public static packageFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .registers 4

    .line 300
    invoke-static {p0, p1}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->find(Landroid/content/Context;Ljava/lang/String;)Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    move-result-object p1

    .line 301
    const/4 v0, 0x0

    if-eqz p1, :cond_23

    iget-object v1, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->fileName:Ljava/lang/String;

    invoke-static {v1}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->isSafeChildName(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_10

    goto :goto_23

    .line 304
    :cond_10
    new-instance v1, Ljava/io/File;

    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStorePaths;->packagesDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    iget-object p1, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->fileName:Ljava/lang/String;

    invoke-direct {v1, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 305
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_22

    move-object v0, v1

    :cond_22
    return-object v0

    .line 302
    :cond_23
    :goto_23
    return-object v0
.end method

.method private static prefer(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Z
    .registers 6

    .line 397
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p2}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->isCanonicalName(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 398
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p2}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->isCanonicalName(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    .line 399
    const/4 v1, 0x1

    if-eqz v0, :cond_16

    if-nez p2, :cond_16

    .line 400
    return v1

    .line 402
    :cond_16
    const/4 v2, 0x0

    if-eqz p2, :cond_1c

    if-nez v0, :cond_1c

    .line 403
    return v2

    .line 405
    :cond_1c
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    if-gez p0, :cond_2b

    goto :goto_2c

    :cond_2b
    const/4 v1, 0x0

    :goto_2c
    return v1
.end method

.method private static previewExists(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3

    .line 346
    invoke-static {p1}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->isSafeChildName(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 347
    const/4 p0, 0x0

    return p0

    .line 349
    :cond_8
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStorePaths;->previewsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    return p0
.end method

.method private static previewExtension(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 620
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->extensionOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 621
    const-string v0, "jpg"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2c

    const-string v0, "jpeg"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_2c

    .line 624
    :cond_15
    const-string v0, "webp"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 625
    const-string p0, ".webp"

    return-object p0

    .line 627
    :cond_20
    const-string v0, "png"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const-string v0, ".png"

    if-eqz p0, :cond_2b

    .line 628
    return-object v0

    .line 630
    :cond_2b
    return-object v0

    .line 622
    :cond_2c
    :goto_2c
    const-string p0, ".jpg"

    return-object p0
.end method

.method public static previewFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .registers 4

    .line 310
    invoke-static {p0, p1}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->find(Landroid/content/Context;Ljava/lang/String;)Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    move-result-object p1

    .line 311
    const/4 v0, 0x0

    if-eqz p1, :cond_23

    iget-object v1, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->previewFile:Ljava/lang/String;

    invoke-static {v1}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->isSafeChildName(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_10

    goto :goto_23

    .line 314
    :cond_10
    new-instance v1, Ljava/io/File;

    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStorePaths;->previewsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    iget-object p1, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->previewFile:Ljava/lang/String;

    invoke-direct {v1, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 315
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_22

    move-object v0, v1

    :cond_22
    return-object v0

    .line 312
    :cond_23
    :goto_23
    return-object v0
.end method

.method private static readIndex(Landroid/content/Context;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 462
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStorePaths;->indexFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 463
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_10

    .line 464
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 466
    :cond_10
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v2, 0x200000

    cmp-long v4, v0, v2

    if-gtz v4, :cond_54

    .line 469
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    .line 470
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 471
    const-string p0, "packages"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 472
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 473
    if-nez p0, :cond_32

    .line 474
    return-object v0

    .line 476
    :cond_32
    const/4 v1, 0x0

    :goto_33
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_53

    .line 477
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 478
    if-nez v2, :cond_40

    .line 479
    goto :goto_50

    .line 481
    :cond_40
    invoke-static {v2}, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->fromJson(Lorg/json/JSONObject;)Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    move-result-object v2

    .line 482
    iget-object v3, v2, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_4d

    .line 483
    goto :goto_50

    .line 485
    :cond_4d
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 476
    :goto_50
    add-int/lit8 v1, v1, 0x1

    goto :goto_33

    .line 487
    :cond_53
    return-object v0

    .line 467
    :cond_54
    new-instance p0, Ljava/io/IOException;

    const-string v0, "index too large"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static readIndexOrEmpty(Landroid/content/Context;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;",
            ">;"
        }
    .end annotation

    .line 451
    :try_start_0
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStorePaths;->indexFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_10

    .line 452
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 454
    :cond_10
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->readIndex(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_14} :catch_15

    return-object p0

    .line 455
    :catch_15
    move-exception p0

    .line 456
    const-string v0, "LocalStore"

    const-string v1, "ignoring unreadable index"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 457
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method private static readText(Ljava/io/File;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 750
    nop

    .line 752
    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_7
    .catchall {:try_start_2 .. :try_end_7} :catchall_39

    .line 753
    const/16 p0, 0x1000

    :try_start_9
    new-array p0, p0, [B

    .line 754
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 756
    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 757
    :goto_12
    invoke-virtual {v1, p0}, Ljava/io/FileInputStream;->read([B)I

    move-result v4

    if-ltz v4, :cond_29

    .line 758
    add-int/2addr v3, v4

    .line 759
    const/high16 v5, 0x200000

    if-gt v3, v5, :cond_21

    .line 762
    invoke-virtual {v0, p0, v2, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_12

    .line 760
    :cond_21
    new-instance p0, Ljava/io/IOException;

    const-string v0, "index too large"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 764
    :cond_29
    const-string p0, "UTF-8"

    invoke-virtual {v0, p0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_2f
    .catchall {:try_start_9 .. :try_end_2f} :catchall_36

    .line 766
    nop

    .line 768
    :try_start_30
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_30 .. :try_end_33} :catch_34

    .line 770
    goto :goto_35

    .line 769
    :catch_34
    move-exception v0

    .line 764
    :goto_35
    return-object p0

    .line 766
    :catchall_36
    move-exception p0

    move-object v0, v1

    goto :goto_3a

    :catchall_39
    move-exception p0

    :goto_3a
    if-eqz v0, :cond_41

    .line 768
    :try_start_3c
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_3f
    .catch Ljava/io/IOException; {:try_start_3c .. :try_end_3f} :catch_40

    .line 770
    goto :goto_41

    .line 769
    :catch_40
    move-exception v0

    .line 772
    :cond_41
    :goto_41
    throw p0
.end method

.method public static rebuild(Landroid/content/Context;)I
    .registers 19

    .line 146
    move-object/from16 v0, p0

    sget-object v1, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 147
    const/4 v2, 0x0

    if-nez v0, :cond_a

    .line 148
    :try_start_8
    monitor-exit v1
    :try_end_9
    .catchall {:try_start_8 .. :try_end_9} :catchall_216

    return v2

    .line 151
    :cond_a
    :try_start_a
    invoke-static {v0}, Lcom/samsung/android/gearoplugin/localstore/LocalStorePaths;->ensureDirs(Landroid/content/Context;)V

    .line 152
    invoke-static {v0}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->readIndexOrEmpty(Landroid/content/Context;)Ljava/util/List;

    move-result-object v3

    .line 153
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 154
    const/4 v5, 0x0

    :goto_17
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_33

    .line 155
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    .line 156
    iget-object v7, v6, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_30

    .line 157
    iget-object v7, v6, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    invoke-virtual {v4, v7, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 154
    :cond_30
    add-int/lit8 v5, v5, 0x1

    goto :goto_17

    .line 161
    :cond_33
    invoke-static {v0}, Lcom/samsung/android/gearoplugin/localstore/LocalStorePaths;->packagesDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    .line 162
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 163
    if-eqz v3, :cond_79

    .line 164
    const/4 v6, 0x0

    :goto_43
    array-length v7, v3

    if-ge v6, v7, :cond_79

    .line 165
    aget-object v7, v3, v6

    .line 166
    if-eqz v7, :cond_76

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v8

    if-nez v8, :cond_51

    .line 167
    goto :goto_76

    .line 169
    :cond_51
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->extensionOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 170
    const-string v9, "wgt"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_69

    const-string v9, "tpk"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_76

    .line 171
    :cond_69
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->isSafeChildName(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_76

    .line 172
    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 164
    :cond_76
    :goto_76
    add-int/lit8 v6, v6, 0x1

    goto :goto_43

    .line 177
    :cond_79
    new-instance v3, Lcom/samsung/android/gearoplugin/localstore/LocalStore$1;

    invoke-direct {v3}, Lcom/samsung/android/gearoplugin/localstore/LocalStore$1;-><init>()V

    invoke-static {v5, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 184
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    .line 185
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 186
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 188
    const/4 v8, 0x0

    :goto_91
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-ge v8, v9, :cond_f8

    .line 189
    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/io/File;

    .line 190
    invoke-static {v9}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->validate(Ljava/io/File;)Lcom/samsung/android/gearoplugin/localstore/ValidateResult;

    move-result-object v10

    .line 191
    iget-boolean v11, v10, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->ok:Z

    if-eqz v11, :cond_eb

    iget-object v11, v10, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    if-nez v11, :cond_aa

    goto :goto_eb

    .line 195
    :cond_aa
    iget-object v11, v10, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    iget-object v11, v11, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    .line 196
    invoke-virtual {v3, v11}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/io/File;

    .line 197
    if-eqz v12, :cond_e4

    invoke-static {v9, v12, v11}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->prefer(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_bd

    goto :goto_e4

    .line 201
    :cond_bd
    const-string v9, "LocalStore"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "duplicate package id "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " kept "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v12}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_f5

    .line 198
    :cond_e4
    :goto_e4
    invoke-virtual {v3, v11, v9}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 199
    invoke-virtual {v6, v11, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_f5

    .line 192
    :cond_eb
    :goto_eb
    iget-object v10, v10, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->error:Ljava/lang/String;

    invoke-static {v9, v10, v4}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->invalidRecord(Ljava/io/File;Ljava/lang/String;Ljava/util/HashMap;)Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 193
    nop

    .line 188
    :goto_f5
    add-int/lit8 v8, v8, 0x1

    goto :goto_91

    .line 205
    :cond_f8
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 206
    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_105
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1ab

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 207
    invoke-virtual {v3, v9}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/io/File;

    .line 208
    invoke-virtual {v6, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;

    .line 209
    iget-object v11, v11, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    .line 210
    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    iput-object v12, v11, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->fileName:Ljava/lang/String;

    .line 211
    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v12

    iput-wide v12, v11, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->sizeBytes:J

    .line 212
    invoke-virtual {v4, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    .line 213
    if-eqz v9, :cond_149

    iget-wide v12, v9, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->sizeBytes:J

    iget-wide v14, v11, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->sizeBytes:J

    cmp-long v16, v12, v14

    if-nez v16, :cond_149

    .line 215
    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    iget-object v13, v9, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->fileName:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_149

    const/4 v12, 0x1

    goto :goto_14a

    :cond_149
    const/4 v12, 0x0

    .line 216
    :goto_14a
    if-eqz v9, :cond_159

    iget-wide v13, v9, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->addedAt:J

    const-wide/16 v15, 0x0

    cmp-long v17, v13, v15

    if-lez v17, :cond_159

    .line 217
    iget-wide v13, v9, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->addedAt:J

    iput-wide v13, v11, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->addedAt:J

    goto :goto_15f

    .line 219
    :cond_159
    invoke-virtual {v10}, Ljava/io/File;->lastModified()J

    move-result-wide v13

    iput-wide v13, v11, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->addedAt:J

    .line 221
    :goto_15f
    if-eqz v12, :cond_180

    .line 222
    iget-object v12, v9, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->lastInstallStatus:Ljava/lang/String;

    invoke-static {v12}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->normalizeStatus(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    iput-object v12, v11, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->lastInstallStatus:Ljava/lang/String;

    .line 223
    iget-object v12, v9, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->lastInstallError:Ljava/lang/String;

    if-nez v12, :cond_170

    const-string v12, ""

    goto :goto_172

    :cond_170
    iget-object v12, v9, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->lastInstallError:Ljava/lang/String;

    :goto_172
    iput-object v12, v11, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->lastInstallError:Ljava/lang/String;

    .line 224
    iget-object v12, v9, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->previewFile:Ljava/lang/String;

    if-nez v12, :cond_17b

    const-string v9, ""

    goto :goto_17d

    :cond_17b
    iget-object v9, v9, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->previewFile:Ljava/lang/String;

    :goto_17d
    iput-object v9, v11, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->previewFile:Ljava/lang/String;

    goto :goto_18c

    .line 226
    :cond_180
    const-string v9, "none"

    iput-object v9, v11, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->lastInstallStatus:Ljava/lang/String;

    .line 227
    const-string v9, ""

    iput-object v9, v11, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->lastInstallError:Ljava/lang/String;

    .line 228
    const-string v9, ""

    iput-object v9, v11, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->previewFile:Ljava/lang/String;

    .line 230
    :goto_18c
    iget-object v9, v11, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->previewFile:Ljava/lang/String;

    invoke-static {v0, v9}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->previewExists(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_1a2

    .line 231
    invoke-static {v0}, Lcom/samsung/android/gearoplugin/localstore/LocalStorePaths;->previewsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v9

    invoke-static {v10, v11, v9}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->extractPreview(Ljava/io/File;Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;Ljava/io/File;)Ljava/lang/String;

    move-result-object v9

    .line 232
    if-nez v9, :cond_1a0

    const-string v9, ""

    :cond_1a0
    iput-object v9, v11, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->previewFile:Ljava/lang/String;

    .line 234
    :cond_1a2
    const-string v9, ""

    iput-object v9, v11, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->iconPath:Ljava/lang/String;

    .line 235
    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 236
    goto/16 :goto_105

    .line 238
    :cond_1ab
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 239
    const/4 v4, 0x0

    :goto_1b1
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v4, v6, :cond_1cd

    .line 240
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    iget-object v6, v6, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    iget-object v8, v8, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    invoke-virtual {v3, v6, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 239
    add-int/lit8 v4, v4, 0x1

    goto :goto_1b1

    .line 242
    :cond_1cd
    const/4 v4, 0x0

    :goto_1ce
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v4, v6, :cond_20a

    .line 243
    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    .line 244
    iget-object v8, v6, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    .line 245
    const/4 v9, 0x2

    .line 246
    :goto_1dd
    invoke-virtual {v3, v8}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1ff

    .line 247
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v6, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, "-"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 248
    add-int/lit8 v9, v9, 0x1

    goto :goto_1dd

    .line 250
    :cond_1ff
    iput-object v8, v6, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    .line 251
    invoke-virtual {v3, v8, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 252
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 242
    add-int/lit8 v4, v4, 0x1

    goto :goto_1ce

    .line 255
    :cond_20a
    invoke-static {v0, v5}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->writeIndex(Landroid/content/Context;Ljava/util/List;)V

    .line 256
    invoke-static {v0, v5}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->sweepPreviews(Landroid/content/Context;Ljava/util/List;)V

    .line 257
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v0
    :try_end_214
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_214} :catch_218
    .catchall {:try_start_a .. :try_end_214} :catchall_216

    :try_start_214
    monitor-exit v1

    return v0

    .line 262
    :catchall_216
    move-exception v0

    goto :goto_222

    .line 258
    :catch_218
    move-exception v0

    .line 259
    const-string v3, "LocalStore"

    const-string v4, "rebuild failed"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 260
    monitor-exit v1

    return v2

    .line 262
    :goto_222
    monitor-exit v1
    :try_end_223
    .catchall {:try_start_214 .. :try_end_223} :catchall_216

    throw v0
.end method

.method public static remove(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 7

    .line 114
    sget-object v0, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 115
    const/4 v1, 0x0

    if-eqz p0, :cond_40

    if-eqz p1, :cond_40

    :try_start_8
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2
    :try_end_c
    .catchall {:try_start_8 .. :try_end_c} :catchall_42

    if-nez v2, :cond_f

    goto :goto_40

    .line 119
    :cond_f
    :try_start_f
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->readIndexOrEmpty(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    .line 120
    invoke-static {v2, p1}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->findIn(Ljava/util/List;Ljava/lang/String;)Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    move-result-object p1
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_17} :catch_36
    .catchall {:try_start_f .. :try_end_17} :catchall_42

    .line 121
    if-nez p1, :cond_1b

    .line 122
    :try_start_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_42

    return v1

    .line 124
    :cond_1b
    :try_start_1b
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStorePaths;->packagesDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v3

    iget-object v4, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->fileName:Ljava/lang/String;

    invoke-static {v3, v4}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->deleteChild(Ljava/io/File;Ljava/lang/String;)V

    .line 125
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStorePaths;->previewsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v3

    iget-object v4, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->previewFile:Ljava/lang/String;

    invoke-static {v3, v4}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->deleteChild(Ljava/io/File;Ljava/lang/String;)V

    .line 126
    invoke-interface {v2, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 127
    invoke-static {p0, v2}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->writeIndex(Landroid/content/Context;Ljava/util/List;)V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_33} :catch_36
    .catchall {:try_start_1b .. :try_end_33} :catchall_42

    .line 128
    :try_start_33
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 129
    :catch_36
    move-exception p0

    .line 130
    const-string p1, "LocalStore"

    const-string v2, "remove failed"

    invoke-static {p1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 131
    monitor-exit v0

    return v1

    .line 116
    :cond_40
    :goto_40
    monitor-exit v0

    return v1

    .line 133
    :catchall_42
    move-exception p0

    monitor-exit v0
    :try_end_44
    .catchall {:try_start_33 .. :try_end_44} :catchall_42

    throw p0
.end method

.method public static setInstallStatus(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 324
    sget-object v0, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 325
    const/4 v1, 0x0

    if-eqz p0, :cond_33

    if-eqz p1, :cond_33

    :try_start_8
    invoke-static {p2}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->isAllowedStatus(Ljava/lang/String;)Z

    move-result v2
    :try_end_c
    .catchall {:try_start_8 .. :try_end_c} :catchall_35

    if-nez v2, :cond_f

    goto :goto_33

    .line 329
    :cond_f
    :try_start_f
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->readIndexOrEmpty(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    .line 330
    invoke-static {v2, p1}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->findIn(Ljava/util/List;Ljava/lang/String;)Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    move-result-object p1
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_17} :catch_29
    .catchall {:try_start_f .. :try_end_17} :catchall_35

    .line 331
    if-nez p1, :cond_1b

    .line 332
    :try_start_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_35

    return v1

    .line 334
    :cond_1b
    :try_start_1b
    iput-object p2, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->lastInstallStatus:Ljava/lang/String;

    .line 335
    if-nez p3, :cond_21

    const-string p3, ""

    :cond_21
    iput-object p3, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->lastInstallError:Ljava/lang/String;

    .line 336
    invoke-static {p0, v2}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->writeIndex(Landroid/content/Context;Ljava/util/List;)V
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_26} :catch_29
    .catchall {:try_start_1b .. :try_end_26} :catchall_35

    .line 337
    :try_start_26
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 338
    :catch_29
    move-exception p0

    .line 339
    const-string p1, "LocalStore"

    const-string p2, "setInstallStatus failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 340
    monitor-exit v0

    return v1

    .line 326
    :cond_33
    :goto_33
    monitor-exit v0

    return v1

    .line 342
    :catchall_35
    move-exception p0

    monitor-exit v0
    :try_end_37
    .catchall {:try_start_26 .. :try_end_37} :catchall_35

    throw p0
.end method

.method private static sweepPreviews(Landroid/content/Context;Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;",
            ">;)V"
        }
    .end annotation

    .line 634
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStorePaths;->previewsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 635
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 636
    if-nez p0, :cond_b

    .line 637
    return-void

    .line 639
    :cond_b
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 640
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_12
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2c

    .line 641
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    iget-object v3, v3, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->previewFile:Ljava/lang/String;

    .line 642
    invoke-static {v3}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->isSafeChildName(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_29

    .line 643
    invoke-virtual {v0, v3, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 640
    :cond_29
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    .line 646
    :cond_2c
    nop

    :goto_2d
    array-length p1, p0

    if-ge v1, p1, :cond_4b

    .line 647
    aget-object p1, p0, v1

    .line 648
    if-eqz p1, :cond_48

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_3b

    .line 649
    goto :goto_48

    .line 651
    :cond_3b
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_48

    .line 652
    invoke-static {p1}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->deleteQuietly(Ljava/io/File;)V

    .line 646
    :cond_48
    :goto_48
    add-int/lit8 v1, v1, 0x1

    goto :goto_2d

    .line 655
    :cond_4b
    return-void
.end method

.method private static upsert(Ljava/util/List;Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;",
            ">;",
            "Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;",
            ")V"
        }
    .end annotation

    .line 427
    const/4 v0, 0x0

    :goto_1
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1e

    .line 428
    iget-object v1, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    iget-object v2, v2, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 429
    invoke-interface {p0, v0, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 430
    return-void

    .line 427
    :cond_1b
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 433
    :cond_1e
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 434
    return-void
.end method

.method private static writeIndex(Landroid/content/Context;Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 491
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStorePaths;->ensureDirs(Landroid/content/Context;)V

    .line 492
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 493
    const-string v1, "schemaVersion"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 494
    const-string v1, "updatedAt"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 495
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 496
    const/4 v2, 0x0

    :goto_1d
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_33

    .line 497
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    invoke-virtual {v3}, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->toJson()Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 496
    add-int/lit8 v2, v2, 0x1

    goto :goto_1d

    .line 499
    :cond_33
    const-string p1, "packages"

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 500
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStorePaths;->indexFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 501
    new-instance p1, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    const-string v2, "index.json.writing"

    invoke-direct {p1, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 502
    nop

    .line 503
    nop

    .line 505
    const/4 v1, 0x0

    :try_start_4a
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_4f
    .catchall {:try_start_4a .. :try_end_4f} :catchall_a3

    .line 506
    :try_start_4f
    new-instance v3, Ljava/io/OutputStreamWriter;

    const-string v4, "UTF-8"

    invoke-direct {v3, v2, v4}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V
    :try_end_56
    .catchall {:try_start_4f .. :try_end_56} :catchall_a1

    .line 507
    const/4 v1, 0x2

    :try_start_57
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 508
    invoke-virtual {v3}, Ljava/io/OutputStreamWriter;->flush()V

    .line 509
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_68
    .catchall {:try_start_57 .. :try_end_68} :catchall_9e

    .line 511
    nop

    .line 513
    :try_start_69
    invoke-virtual {v3}, Ljava/io/OutputStreamWriter;->close()V
    :try_end_6c
    .catch Ljava/io/IOException; {:try_start_69 .. :try_end_6c} :catch_6d

    .line 515
    :goto_6c
    goto :goto_6f

    .line 514
    :catch_6d
    move-exception v0

    goto :goto_6c

    .line 523
    :goto_6f
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    const-string v1, "could not replace index"

    if-eqz v0, :cond_87

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_7e

    goto :goto_87

    .line 524
    :cond_7e
    invoke-static {p1}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->deleteQuietly(Ljava/io/File;)V

    .line 525
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 527
    :cond_87
    :goto_87
    invoke-virtual {p1, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_9d

    .line 528
    invoke-static {p1, p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->copyFile(Ljava/io/File;Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_97

    .line 531
    invoke-static {p1}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->deleteQuietly(Ljava/io/File;)V

    goto :goto_9d

    .line 529
    :cond_97
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 533
    :cond_9d
    :goto_9d
    return-void

    .line 511
    :catchall_9e
    move-exception p0

    move-object v1, v3

    goto :goto_a5

    :catchall_a1
    move-exception p0

    goto :goto_a5

    :catchall_a3
    move-exception p0

    move-object v2, v1

    :goto_a5
    if-nez v1, :cond_af

    .line 516
    if-eqz v2, :cond_b5

    .line 518
    :try_start_a9
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_ac
    .catch Ljava/io/IOException; {:try_start_a9 .. :try_end_ac} :catch_ad

    .line 520
    goto :goto_b5

    .line 519
    :catch_ad
    move-exception p1

    goto :goto_b5

    .line 513
    :cond_af
    :try_start_af
    invoke-virtual {v1}, Ljava/io/OutputStreamWriter;->close()V
    :try_end_b2
    .catch Ljava/io/IOException; {:try_start_af .. :try_end_b2} :catch_b3

    .line 515
    :goto_b2
    goto :goto_b5

    .line 514
    :catch_b3
    move-exception p1

    goto :goto_b2

    .line 522
    :cond_b5
    :goto_b5
    throw p0
.end method
