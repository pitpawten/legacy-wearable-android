.class public final Lcom/legacywearable/library/LwWatchFacePreviewHelper;
.super Ljava/lang/Object;
.source "LwWatchFacePreviewHelper.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "LwWatchFacePreview"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static clockCacheDir(Landroid/content/Context;)Ljava/io/File;
    .registers 10

    .line 181
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "com.samsung.android.gearoplugin.util.HostManagerUtils"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 182
    const-string v2, "getCurrentDeviceID"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Landroid/content/Context;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    aput-object p0, v2, v6

    .line 183
    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 184
    if-eqz v1, :cond_5b

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_28

    goto :goto_5b

    .line 187
    :cond_28
    const-string v2, "com.samsung.android.hostmanager.utils.ClockUtils"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 188
    const-string v4, "getClockRscCacheFolderFullPath"

    const/4 v5, 0x2

    new-array v7, v5, [Ljava/lang/Class;

    const-class v8, Landroid/content/Context;

    aput-object v8, v7, v6

    const-class v8, Ljava/lang/String;

    aput-object v8, v7, v3

    invoke-virtual {v2, v4, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v5, [Ljava/lang/Object;

    aput-object p0, v4, v6

    aput-object v1, v4, v3

    .line 190
    invoke-virtual {v2, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 191
    if-eqz p0, :cond_5a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_54

    goto :goto_5a

    .line 194
    :cond_54
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_59
    .catchall {:try_start_1 .. :try_end_59} :catchall_5c

    return-object v1

    .line 192
    :cond_5a
    :goto_5a
    return-object v0

    .line 185
    :cond_5b
    :goto_5b
    return-object v0

    .line 195
    :catchall_5c
    move-exception p0

    .line 196
    return-object v0
.end method

.method private static closeQuiet(Ljava/io/Closeable;)V
    .registers 1

    .line 236
    if-nez p0, :cond_3

    .line 237
    return-void

    .line 240
    :cond_3
    :try_start_3
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_6} :catch_7

    .line 242
    goto :goto_8

    .line 241
    :catch_7
    move-exception p0

    .line 243
    :goto_8
    return-void
.end method

.method private static copyIfDestMissing(Ljava/io/File;Ljava/io/File;)Z
    .registers 11

    .line 201
    invoke-static {p0}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->isUsablePng(Ljava/io/File;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_ad

    if-nez p1, :cond_b

    goto/16 :goto_ad

    .line 204
    :cond_b
    invoke-static {p1}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->isUsablePng(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 205
    return v1

    .line 207
    :cond_12
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 208
    if-eqz v0, :cond_25

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_25

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_25

    .line 209
    return v1

    .line 211
    :cond_25
    nop

    .line 212
    nop

    .line 214
    const/4 v0, 0x0

    :try_start_28
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_2d
    .catch Ljava/io/IOException; {:try_start_28 .. :try_end_2d} :catch_5b
    .catchall {:try_start_28 .. :try_end_2d} :catchall_58

    .line 215
    :try_start_2d
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_32} :catch_53
    .catchall {:try_start_2d .. :try_end_32} :catchall_50

    .line 216
    const/16 v0, 0x1000

    :try_start_34
    new-array v0, v0, [B

    .line 218
    :goto_36
    invoke-virtual {v2, v0}, Ljava/io/FileInputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_40

    .line 219
    invoke-virtual {v3, v0, v1, v4}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_36

    .line 221
    :cond_40
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->flush()V

    .line 222
    invoke-static {p1}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->isUsablePng(Ljava/io/File;)Z

    move-result p0
    :try_end_47
    .catch Ljava/io/IOException; {:try_start_34 .. :try_end_47} :catch_4e
    .catchall {:try_start_34 .. :try_end_47} :catchall_a4

    .line 230
    invoke-static {v2}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->closeQuiet(Ljava/io/Closeable;)V

    .line 231
    invoke-static {v3}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->closeQuiet(Ljava/io/Closeable;)V

    .line 222
    return p0

    .line 223
    :catch_4e
    move-exception v0

    goto :goto_5f

    .line 230
    :catchall_50
    move-exception p0

    move-object v3, v0

    goto :goto_a5

    .line 223
    :catch_53
    move-exception v3

    move-object v8, v3

    move-object v3, v0

    move-object v0, v8

    goto :goto_5f

    .line 230
    :catchall_58
    move-exception p0

    move-object v3, v0

    goto :goto_a6

    .line 223
    :catch_5b
    move-exception v2

    move-object v3, v0

    move-object v0, v2

    move-object v2, v3

    .line 224
    :goto_5f
    :try_start_5f
    const-string v4, "LwWatchFacePreview"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "copy failed "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v5, " -> "

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 225
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_9c

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long p0, v4, v6

    if-nez p0, :cond_9c

    .line 226
    invoke-virtual {p1}, Ljava/io/File;->delete()Z
    :try_end_9c
    .catchall {:try_start_5f .. :try_end_9c} :catchall_a4

    .line 228
    :cond_9c
    nop

    .line 230
    invoke-static {v2}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->closeQuiet(Ljava/io/Closeable;)V

    .line 231
    invoke-static {v3}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->closeQuiet(Ljava/io/Closeable;)V

    .line 228
    return v1

    .line 230
    :catchall_a4
    move-exception p0

    :goto_a5
    move-object v0, v2

    :goto_a6
    invoke-static {v0}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->closeQuiet(Ljava/io/Closeable;)V

    .line 231
    invoke-static {v3}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->closeQuiet(Ljava/io/Closeable;)V

    .line 232
    throw p0

    .line 202
    :cond_ad
    :goto_ad
    return v1
.end method

.method private static deviceFolder(Landroid/content/Context;)Ljava/lang/String;
    .registers 8

    .line 170
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "com.samsung.android.gearoplugin.activity.clocks.ClockUtils"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 172
    const-string v2, "getGMDeviceFolderFullPath"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Landroid/content/Context;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    aput-object p0, v2, v6

    .line 173
    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_1f
    .catchall {:try_start_1 .. :try_end_1f} :catchall_20

    .line 172
    return-object p0

    .line 174
    :catchall_20
    move-exception p0

    .line 175
    return-object v0
.end method

.method private static findFallback(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .registers 9

    .line 82
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    .line 83
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 84
    invoke-static {p2}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->packagePng(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 87
    const/4 v3, 0x0

    if-eqz v2, :cond_18

    if-nez v1, :cond_12

    goto :goto_18

    :cond_12
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_19

    :cond_18
    :goto_18
    move-object v4, v3

    .line 86
    :goto_19
    invoke-static {v4, p1}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->firstUsable(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object v4

    .line 89
    if-eqz v4, :cond_20

    .line 90
    return-object v4

    .line 93
    :cond_20
    invoke-static {p0}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->clockCacheDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v4

    .line 94
    if-eqz v4, :cond_42

    .line 95
    if-nez v2, :cond_2a

    move-object v5, v3

    goto :goto_2f

    :cond_2a
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_2f
    invoke-static {v5, p1}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->firstUsable(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object v5

    .line 96
    if-eqz v5, :cond_36

    .line 97
    return-object v5

    .line 99
    :cond_36
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v4, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v5, p1}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->firstUsable(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object v4

    .line 100
    if-eqz v4, :cond_42

    .line 101
    return-object v4

    .line 105
    :cond_42
    if-eqz v1, :cond_67

    .line 106
    new-instance v4, Ljava/io/File;

    const-string v5, "clock_preview"

    invoke-direct {v4, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 107
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v4, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1, p1}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->firstUsable(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 108
    if-eqz v0, :cond_57

    .line 109
    return-object v0

    .line 111
    :cond_57
    if-nez v2, :cond_5b

    move-object v0, v3

    goto :goto_60

    :cond_5b
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_60
    invoke-static {v0, p1}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->firstUsable(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 112
    if-eqz v0, :cond_67

    .line 113
    return-object v0

    .line 117
    :cond_67
    if-eqz p2, :cond_89

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_89

    .line 119
    :try_start_6f
    invoke-static {p0, p2}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->previewFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 120
    invoke-static {p0}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->isUsablePng(Ljava/io/File;)Z

    move-result p2

    if-eqz p2, :cond_80

    invoke-static {p0, p1}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->sameFile(Ljava/io/File;Ljava/io/File;)Z

    move-result p1
    :try_end_7d
    .catchall {:try_start_6f .. :try_end_7d} :catchall_81

    if-nez p1, :cond_80

    .line 121
    return-object p0

    .line 125
    :cond_80
    goto :goto_89

    .line 123
    :catchall_81
    move-exception p0

    .line 124
    const-string p1, "LwWatchFacePreview"

    const-string p2, "Library preview lookup failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 127
    :cond_89
    :goto_89
    return-object v3
.end method

.method private static firstUsable(Ljava/io/File;Ljava/io/File;)Ljava/io/File;
    .registers 3

    .line 131
    invoke-static {p0}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->isUsablePng(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-static {p0, p1}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->sameFile(Ljava/io/File;Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_d

    .line 132
    return-object p0

    .line 134
    :cond_d
    const/4 p0, 0x0

    return-object p0
.end method

.method public static healClockList(Landroid/content/Context;Ljava/util/ArrayList;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "*>;)V"
        }
    .end annotation

    .line 43
    if-eqz p0, :cond_9d

    if-eqz p1, :cond_9d

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    goto/16 :goto_9d

    .line 46
    :cond_c
    invoke-static {p0}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->deviceFolder(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 47
    if-eqz v0, :cond_9c

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1a

    goto/16 :goto_9c

    .line 50
    :cond_1a
    nop

    .line 51
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1e
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v2, v4, :cond_7b

    .line 52
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 53
    if-nez v4, :cond_2b

    .line 54
    goto :goto_78

    .line 57
    :cond_2b
    :try_start_2b
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "getPreloadedState"

    new-array v7, v1, [Ljava/lang/Class;

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v6, v1, [Ljava/lang/Object;

    invoke-virtual {v5, v4, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 58
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v6, v5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_43
    .catchall {:try_start_2b .. :try_end_43} :catchall_47

    if-eqz v5, :cond_46

    .line 59
    goto :goto_78

    .line 62
    :cond_46
    goto :goto_48

    .line 61
    :catchall_47
    move-exception v5

    .line 63
    :goto_48
    const-string v5, "getClockImageName"

    invoke-static {v4, v5}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 64
    if-eqz v5, :cond_78

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_57

    .line 65
    goto :goto_78

    .line 67
    :cond_57
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v0, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    invoke-static {v6}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->isUsablePng(Ljava/io/File;)Z

    move-result v5

    if-eqz v5, :cond_63

    .line 69
    goto :goto_78

    .line 71
    :cond_63
    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    const-string v7, "getPackageName"

    invoke-static {v4, v7}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v5, v4}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->healPrimaryPath(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    invoke-static {v6}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->isUsablePng(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_78

    .line 73
    add-int/lit8 v3, v3, 0x1

    .line 51
    :cond_78
    :goto_78
    add-int/lit8 v2, v2, 0x1

    goto :goto_1e

    .line 76
    :cond_7b
    if-lez v3, :cond_9b

    .line 77
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "onResume healed "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " missing 3rd-party preview(s)"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "LwWatchFacePreview"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    :cond_9b
    return-void

    .line 48
    :cond_9c
    :goto_9c
    return-void

    .line 44
    :cond_9d
    :goto_9d
    return-void
.end method

.method public static healPrimaryPath(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 26
    if-eqz p0, :cond_4f

    if-eqz p1, :cond_4f

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_b

    goto :goto_4f

    .line 29
    :cond_b
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 30
    invoke-static {v0}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->isUsablePng(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_17

    .line 31
    return-void

    .line 33
    :cond_17
    invoke-static {p0, v0, p2}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->findFallback(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 34
    if-nez p0, :cond_1e

    .line 35
    return-void

    .line 37
    :cond_1e
    invoke-static {p0, v0}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->copyIfDestMissing(Ljava/io/File;Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_4e

    .line 38
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "healed "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " from "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "LwWatchFacePreview"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    :cond_4e
    return-void

    .line 27
    :cond_4f
    :goto_4f
    return-void
.end method

.method private static invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 161
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, p1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 162
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_19

    check-cast p0, Ljava/lang/String;
    :try_end_18
    .catchall {:try_start_1 .. :try_end_18} :catchall_1a

    move-object v0, p0

    :cond_19
    return-object v0

    .line 163
    :catchall_1a
    move-exception p0

    .line 164
    return-object v0
.end method

.method private static isUsablePng(Ljava/io/File;)Z
    .registers 5

    .line 138
    if-eqz p0, :cond_14

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-lez p0, :cond_14

    const/4 p0, 0x1

    goto :goto_15

    :cond_14
    const/4 p0, 0x0

    :goto_15
    return p0
.end method

.method private static packagePng(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 153
    if-eqz p0, :cond_1d

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_1d

    .line 156
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ".png"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 154
    :cond_1d
    :goto_1d
    const/4 p0, 0x0

    return-object p0
.end method

.method private static sameFile(Ljava/io/File;Ljava/io/File;)Z
    .registers 4

    .line 142
    if-eqz p0, :cond_20

    if-nez p1, :cond_5

    goto :goto_20

    .line 146
    :cond_5
    :try_start_5
    invoke-virtual {p0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_11} :catch_12

    return p0

    .line 147
    :catch_12
    move-exception v0

    .line 148
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 143
    :cond_20
    :goto_20
    const/4 p0, 0x0

    return p0
.end method
