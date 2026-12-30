.class public final Lcom/legacywearable/bnr/LwArchivePacker;
.super Ljava/lang/Object;
.source "LwArchivePacker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;,
        Lcom/legacywearable/bnr/LwArchivePacker$Result;
    }
.end annotation


# static fields
.field private static final LAYOUT:[Ljava/lang/String;

.field public static final PACKAGE_INBOX:Ljava/lang/String; = "lw-package-inbox"

.field public static final PACKAGE_OUTBOX:Ljava/lang/String; = "lw-package-outbox"

.field private static final ROOT:Ljava/lang/String; = "lw-backup"

.field private static final SETTINGS_EXACT:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "LwArchivePacker"


# direct methods
.method static constructor <clinit>()V
    .registers 12

    .line 32
    const-string v8, "imelist.xml"

    const-string v9, "CategoryLists.xml"

    const-string v0, "clocklist.xml"

    const-string v1, "wapplist.xml"

    const-string v2, "clocklist_order.xml"

    const-string v3, "apps_order.xml"

    const-string v4, "apps_order_recent.xml"

    const-string v5, "widgetlist.xml"

    const-string v6, "widgetlist_order.xml"

    const-string v7, "fontlist.xml"

    filled-new-array/range {v0 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/legacywearable/bnr/LwArchivePacker;->LAYOUT:[Ljava/lang/String;

    .line 39
    const-string v10, "samsungKeyboard.xml"

    const-string v11, "ttsSettings.xml"

    const-string v1, "settings_result.xml"

    const-string v2, "sound_setting.xml"

    const-string v3, "display_setting.xml"

    const-string v4, "accessibility.xml"

    const-string v5, "accessibility_backup.xml"

    const-string v6, "advanced_features.xml"

    const-string v7, "quickSetting.xml"

    const-string v8, "watchfaceSetting.xml"

    const-string v9, "appSetting.xml"

    filled-new-array/range {v1 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/legacywearable/bnr/LwArchivePacker;->SETTINGS_EXACT:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyLayoutToWatch(Landroid/content/Context;)V
    .registers 12

    .line 349
    const-string v0, "LwArchivePacker"

    :try_start_2
    invoke-static {p0}, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->resolve(Landroid/content/Context;)Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;

    move-result-object p0

    .line 350
    if-eqz p0, :cond_a9

    iget-object v1, p0, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->mac:Ljava/lang/String;

    if-nez v1, :cond_e

    goto/16 :goto_a9

    .line 354
    :cond_e
    const-string v1, "com.samsung.android.gearoplugin.HostManagerInterface"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 355
    const-string v2, "getInstance"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 356
    const-string v4, "sendJSONDataFromApp"

    const/4 v6, 0x3

    new-array v7, v6, [Ljava/lang/Class;

    const-class v8, Ljava/lang/String;

    aput-object v8, v7, v3

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x1

    aput-object v9, v7, v10

    const/4 v9, 0x2

    aput-object v8, v7, v9

    invoke-virtual {v1, v4, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 360
    iget-object v4, p0, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->mac:Ljava/lang/String;

    const/16 v7, 0x519

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    new-array v8, v6, [Ljava/lang/Object;

    aput-object v4, v8, v3

    aput-object v7, v8, v10

    aput-object v5, v8, v9

    invoke-virtual {v1, v2, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 361
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "applyLayoutToWatch: sent 0x519 (clock order) for "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->mac:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 363
    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->modelDir:Ljava/io/File;

    const-string v7, "clocklist.xml"

    invoke-direct {v4, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 364
    invoke-static {v4}, Lcom/legacywearable/bnr/LwArchivePacker;->parseIdleClockPackage(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    .line 365
    if-eqz v4, :cond_a3

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_a3

    .line 366
    iget-object p0, p0, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->mac:Ljava/lang/String;

    const/16 v5, 0x516

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-array v6, v6, [Ljava/lang/Object;

    aput-object p0, v6, v3

    aput-object v5, v6, v10

    aput-object v4, v6, v9

    invoke-virtual {v1, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 367
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "applyLayoutToWatch: sent 0x516 idle="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a8

    .line 369
    :cond_a3
    const-string p0, "applyLayoutToWatch: no IsShown=true in clocklist.xml"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 373
    :goto_a8
    goto :goto_b5

    .line 351
    :cond_a9
    :goto_a9
    const-string p0, "applyLayoutToWatch: no device paths"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ae
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_ae} :catch_af

    .line 352
    return-void

    .line 371
    :catch_af
    move-exception p0

    .line 372
    const-string v1, "applyLayoutToWatch failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 374
    :goto_b5
    return-void
.end method

.method private static copyDirFiles(Ljava/io/File;Ljava/io/File;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 592
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 593
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 594
    if-nez p0, :cond_a

    .line 595
    return-void

    .line 597
    :cond_a
    const/4 v0, 0x0

    :goto_b
    array-length v1, p0

    if-ge v0, v1, :cond_37

    .line 598
    aget-object v1, p0, v0

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_34

    aget-object v1, p0, v0

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "hmBackup_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_34

    .line 599
    aget-object v1, p0, v0

    new-instance v2, Ljava/io/File;

    aget-object v3, p0, v0

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1, v2}, Lcom/legacywearable/bnr/LwArchivePacker;->copyFileRaw(Ljava/io/File;Ljava/io/File;)V

    .line 597
    :cond_34
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 602
    :cond_37
    return-void
.end method

.method private static copyFile(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;)J
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 443
    invoke-static {p0, p1}, Lcom/legacywearable/bnr/LwArchivePacker;->copyFileRaw(Ljava/io/File;Ljava/io/File;)V

    .line 444
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 445
    const-string v0, "path"

    invoke-virtual {p0, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 446
    const-string p2, "category"

    invoke-virtual {p0, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 447
    const-string p2, "bytes"

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-virtual {p0, p2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 448
    const-string p2, "source"

    invoke-virtual {p0, p2, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 449
    invoke-virtual {p5, p0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 450
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide p0

    return-wide p0
.end method

.method private static copyFile(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Lorg/json/JSONArray;)J
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 436
    nop

    .line 437
    const/16 v0, 0x2f

    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-lez v1, :cond_13

    const/4 v1, 0x0

    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_15

    :cond_13
    const-string v0, "other"

    :goto_15
    move-object v4, v0

    .line 436
    const-string v5, "live-de"

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v6, p3

    invoke-static/range {v1 .. v6}, Lcom/legacywearable/bnr/LwArchivePacker;->copyFile(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;)J

    move-result-wide p0

    return-wide p0
.end method

.method private static copyFileRaw(Ljava/io/File;Ljava/io/File;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 605
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 607
    :try_start_5
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_27

    .line 609
    const/16 p1, 0x2000

    :try_start_c
    new-array p1, p1, [B

    .line 611
    :goto_e
    invoke-virtual {v0, p1}, Ljava/io/FileInputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_19

    .line 612
    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2, v1}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_18
    .catchall {:try_start_c .. :try_end_18} :catchall_22

    goto :goto_e

    .line 615
    :cond_19
    :try_start_19
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_1c
    .catchall {:try_start_19 .. :try_end_1c} :catchall_27

    .line 616
    nop

    .line 618
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 619
    nop

    .line 620
    return-void

    .line 615
    :catchall_22
    move-exception p1

    :try_start_23
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    .line 616
    throw p1
    :try_end_27
    .catchall {:try_start_23 .. :try_end_27} :catchall_27

    .line 618
    :catchall_27
    move-exception p0

    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 619
    throw p0
.end method

.method private static copyNamed(Ljava/io/File;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Lorg/json/JSONArray;)J
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 428
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 429
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-nez p0, :cond_e

    .line 430
    const-wide/16 p0, 0x0

    return-wide p0

    .line 432
    :cond_e
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "/"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "live-de"

    move-object v3, p3

    move-object v5, p4

    invoke-static/range {v0 .. v5}, Lcom/legacywearable/bnr/LwArchivePacker;->copyFile(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;)J

    move-result-wide p0

    return-wide p0
.end method

.method private static deleteRecursive(Ljava/io/File;)V
    .registers 4

    .line 454
    if-eqz p0, :cond_25

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_25

    .line 457
    :cond_9
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 458
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 459
    if-eqz v0, :cond_21

    .line 460
    const/4 v1, 0x0

    :goto_16
    array-length v2, v0

    if-ge v1, v2, :cond_21

    .line 461
    aget-object v2, v0, v1

    invoke-static {v2}, Lcom/legacywearable/bnr/LwArchivePacker;->deleteRecursive(Ljava/io/File;)V

    .line 460
    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    .line 465
    :cond_21
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 466
    return-void

    .line 455
    :cond_25
    :goto_25
    return-void
.end method

.method private static ensureHostManagerBound(Ljava/lang/Class;Ljava/lang/Object;Landroid/content/Context;)Ljava/lang/String;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            "Landroid/content/Context;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 530
    const-string v0, "init"

    const-string v1, "Watch connection unavailable"

    const-string v2, "LwArchivePacker"

    :try_start_6
    const-string v3, "mIUHostManager"

    invoke-static {p0, v3}, Lcom/legacywearable/bnr/LwArchivePacker;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 531
    if-nez v3, :cond_14

    .line 532
    const-string p0, "mIUHostManager field missing"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 533
    return-object v1

    .line 535
    :cond_14
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 536
    invoke-virtual {v3, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    const/4 v6, 0x0

    if-eqz v5, :cond_20

    .line 537
    return-object v6

    .line 539
    :cond_20
    const-string v5, "mIUHostManager null \u2014 calling init()"

    invoke-static {v2, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_25} :catch_91

    .line 541
    const/4 v5, 0x0

    :try_start_26
    new-array v7, v4, [Ljava/lang/Class;

    const-class v8, Landroid/content/Context;

    aput-object v8, v7, v5

    invoke-virtual {p0, v0, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    invoke-virtual {p2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    new-array v9, v4, [Ljava/lang/Object;

    aput-object v8, v9, v5

    invoke-virtual {v7, p1, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3b
    .catch Ljava/lang/NoSuchMethodException; {:try_start_26 .. :try_end_3b} :catch_3c
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_3b} :catch_91

    .line 548
    goto :goto_58

    .line 542
    :catch_3c
    move-exception v7

    .line 544
    :try_start_3d
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    .line 545
    if-eqz p0, :cond_58

    .line 546
    new-array v7, v4, [Ljava/lang/Class;

    const-class v8, Landroid/content/Context;

    aput-object v8, v7, v5

    invoke-virtual {p0, v0, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    invoke-virtual {p2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    new-array v0, v4, [Ljava/lang/Object;

    aput-object p2, v0, v5

    invoke-virtual {p0, p1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 549
    :cond_58
    :goto_58
    nop

    :goto_59
    const/16 p0, 0x32

    if-ge v5, p0, :cond_8e

    .line 550
    invoke-virtual {v3, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_83

    .line 551
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "mIUHostManager bound after "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    add-int/2addr v5, v4

    mul-int/lit8 v5, v5, 0x64

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "ms"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_82
    .catch Ljava/lang/Exception; {:try_start_3d .. :try_end_82} :catch_91

    .line 552
    return-object v6

    .line 555
    :cond_83
    const-wide/16 v7, 0x64

    :try_start_85
    invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V
    :try_end_88
    .catch Ljava/lang/InterruptedException; {:try_start_85 .. :try_end_88} :catch_8c
    .catch Ljava/lang/Exception; {:try_start_85 .. :try_end_88} :catch_91

    .line 558
    nop

    .line 549
    add-int/lit8 v5, v5, 0x1

    goto :goto_59

    .line 556
    :catch_8c
    move-exception p0

    .line 557
    nop

    .line 560
    :cond_8e
    :try_start_8e
    const-string p0, "Connect the watch and try again"
    :try_end_90
    .catch Ljava/lang/Exception; {:try_start_8e .. :try_end_90} :catch_91

    return-object p0

    .line 561
    :catch_91
    move-exception p0

    .line 562
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "bind check failed: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p0}, Lcom/legacywearable/bnr/LwArchivePacker;->exceptionMessage(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 563
    return-object v1
.end method

.method private static exceptionMessage(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 3

    .line 580
    nop

    .line 581
    :goto_1
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_12

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    if-eq v0, p0, :cond_12

    .line 582
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    goto :goto_1

    .line 584
    :cond_12
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 585
    if-eqz v0, :cond_1e

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_26

    .line 586
    :cond_1e
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 588
    :cond_26
    return-object v0
.end method

.method private static findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .line 568
    nop

    .line 569
    :goto_1
    if-eqz p0, :cond_e

    .line 571
    :try_start_3
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0
    :try_end_7
    .catch Ljava/lang/NoSuchFieldException; {:try_start_3 .. :try_end_7} :catch_8

    return-object p0

    .line 572
    :catch_8
    move-exception v0

    .line 573
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    .line 574
    goto :goto_1

    .line 576
    :cond_e
    const/4 p0, 0x0

    return-object p0
.end method

.method public static installPackage(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;
    .registers 13

    .line 470
    const-string v0, "LwArchivePacker"

    if-eqz p1, :cond_7b

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_b

    goto :goto_7b

    .line 474
    :cond_b
    :try_start_b
    invoke-static {p0}, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->resolve(Landroid/content/Context;)Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;

    move-result-object p0

    .line 475
    if-eqz p0, :cond_14

    iget-object p0, p0, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->mac:Ljava/lang/String;

    goto :goto_16

    :cond_14
    const-string p0, ""

    .line 476
    :goto_16
    const-string v1, "com.samsung.android.gearoplugin.HostManagerInterface"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 477
    const-string v2, "getInstance"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 478
    const-string v4, "installTizenAppWithId"

    const/4 v6, 0x3

    new-array v7, v6, [Ljava/lang/Class;

    const-class v8, Ljava/lang/String;

    aput-object v8, v7, v3

    const/4 v9, 0x1

    aput-object v8, v7, v9

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x2

    aput-object v8, v7, v10

    invoke-virtual {v1, v4, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 479
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    new-array v6, v6, [Ljava/lang/Object;

    aput-object p0, v6, v3

    aput-object v4, v6, v9

    aput-object v7, v6, v10

    invoke-virtual {v1, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 480
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "installTizenAppWithId started for "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6f
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_6f} :catch_70

    .line 481
    return-object v5

    .line 482
    :catch_70
    move-exception p0

    .line 483
    const-string p1, "installPackage failed"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 484
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 471
    :cond_7b
    :goto_7b
    const-string p0, "Package file missing"

    return-object p0
.end method

.method public static pack(Landroid/content/Context;)Lcom/legacywearable/bnr/LwArchivePacker$Result;
    .registers 26

    .line 64
    const-string v0, "packageCount"

    const-string v1, "clocklist.xml"

    const-string v2, "settings"

    const-string v3, "layout"

    const-string v4, "LwArchivePacker"

    const/4 v5, 0x0

    const/4 v6, 0x0

    :try_start_c
    invoke-static/range {p0 .. p0}, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->resolve(Landroid/content/Context;)Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;

    move-result-object v7

    .line 65
    if-nez v7, :cond_1a

    .line 66
    new-instance v0, Lcom/legacywearable/bnr/LwArchivePacker$Result;

    const-string v1, "No watch data found on this phone yet."

    invoke-direct {v0, v5, v6, v5, v1}, Lcom/legacywearable/bnr/LwArchivePacker$Result;-><init>(Ljava/io/File;ZLjava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 69
    :cond_1a
    new-instance v8, Ljava/text/SimpleDateFormat;

    const-string v9, "yyyyMMdd-HHmmss"

    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v8, v9, v10}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v9, Ljava/util/Date;

    invoke-direct {v9}, Ljava/util/Date;-><init>()V

    invoke-virtual {v8, v9}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v8

    .line 70
    new-instance v9, Ljava/io/File;

    new-instance v10, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v11

    const-string v12, "lw-backup"

    invoke-direct {v10, v11, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v9, v10, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 71
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v9, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 72
    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v9, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 73
    new-instance v11, Ljava/io/File;

    const-string v12, "prefs"

    invoke-direct {v11, v9, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 74
    new-instance v12, Ljava/io/File;

    const-string v13, "packages"

    invoke-direct {v12, v9, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 75
    invoke-virtual {v8}, Ljava/io/File;->mkdirs()Z

    move-result v13

    if-eqz v13, :cond_47e

    invoke-virtual {v10}, Ljava/io/File;->mkdirs()Z

    move-result v13

    if-eqz v13, :cond_47e

    invoke-virtual {v11}, Ljava/io/File;->mkdirs()Z

    move-result v13

    if-eqz v13, :cond_47e

    invoke-virtual {v12}, Ljava/io/File;->mkdirs()Z

    move-result v13

    if-nez v13, :cond_6f

    move-object v1, v4

    goto/16 :goto_47f

    .line 79
    :cond_6f
    new-instance v13, Lorg/json/JSONArray;

    invoke-direct {v13}, Lorg/json/JSONArray;-><init>()V

    .line 80
    nop

    .line 81
    nop

    .line 83
    const-wide/16 v14, 0x0

    :goto_78
    sget-object v5, Lcom/legacywearable/bnr/LwArchivePacker;->LAYOUT:[Ljava/lang/String;

    array-length v5, v5

    if-ge v6, v5, :cond_8e

    .line 84
    iget-object v5, v7, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->modelDir:Ljava/io/File;

    sget-object v16, Lcom/legacywearable/bnr/LwArchivePacker;->LAYOUT:[Ljava/lang/String;

    move/from16 v17, v6

    aget-object v6, v16, v17

    invoke-static {v5, v6, v8, v3, v13}, Lcom/legacywearable/bnr/LwArchivePacker;->copyNamed(Ljava/io/File;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Lorg/json/JSONArray;)J

    move-result-wide v5

    add-long/2addr v14, v5

    .line 83
    add-int/lit8 v6, v17, 0x1

    const/4 v5, 0x0

    goto :goto_78

    .line 86
    :cond_8e
    const/4 v3, 0x0

    :goto_8f
    sget-object v5, Lcom/legacywearable/bnr/LwArchivePacker;->SETTINGS_EXACT:[Ljava/lang/String;

    array-length v5, v5

    if-ge v3, v5, :cond_a2

    .line 87
    iget-object v5, v7, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->modelDir:Ljava/io/File;

    sget-object v6, Lcom/legacywearable/bnr/LwArchivePacker;->SETTINGS_EXACT:[Ljava/lang/String;

    aget-object v6, v6, v3

    invoke-static {v5, v6, v10, v2, v13}, Lcom/legacywearable/bnr/LwArchivePacker;->copyNamed(Ljava/io/File;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Lorg/json/JSONArray;)J

    move-result-wide v5

    add-long/2addr v14, v5

    .line 86
    add-int/lit8 v3, v3, 0x1

    goto :goto_8f

    .line 89
    :cond_a2
    iget-object v2, v7, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->modelDir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    .line 90
    if-eqz v2, :cond_10b

    .line 91
    const/4 v3, 0x0

    :goto_ab
    array-length v5, v2

    if-ge v3, v5, :cond_109

    .line 92
    aget-object v5, v2, v3

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    .line 93
    aget-object v6, v2, v3

    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v6

    if-nez v6, :cond_bd

    .line 94
    goto :goto_d9

    .line 96
    :cond_bd
    const-string v6, "_settings.xml"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_cd

    const-string v6, "_result.xml"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_d9

    .line 97
    :cond_cd
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v10, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_de

    .line 98
    nop

    .line 91
    :cond_d9
    :goto_d9
    move-object/from16 v16, v2

    move/from16 v17, v3

    goto :goto_104

    .line 100
    :cond_de
    aget-object v6, v2, v3

    move-object/from16 v16, v2

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v10, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move/from16 v17, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-wide/from16 v18, v14

    const-string v14, "settings/"

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v2, v3, v13}, Lcom/legacywearable/bnr/LwArchivePacker;->copyFile(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Lorg/json/JSONArray;)J

    move-result-wide v2

    add-long v14, v18, v2

    .line 91
    :goto_104
    add-int/lit8 v3, v17, 0x1

    move-object/from16 v2, v16

    goto :goto_ab

    :cond_109
    move-wide/from16 v18, v14

    .line 105
    :cond_10b
    iget-object v2, v7, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->hmBackupModelDir:Ljava/io/File;
    :try_end_10d
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_10d} :catch_48b

    const-string v3, "settings_result.xml"

    if-eqz v2, :cond_134

    :try_start_111
    iget-object v2, v7, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->hmBackupModelDir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_134

    .line 106
    new-instance v2, Ljava/io/File;

    iget-object v5, v7, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->hmBackupModelDir:Ljava/io/File;

    invoke-direct {v2, v5, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 107
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_134

    .line 108
    new-instance v5, Ljava/io/File;

    const-string v6, "hmBackup_settings_result.xml"

    invoke-direct {v5, v10, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v6, "settings/hmBackup_settings_result.xml"

    invoke-static {v2, v5, v6, v13}, Lcom/legacywearable/bnr/LwArchivePacker;->copyFile(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Lorg/json/JSONArray;)J

    move-result-wide v5

    add-long/2addr v14, v5

    .line 113
    :cond_134
    iget-object v2, v7, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->deContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    .line 114
    new-instance v5, Ljava/io/File;

    const-string v6, "shared_prefs"

    invoke-direct {v5, v2, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 115
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6
    :try_end_149
    .catch Ljava/lang/Exception; {:try_start_111 .. :try_end_149} :catch_48b

    move-object/from16 v16, v5

    const-string v5, "prefs/"

    move/from16 v17, v6

    const-string v6, "bnr_"

    if-eqz v17, :cond_1c3

    .line 116
    move-wide/from16 v17, v14

    :try_start_155
    invoke-virtual/range {v16 .. v16}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v14
    :try_end_159
    .catch Ljava/lang/Exception; {:try_start_155 .. :try_end_159} :catch_1be

    .line 117
    if-eqz v14, :cond_1b9

    .line 118
    const/4 v15, 0x0

    :goto_15c
    move-object/from16 v20, v4

    :try_start_15e
    array-length v4, v14

    if-ge v15, v4, :cond_1b4

    .line 119
    aget-object v4, v14, v15

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    .line 120
    aget-object v16, v14, v15

    invoke-virtual/range {v16 .. v16}, Ljava/io/File;->isFile()Z

    move-result v16

    if-eqz v16, :cond_1a5

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_1a5

    move-object/from16 v16, v14

    const-string v14, ".xml"

    invoke-virtual {v4, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_1a2

    .line 121
    aget-object v14, v16, v15

    move/from16 v19, v15

    new-instance v15, Ljava/io/File;

    invoke-direct {v15, v11, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object/from16 v21, v9

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v14, v15, v4, v13}, Lcom/legacywearable/bnr/LwArchivePacker;->copyFile(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Lorg/json/JSONArray;)J

    move-result-wide v14

    add-long v17, v17, v14

    goto :goto_1ab

    .line 120
    :cond_1a2
    move-object/from16 v21, v9

    goto :goto_1a9

    :cond_1a5
    move-object/from16 v21, v9

    move-object/from16 v16, v14

    :goto_1a9
    move/from16 v19, v15

    .line 118
    :goto_1ab
    add-int/lit8 v15, v19, 0x1

    move-object/from16 v14, v16

    move-object/from16 v4, v20

    move-object/from16 v9, v21

    goto :goto_15c

    :cond_1b4
    move-object/from16 v21, v9

    move-wide/from16 v14, v17

    goto :goto_1cb

    .line 117
    :cond_1b9
    move-object/from16 v20, v4

    move-object/from16 v21, v9

    goto :goto_1c9

    .line 215
    :catch_1be
    move-exception v0

    move-object/from16 v20, v4

    goto/16 :goto_47b

    .line 115
    :cond_1c3
    move-object/from16 v20, v4

    move-object/from16 v21, v9

    move-wide/from16 v17, v14

    .line 126
    :goto_1c9
    move-wide/from16 v14, v17

    :goto_1cb
    new-instance v4, Ljava/io/File;

    const-string v9, "databases"

    invoke-direct {v4, v2, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 127
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_228

    .line 128
    invoke-virtual {v4}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    .line 129
    if-eqz v2, :cond_228

    .line 130
    const/4 v4, 0x0

    :goto_1df
    array-length v9, v2

    if-ge v4, v9, :cond_228

    .line 131
    aget-object v9, v2, v4

    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    .line 132
    aget-object v16, v2, v4

    invoke-virtual/range {v16 .. v16}, Ljava/io/File;->isFile()Z

    move-result v16

    if-eqz v16, :cond_21b

    invoke-virtual {v9, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_21b

    .line 133
    move-object/from16 v16, v2

    aget-object v2, v16, v4

    move/from16 v17, v4

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v11, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object/from16 v18, v6

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v4, v6, v13}, Lcom/legacywearable/bnr/LwArchivePacker;->copyFile(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Lorg/json/JSONArray;)J

    move-result-wide v22

    add-long v14, v14, v22

    goto :goto_221

    .line 132
    :cond_21b
    move-object/from16 v16, v2

    move/from16 v17, v4

    move-object/from16 v18, v6

    .line 130
    :goto_221
    add-int/lit8 v4, v17, 0x1

    move-object/from16 v2, v16

    move-object/from16 v6, v18

    goto :goto_1df

    .line 140
    :cond_228
    new-instance v2, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "lw-package-inbox"

    invoke-direct {v2, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 141
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_2b5

    .line 142
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    .line 143
    if-eqz v2, :cond_2b3

    .line 144
    move-wide v4, v14

    const/4 v6, 0x0

    const/4 v9, 0x0

    :goto_242
    array-length v11, v2

    if-ge v6, v11, :cond_2ad

    .line 145
    aget-object v11, v2, v6

    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    .line 146
    aget-object v14, v2, v6

    invoke-virtual {v14}, Ljava/io/File;->isFile()Z

    move-result v14

    if-nez v14, :cond_254

    .line 147
    goto :goto_275

    .line 149
    :cond_254
    const-string v14, ".wgt"

    invoke-virtual {v11, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_279

    const-string v14, ".tpk"

    invoke-virtual {v11, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_279

    const-string v14, ".WGT"

    invoke-virtual {v11, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_279

    const-string v14, ".TPK"

    invoke-virtual {v11, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_279

    .line 150
    nop

    .line 144
    :goto_275
    move-object/from16 v22, v2

    move-object v2, v13

    goto :goto_2a7

    .line 152
    :cond_279
    aget-object v14, v2, v6

    new-instance v15, Ljava/io/File;

    invoke-direct {v15, v12, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object/from16 v22, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-wide/from16 v23, v4

    const-string v4, "packages/"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    const-string v17, "packages"

    const-string v18, "inbox"

    move-object/from16 v19, v13

    invoke-static/range {v14 .. v19}, Lcom/legacywearable/bnr/LwArchivePacker;->copyFile(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;)J

    move-result-wide v4

    move-object/from16 v2, v19

    add-long v4, v23, v4

    .line 154
    add-int/lit8 v9, v9, 0x1

    .line 144
    :goto_2a7
    add-int/lit8 v6, v6, 0x1

    move-object v13, v2

    move-object/from16 v2, v22

    goto :goto_242

    :cond_2ad
    move-wide/from16 v23, v4

    move-object v2, v13

    move-wide/from16 v14, v23

    goto :goto_2b7

    .line 143
    :cond_2b3
    move-object v2, v13

    goto :goto_2b6

    .line 141
    :cond_2b5
    move-object v2, v13

    .line 159
    :goto_2b6
    const/4 v9, 0x0

    :goto_2b7
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v8, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v4
    :try_end_2c0
    .catch Ljava/lang/Exception; {:try_start_15e .. :try_end_2c0} :catch_47a

    const-string v5, "wapplist.xml"

    const/4 v6, 0x1

    if-eqz v4, :cond_2dd

    :try_start_2c5
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v8, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 160
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_2dd

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v10, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 161
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_2dd

    const/4 v4, 0x1

    goto :goto_2de

    :cond_2dd
    const/4 v4, 0x0

    .line 163
    :goto_2de
    new-instance v11, Ljava/text/SimpleDateFormat;

    const-string v12, "yyyy-MM-dd\'T\'HH:mm:ss.SSS\'Z\'"

    sget-object v13, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v11, v12, v13}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 164
    const-string v12, "UTC"

    invoke-static {v12}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 165
    new-instance v12, Ljava/util/Date;

    invoke-direct {v12}, Ljava/util/Date;-><init>()V

    invoke-virtual {v11, v12}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v11

    .line 167
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    .line 168
    const-string v13, "schemaVersion"

    invoke-virtual {v12, v13, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 169
    const-string v6, "createdAt"

    invoke-virtual {v12, v6, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 170
    const-string v6, "product"

    const-string v13, "legacy-wearable"

    invoke-virtual {v12, v6, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 171
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 172
    const-string v13, "model"

    move-object/from16 v16, v11

    iget-object v11, v7, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->model:Ljava/lang/String;

    invoke-virtual {v6, v13, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 173
    const-string v11, "mac"

    iget-object v13, v7, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->mac:Ljava/lang/String;

    invoke-virtual {v6, v11, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 174
    const-string v11, "id"

    iget-object v13, v7, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->deviceId:Ljava/lang/String;

    invoke-virtual {v6, v11, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 175
    const-string v11, "device"

    invoke-virtual {v12, v11, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 176
    const-string v6, "package"

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v12, v6, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 177
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    .line 178
    const-string v11, "live-de"

    invoke-virtual {v6, v11}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 179
    if-lez v9, :cond_34a

    .line 180
    const-string v11, "package-inbox"

    invoke-virtual {v6, v11}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 182
    :cond_34a
    const-string v11, "sources"

    invoke-virtual {v12, v11, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 183
    const-string v6, "requiredOk"

    invoke-virtual {v12, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 184
    invoke-virtual {v12, v0, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 185
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    .line 186
    new-instance v11, Ljava/io/File;

    invoke-direct {v11, v8, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v11}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_36c

    .line 187
    const-string v1, "layout/clocklist.xml"

    invoke-virtual {v6, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 189
    :cond_36c
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v8, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_37c

    .line 190
    const-string v1, "layout/wapplist.xml"

    invoke-virtual {v6, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 192
    :cond_37c
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v10, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_38c

    .line 193
    const-string v1, "settings/settings_result.xml"

    invoke-virtual {v6, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 195
    :cond_38c
    const-string v1, "missing"

    invoke-virtual {v12, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 196
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 197
    const-string v3, "fileCount"

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    invoke-virtual {v1, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 198
    const-string v3, "bytes"

    invoke-virtual {v1, v3, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 199
    invoke-virtual {v1, v0, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 200
    const-string v0, "totals"

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 201
    const-string v0, "contents"

    invoke-virtual {v12, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 203
    new-instance v0, Ljava/io/File;

    const-string v1, "manifest.json"

    move-object/from16 v3, v21

    invoke-direct {v0, v3, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v1, 0x2

    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/legacywearable/bnr/LwArchivePacker;->writeUtf8(Ljava/io/File;Ljava/lang/String;)V

    .line 204
    new-instance v0, Ljava/io/File;

    const-string v1, "SOURCE.txt"

    invoke-direct {v0, v3, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Legacy Wearable phone backup\nCreated: "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v5, v16

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, "\nDevice: "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v6, v7, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->model:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, " / "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v6, v7, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->mac:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, "\nFiles: "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 207
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, "  Bytes: "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, "\nPackages: "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, "\nRequired layout present: "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, "\n"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 204
    invoke-static {v0, v1}, Lcom/legacywearable/bnr/LwArchivePacker;->writeUtf8(Ljava/io/File;Ljava/lang/String;)V

    .line 211
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "packed "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " files="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " bytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " packages="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " requiredOk="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_46e
    .catch Ljava/lang/Exception; {:try_start_2c5 .. :try_end_46e} :catch_47a

    move-object/from16 v1, v20

    :try_start_470
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    new-instance v0, Lcom/legacywearable/bnr/LwArchivePacker$Result;

    const/4 v2, 0x0

    invoke-direct {v0, v3, v4, v5, v2}, Lcom/legacywearable/bnr/LwArchivePacker$Result;-><init>(Ljava/io/File;ZLjava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 215
    :catch_47a
    move-exception v0

    :goto_47b
    move-object/from16 v1, v20

    goto :goto_48d

    .line 75
    :cond_47e
    move-object v1, v4

    .line 76
    :goto_47f
    new-instance v0, Lcom/legacywearable/bnr/LwArchivePacker$Result;

    const-string v2, "Couldn\'t create archive folder."

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v3, v2}, Lcom/legacywearable/bnr/LwArchivePacker$Result;-><init>(Ljava/io/File;ZLjava/lang/String;Ljava/lang/String;)V
    :try_end_488
    .catch Ljava/lang/Exception; {:try_start_470 .. :try_end_488} :catch_489

    return-object v0

    .line 215
    :catch_489
    move-exception v0

    goto :goto_48d

    :catch_48b
    move-exception v0

    move-object v1, v4

    .line 216
    :goto_48d
    const-string v2, "pack failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 217
    new-instance v1, Lcom/legacywearable/bnr/LwArchivePacker$Result;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v4, 0x0

    invoke-direct {v1, v2, v4, v2, v0}, Lcom/legacywearable/bnr/LwArchivePacker$Result;-><init>(Ljava/io/File;ZLjava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method static parseIdleClockPackage(Ljava/io/File;)Ljava/lang/String;
    .registers 9

    .line 378
    const-string v0, "<packagename>"

    const-string v1, "<PackageName>"

    const/4 v2, 0x0

    if-eqz p0, :cond_bf

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v3

    if-nez v3, :cond_f

    goto/16 :goto_bf

    .line 382
    :cond_f
    :try_start_f
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/32 v5, 0x200000

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int v4, v3

    new-array v3, v4, [B

    .line 383
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_22} :catch_a1

    .line 386
    :try_start_22
    invoke-virtual {v4, v3}, Ljava/io/FileInputStream;->read([B)I

    move-result p0
    :try_end_26
    .catchall {:try_start_22 .. :try_end_26} :catchall_9c

    .line 388
    :try_start_26
    invoke-virtual {v4}, Ljava/io/FileInputStream;->close()V

    .line 389
    nop

    .line 390
    if-gtz p0, :cond_2d

    .line 391
    return-object v2

    .line 393
    :cond_2d
    new-instance v4, Ljava/lang/String;

    const-string v5, "UTF-8"

    invoke-static {v5}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v5

    const/4 v6, 0x0

    invoke-direct {v4, v3, v6, p0, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 394
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, p0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 395
    const-string v3, "<isshown>true</isshown>"

    invoke-virtual {p0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    .line 396
    if-gez v3, :cond_48

    .line 397
    return-object v2

    .line 400
    :cond_48
    const-string v5, "<item>"

    invoke-virtual {v4, v5, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;I)I

    move-result v5

    .line 401
    if-gez v5, :cond_56

    .line 402
    const-string v5, "<item"

    invoke-virtual {v4, v5, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;I)I

    move-result v5

    .line 404
    :cond_56
    if-gez v5, :cond_5e

    .line 405
    add-int/lit16 v5, v3, -0x320

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 407
    :cond_5e
    invoke-virtual {v4, v5, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 408
    invoke-virtual {v5, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v6

    .line 409
    const-string v7, "</PackageName>"

    invoke-virtual {v5, v7}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v7

    .line 410
    if-ltz v6, :cond_7f

    if-gt v7, v6, :cond_71

    goto :goto_7f

    .line 419
    :cond_71
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p0

    add-int/2addr v6, p0

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 412
    :cond_7f
    :goto_7f
    invoke-virtual {p0, v0, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;I)I

    move-result v1

    .line 413
    const-string v5, "</packagename>"

    invoke-virtual {p0, v5, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;I)I

    move-result p0

    .line 414
    if-ltz v1, :cond_9b

    if-le p0, v1, :cond_9b

    .line 415
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v1, v0

    invoke-virtual {v4, v1, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 417
    :cond_9b
    return-object v2

    .line 388
    :catchall_9c
    move-exception p0

    invoke-virtual {v4}, Ljava/io/FileInputStream;->close()V

    .line 389
    throw p0
    :try_end_a1
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_a1} :catch_a1

    .line 420
    :catch_a1
    move-exception p0

    .line 421
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "parseIdleClockPackage: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "LwArchivePacker"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 422
    return-object v2

    .line 379
    :cond_bf
    :goto_bf
    return-object v2
.end method

.method public static reseedLayout(Landroid/content/Context;Ljava/io/File;)V
    .registers 5

    .line 323
    const-string v0, "LwArchivePacker"

    :try_start_2
    invoke-static {p0}, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->resolve(Landroid/content/Context;)Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;

    move-result-object p0

    .line 324
    if-eqz p0, :cond_49

    if-nez p1, :cond_b

    goto :goto_49

    .line 327
    :cond_b
    new-instance v1, Ljava/io/File;

    const-string v2, "layout"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 328
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-nez p1, :cond_19

    .line 329
    return-void

    .line 331
    :cond_19
    iget-object p1, p0, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->modelDir:Ljava/io/File;

    invoke-static {v1, p1}, Lcom/legacywearable/bnr/LwArchivePacker;->copyDirFiles(Ljava/io/File;Ljava/io/File;)V

    .line 332
    iget-object p1, p0, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->hmBackupModelDir:Ljava/io/File;

    if-eqz p1, :cond_2c

    .line 333
    iget-object p1, p0, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->hmBackupModelDir:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 334
    iget-object p1, p0, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->hmBackupModelDir:Ljava/io/File;

    invoke-static {v1, p1}, Lcom/legacywearable/bnr/LwArchivePacker;->copyDirFiles(Ljava/io/File;Ljava/io/File;)V

    .line 336
    :cond_2c
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "reseedLayout ok \u2192 "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p0, p0, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->modelDir:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_48} :catch_4a

    .line 339
    goto :goto_65

    .line 325
    :cond_49
    :goto_49
    return-void

    .line 337
    :catch_4a
    move-exception p0

    .line 338
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "reseedLayout failed: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 340
    :goto_65
    return-void
.end method

.method public static seedForRestore(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;
    .registers 13

    .line 224
    const-string v0, "updatePreference"

    const-string v1, "settings_result.xml"

    const-string v2, "LwArchivePacker"

    :try_start_6
    invoke-static {p0}, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->resolve(Landroid/content/Context;)Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;

    move-result-object v3

    .line 225
    if-nez v3, :cond_f

    .line 226
    const-string p0, "No watch data folder on this phone."

    return-object p0

    .line 228
    :cond_f
    new-instance v4, Ljava/io/File;

    const-string v5, "layout"

    invoke-direct {v4, p1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 229
    new-instance v5, Ljava/io/File;

    const-string v6, "settings"

    invoke-direct {v5, p1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 230
    new-instance v6, Ljava/io/File;

    const-string v7, "prefs"

    invoke-direct {v6, p1, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 231
    new-instance v7, Ljava/io/File;

    const-string v8, "packages"

    invoke-direct {v7, p1, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 233
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_44

    .line 234
    iget-object p1, v3, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->modelDir:Ljava/io/File;

    invoke-static {v4, p1}, Lcom/legacywearable/bnr/LwArchivePacker;->copyDirFiles(Ljava/io/File;Ljava/io/File;)V

    .line 236
    iget-object p1, v3, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->hmBackupModelDir:Ljava/io/File;

    if-eqz p1, :cond_44

    .line 237
    iget-object p1, v3, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->hmBackupModelDir:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 238
    iget-object p1, v3, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->hmBackupModelDir:Ljava/io/File;

    invoke-static {v4, p1}, Lcom/legacywearable/bnr/LwArchivePacker;->copyDirFiles(Ljava/io/File;Ljava/io/File;)V

    .line 242
    :cond_44
    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result p1

    const/4 v4, 0x0

    if-eqz p1, :cond_a1

    .line 243
    new-instance p1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v8, "lw-package-outbox"

    invoke-direct {p1, p0, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 244
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_5f

    .line 245
    invoke-static {p1}, Lcom/legacywearable/bnr/LwArchivePacker;->deleteRecursive(Ljava/io/File;)V

    .line 247
    :cond_5f
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 248
    invoke-virtual {v7}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 249
    if-eqz p0, :cond_87

    .line 250
    const/4 v7, 0x0

    :goto_69
    array-length v8, p0

    if-ge v7, v8, :cond_87

    .line 251
    aget-object v8, p0, v7

    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_84

    .line 252
    aget-object v8, p0, v7

    new-instance v9, Ljava/io/File;

    aget-object v10, p0, v7

    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, p1, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v8, v9}, Lcom/legacywearable/bnr/LwArchivePacker;->copyFileRaw(Ljava/io/File;Ljava/io/File;)V

    .line 250
    :cond_84
    add-int/lit8 v7, v7, 0x1

    goto :goto_69

    .line 256
    :cond_87
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "restored packages to "

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    :cond_a1
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result p0
    :try_end_a5
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_a5} :catch_1dc

    const-string p1, "hmBackup_"

    if-eqz p0, :cond_116

    .line 259
    :try_start_a9
    iget-object p0, v3, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->modelDir:Ljava/io/File;

    invoke-static {v5, p0}, Lcom/legacywearable/bnr/LwArchivePacker;->copyDirFiles(Ljava/io/File;Ljava/io/File;)V

    .line 260
    iget-object p0, v3, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->hmBackupModelDir:Ljava/io/File;

    if-eqz p0, :cond_116

    .line 261
    iget-object p0, v3, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->hmBackupModelDir:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 262
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, v5, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 263
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_cc

    .line 264
    new-instance v7, Ljava/io/File;

    iget-object v8, v3, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->hmBackupModelDir:Ljava/io/File;

    invoke-direct {v7, v8, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0, v7}, Lcom/legacywearable/bnr/LwArchivePacker;->copyFileRaw(Ljava/io/File;Ljava/io/File;)V

    .line 266
    :cond_cc
    new-instance p0, Ljava/io/File;

    const-string v7, "hmBackup_settings_result.xml"

    invoke-direct {p0, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 267
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_e3

    .line 268
    new-instance v7, Ljava/io/File;

    iget-object v8, v3, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->hmBackupModelDir:Ljava/io/File;

    invoke-direct {v7, v8, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0, v7}, Lcom/legacywearable/bnr/LwArchivePacker;->copyFileRaw(Ljava/io/File;Ljava/io/File;)V

    .line 271
    :cond_e3
    invoke-virtual {v5}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 272
    if-eqz p0, :cond_116

    .line 273
    const/4 v1, 0x0

    :goto_ea
    array-length v5, p0

    if-ge v1, v5, :cond_116

    .line 274
    aget-object v5, p0, v1

    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_113

    aget-object v5, p0, v1

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_113

    .line 275
    aget-object v5, p0, v1

    new-instance v7, Ljava/io/File;

    iget-object v8, v3, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->hmBackupModelDir:Ljava/io/File;

    aget-object v9, p0, v1

    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v5, v7}, Lcom/legacywearable/bnr/LwArchivePacker;->copyFileRaw(Ljava/io/File;Ljava/io/File;)V

    .line 273
    :cond_113
    add-int/lit8 v1, v1, 0x1

    goto :goto_ea

    .line 281
    :cond_116
    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-eqz p0, :cond_163

    .line 282
    new-instance p0, Ljava/io/File;

    iget-object v1, v3, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->deContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    const-string v5, "shared_prefs"

    invoke-direct {p0, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 283
    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 284
    invoke-virtual {v6}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 285
    if-eqz v1, :cond_163

    .line 286
    const/4 v5, 0x0

    :goto_137
    array-length v6, v1

    if-ge v5, v6, :cond_163

    .line 287
    aget-object v6, v1, v5

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    .line 288
    aget-object v7, v1, v5

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_160

    const-string v7, ".xml"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_160

    invoke-virtual {v6, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_160

    .line 289
    aget-object v7, v1, v5

    new-instance v8, Ljava/io/File;

    invoke-direct {v8, p0, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v7, v8}, Lcom/legacywearable/bnr/LwArchivePacker;->copyFileRaw(Ljava/io/File;Ljava/io/File;)V
    :try_end_160
    .catch Ljava/lang/Exception; {:try_start_a9 .. :try_end_160} :catch_1dc

    .line 286
    :cond_160
    add-int/lit8 v5, v5, 0x1

    goto :goto_137

    .line 296
    :cond_163
    const/4 p0, 0x0

    :try_start_164
    const-string p1, "com.samsung.android.gearoplugin.HostManagerInterface"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    .line 297
    const-string v1, "getInstance"

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {p1, v1, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v5, v4, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 298
    const/4 v5, 0x3

    new-array v6, v5, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    aput-object v7, v6, v4

    const/4 v8, 0x1

    aput-object v7, v6, v8

    const/4 v9, 0x2

    aput-object v7, v6, v9

    invoke-virtual {p1, v0, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    iget-object v7, v3, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->mac:Ljava/lang/String;

    new-array v10, v5, [Ljava/lang/Object;

    aput-object v7, v10, v4

    const-string v7, "backup_was_done"

    aput-object v7, v10, v8

    const-string v7, "true"

    aput-object v7, v10, v9

    .line 299
    invoke-virtual {v6, v1, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 300
    new-array v6, v5, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    aput-object v7, v6, v4

    aput-object v7, v6, v8

    aput-object v7, v6, v9

    invoke-virtual {p1, v0, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iget-object v0, v3, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->mac:Ljava/lang/String;

    .line 301
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v0, v5, v4

    const-string v0, "last_backup_time"

    aput-object v0, v5, v8

    aput-object v3, v5, v9

    invoke-virtual {p1, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1bf
    .catch Ljava/lang/Exception; {:try_start_164 .. :try_end_1bf} :catch_1c0

    .line 304
    goto :goto_1db

    .line 302
    :catch_1c0
    move-exception p1

    .line 303
    :try_start_1c1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "prefs mark failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1db
    .catch Ljava/lang/Exception; {:try_start_1c1 .. :try_end_1db} :catch_1dc

    .line 305
    :goto_1db
    return-object p0

    .line 306
    :catch_1dc
    move-exception p0

    .line 307
    const-string p1, "seedForRestore failed"

    invoke-static {v2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 308
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static startSystemRestore(Landroid/content/Context;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 313
    const-string p0, "com.samsung.android.gearoplugin.HostManagerInterface"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    .line 314
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    const-string v2, "getInstance"

    invoke-virtual {p0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 315
    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v0

    const-string v4, "startSystemRestore"

    invoke-virtual {p0, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    const/4 v3, 0x7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v3, v2, v0

    invoke-virtual {p0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 316
    return-void
.end method

.method public static uninstallPackage(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;
    .registers 15

    .line 493
    const-string v0, "LwArchivePacker"

    if-eqz p1, :cond_c1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_c

    goto/16 :goto_c1

    .line 496
    :cond_c
    const/16 v1, 0x2f

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_be

    const/16 v1, 0x5c

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_be

    .line 497
    const-string v1, ".."

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_26

    goto/16 :goto_be

    .line 501
    :cond_26
    :try_start_26
    invoke-static {p0}, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->resolve(Landroid/content/Context;)Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;

    move-result-object v1

    .line 502
    if-eqz v1, :cond_2f

    iget-object v1, v1, Lcom/legacywearable/bnr/LwArchivePacker$DevicePaths;->mac:Ljava/lang/String;

    goto :goto_31

    :cond_2f
    const-string v1, ""

    .line 503
    :goto_31
    if-eqz v1, :cond_b0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_3a

    goto :goto_b0

    .line 506
    :cond_3a
    const-string v2, "com.samsung.android.gearoplugin.HostManagerInterface"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 507
    const-string v3, "getInstance"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v5, v4, [Ljava/lang/Object;

    const/4 v6, 0x0

    invoke-virtual {v3, v6, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 508
    invoke-static {v2, v3, p0}, Lcom/legacywearable/bnr/LwArchivePacker;->ensureHostManagerBound(Ljava/lang/Class;Ljava/lang/Object;Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 509
    if-eqz p0, :cond_57

    .line 510
    return-object p0

    .line 514
    :cond_57
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 515
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 516
    const-string v5, "uninstallApps"

    const/4 v7, 0x3

    new-array v8, v7, [Ljava/lang/Class;

    const-class v9, Ljava/lang/String;

    aput-object v9, v8, v4

    const-class v9, Ljava/util/List;

    const/4 v10, 0x1

    aput-object v9, v8, v10

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v11, 0x2

    aput-object v9, v8, v11

    invoke-virtual {v2, v5, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 517
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v1, v7, v4

    aput-object p0, v7, v10

    aput-object v5, v7, v11

    invoke-virtual {v2, v3, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 518
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "uninstallApps started pkg="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " from="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " device="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 520
    return-object v6

    .line 504
    :cond_b0
    :goto_b0
    const-string p0, "Connect the watch first"
    :try_end_b2
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_b2} :catch_b3

    return-object p0

    .line 521
    :catch_b3
    move-exception p0

    .line 522
    const-string p1, "uninstallPackage failed"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 523
    invoke-static {p0}, Lcom/legacywearable/bnr/LwArchivePacker;->exceptionMessage(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 498
    :cond_be
    :goto_be
    const-string p0, "Unsafe package name"

    return-object p0

    .line 494
    :cond_c1
    :goto_c1
    const-string p0, "Package name missing"

    return-object p0
.end method

.method private static writeUtf8(Ljava/io/File;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 623
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 625
    :try_start_5
    const-string p0, "UTF-8"

    invoke-static {p0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_12
    .catchall {:try_start_5 .. :try_end_12} :catchall_17

    .line 627
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 628
    nop

    .line 629
    return-void

    .line 627
    :catchall_17
    move-exception p0

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 628
    throw p0
.end method
