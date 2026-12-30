.class public final Lcom/legacywearable/library/LwLibraryActions;
.super Ljava/lang/Object;
.source "LwLibraryActions.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/legacywearable/library/LwLibraryActions$ImportSummary;
    }
.end annotation


# static fields
.field private static final FILE_PROVIDER_AUTH:Ljava/lang/String; = "com.legacywearable.gearoplugin.fileprovider"

.field public static final REQ_EXPORT_CREATE:I = 0x4c58

.field public static final REQ_IMPORT:I = 0x4c57

.field private static final TAG:Ljava/lang/String; = "LwLibraryActions"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static displayName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .registers 10

    .line 268
    nop

    .line 270
    const/4 v1, 0x0

    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string p0, "_display_name"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object v4
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_c} :catch_3d
    .catchall {:try_start_2 .. :try_end_c} :catchall_35

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v3, p1

    :try_start_10
    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 272
    if-eqz v1, :cond_30

    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p0

    if-eqz p0, :cond_30

    .line 273
    const/4 p0, 0x0

    invoke-interface {v1, p0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 274
    if-eqz p0, :cond_30

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_27} :catch_33
    .catchall {:try_start_10 .. :try_end_27} :catchall_35

    if-lez p1, :cond_30

    .line 275
    nop

    .line 280
    if-eqz v1, :cond_2f

    .line 281
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 275
    :cond_2f
    return-object p0

    .line 280
    :cond_30
    if-eqz v1, :cond_44

    .line 281
    goto :goto_41

    .line 278
    :catch_33
    move-exception v0

    goto :goto_3f

    .line 280
    :catchall_35
    move-exception v0

    move-object p0, v0

    if-eqz v1, :cond_3c

    .line 281
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 283
    :cond_3c
    throw p0

    .line 278
    :catch_3d
    move-exception v0

    move-object v3, p1

    .line 280
    :goto_3f
    if-eqz v1, :cond_44

    .line 281
    :goto_41
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 284
    :cond_44
    invoke-virtual {v3}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p0

    .line 285
    if-nez p0, :cond_4d

    .line 286
    const-string p0, "package.wgt"

    return-object p0

    .line 288
    :cond_4d
    const/16 p1, 0x2f

    invoke-virtual {p0, p1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p1

    const/16 v0, 0x3a

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 289
    if-ltz p1, :cond_6b

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p1, v0, :cond_6b

    .line 290
    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 292
    :cond_6b
    return-object p0
.end method

.method public static export(Landroid/content/Context;Lcom/legacywearable/library/LwLibraryRow;)Ljava/lang/String;
    .registers 10

    .line 84
    if-eqz p1, :cond_84

    iget-object v0, p1, Lcom/legacywearable/library/LwLibraryRow;->id:Ljava/lang/String;

    if-nez v0, :cond_8

    goto/16 :goto_84

    .line 87
    :cond_8
    iget-object p1, p1, Lcom/legacywearable/library/LwLibraryRow;->id:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->packageFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 88
    if-nez p1, :cond_13

    .line 89
    const-string p0, "No library file to export"

    return-object p0

    .line 92
    :cond_13
    :try_start_13
    const-string v0, "androidx.core.content.FileProvider"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 93
    const-string v1, "getUriForFile"

    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/content/Context;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, Ljava/lang/String;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    const-class v4, Ljava/io/File;

    const/4 v7, 0x2

    aput-object v4, v3, v7

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 94
    new-array v1, v2, [Ljava/lang/Object;

    aput-object p0, v1, v5

    const-string v2, "com.legacywearable.gearoplugin.fileprovider"

    aput-object v2, v1, v6

    aput-object p1, v1, v7

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 95
    new-instance v1, Landroid/content/Intent;

    const-string v3, "android.intent.action.SEND"

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 96
    const-string v3, "application/octet-stream"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 97
    const-string v3, "android.intent.extra.STREAM"

    invoke-virtual {v1, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 98
    const-string v0, "android.intent.extra.SUBJECT"

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 99
    invoke-virtual {v1, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 100
    const-string p1, "Export package"

    invoke-static {v1, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    .line 101
    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 102
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_6d
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_6d} :catch_6e

    .line 103
    return-object v2

    .line 104
    :catch_6e
    move-exception p0

    .line 105
    const-string p1, "LwLibraryActions"

    const-string v0, "export failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 106
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_81

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    goto :goto_83

    :cond_81
    const-string p0, "Export failed"

    :goto_83
    return-object p0

    .line 85
    :cond_84
    :goto_84
    const-string p0, "Nothing to export"

    return-object p0
.end method

.method public static handleImportResult(Landroid/content/Context;Landroid/content/Intent;)Lcom/legacywearable/library/LwLibraryActions$ImportSummary;
    .registers 8

    .line 162
    new-instance v0, Lcom/legacywearable/library/LwLibraryActions$ImportSummary;

    invoke-direct {v0}, Lcom/legacywearable/library/LwLibraryActions$ImportSummary;-><init>()V

    .line 163
    if-eqz p0, :cond_a8

    if-nez p1, :cond_b

    goto/16 :goto_a8

    .line 167
    :cond_b
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 168
    invoke-virtual {p1}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_36

    .line 169
    invoke-virtual {p1}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ClipData;->getItemCount()I

    move-result v2

    .line 170
    const/4 v4, 0x0

    :goto_20
    if-ge v4, v2, :cond_44

    .line 171
    invoke-virtual {p1}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v5

    .line 172
    if-eqz v5, :cond_33

    .line 173
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 170
    :cond_33
    add-int/lit8 v4, v4, 0x1

    goto :goto_20

    .line 176
    :cond_36
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    if-eqz v2, :cond_44

    .line 177
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_45

    .line 176
    :cond_44
    nop

    .line 179
    :goto_45
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleImportResult uris="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "LwLibraryActions"

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_6c

    .line 181
    const-string p0, "no file selected"

    iput-object p0, v0, Lcom/legacywearable/library/LwLibraryActions$ImportSummary;->lastError:Ljava/lang/String;

    .line 182
    return-object v0

    .line 184
    :cond_6c
    nop

    :goto_6d
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge v3, p1, :cond_a7

    .line 185
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/Uri;

    invoke-static {p0, p1}, Lcom/legacywearable/library/LwLibraryActions;->importUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    .line 186
    if-nez p1, :cond_86

    .line 187
    iget p1, v0, Lcom/legacywearable/library/LwLibraryActions$ImportSummary;->ok:I

    add-int/lit8 p1, p1, 0x1

    iput p1, v0, Lcom/legacywearable/library/LwLibraryActions$ImportSummary;->ok:I

    goto :goto_a4

    .line 189
    :cond_86
    iget v4, v0, Lcom/legacywearable/library/LwLibraryActions$ImportSummary;->fail:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v0, Lcom/legacywearable/library/LwLibraryActions$ImportSummary;->fail:I

    .line 190
    iput-object p1, v0, Lcom/legacywearable/library/LwLibraryActions$ImportSummary;->lastError:Ljava/lang/String;

    .line 191
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "import fail: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    :goto_a4
    add-int/lit8 v3, v3, 0x1

    goto :goto_6d

    .line 194
    :cond_a7
    return-object v0

    .line 164
    :cond_a8
    :goto_a8
    const-string p0, "no data"

    iput-object p0, v0, Lcom/legacywearable/library/LwLibraryActions$ImportSummary;->lastError:Ljava/lang/String;

    .line 165
    return-object v0
.end method

.method private static importUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .registers 13

    .line 199
    const-string v0, "LwLibraryActions"

    .line 200
    nop

    .line 201
    nop

    .line 204
    const/4 v1, 0x0

    :try_start_5
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, p1, v3}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_d} :catch_13
    .catchall {:try_start_5 .. :try_end_d} :catchall_e

    .line 208
    goto :goto_14

    .line 249
    :catchall_e
    move-exception p0

    move-object p1, v1

    move-object v4, p1

    goto/16 :goto_1c9

    .line 206
    :catch_13
    move-exception v2

    .line 209
    :goto_14
    :try_start_14
    invoke-static {p0, p1}, Lcom/legacywearable/library/LwLibraryActions;->displayName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v2

    .line 210
    invoke-static {v2}, Lcom/legacywearable/library/LwLibraryActions;->looksLikePackage(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_39

    .line 211
    const/16 v3, 0x2e

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-gez v3, :cond_39

    .line 212
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".wgt"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 215
    :cond_39
    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "lw-import"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 216
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-nez v4, :cond_56

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_56

    .line 217
    const-string p0, "cache mkdir failed"

    .line 249
    nop

    .line 255
    nop

    .line 261
    nop

    .line 217
    return-object p0

    .line 219
    :cond_56
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "import-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v2}, Lcom/legacywearable/library/LwLibraryActions;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v3, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_80
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_80} :catch_193
    .catchall {:try_start_14 .. :try_end_80} :catchall_e

    .line 220
    :try_start_80
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2
    :try_end_88
    .catch Ljava/lang/Exception; {:try_start_80 .. :try_end_88} :catch_190
    .catchall {:try_start_80 .. :try_end_88} :catchall_18d

    .line 221
    if-nez v2, :cond_af

    .line 222
    :try_start_8a
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cannot open "

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_9d
    .catch Ljava/lang/Exception; {:try_start_8a .. :try_end_9d} :catch_189
    .catchall {:try_start_8a .. :try_end_9d} :catchall_185

    .line 249
    if-eqz v2, :cond_a4

    .line 251
    :try_start_9f
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_a2
    .catch Ljava/lang/Exception; {:try_start_9f .. :try_end_a2} :catch_a3

    .line 253
    goto :goto_a4

    .line 252
    :catch_a3
    move-exception p1

    .line 255
    :cond_a4
    :goto_a4
    nop

    .line 261
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_ae

    .line 262
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 222
    :cond_ae
    return-object p0

    .line 224
    :cond_af
    :try_start_af
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_b4
    .catch Ljava/lang/Exception; {:try_start_af .. :try_end_b4} :catch_189
    .catchall {:try_start_af .. :try_end_b4} :catchall_185

    .line 225
    const/16 v3, 0x2000

    :try_start_b6
    new-array v3, v3, [B

    .line 227
    const-wide/16 v5, 0x0

    .line 228
    :goto_ba
    invoke-virtual {v2, v3}, Ljava/io/InputStream;->read([B)I

    move-result v7

    if-ltz v7, :cond_e7

    .line 229
    int-to-long v8, v7

    add-long/2addr v5, v8

    .line 230
    const-wide/32 v8, 0x5000000

    cmp-long v10, v5, v8

    if-lez v10, :cond_e2

    .line 231
    const-string p0, "package too large"
    :try_end_cb
    .catch Ljava/lang/Exception; {:try_start_b6 .. :try_end_cb} :catch_183
    .catchall {:try_start_b6 .. :try_end_cb} :catchall_181

    .line 249
    if-eqz v2, :cond_d2

    .line 251
    :try_start_cd
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_d0
    .catch Ljava/lang/Exception; {:try_start_cd .. :try_end_d0} :catch_d1

    .line 253
    goto :goto_d2

    .line 252
    :catch_d1
    move-exception v0

    .line 255
    :cond_d2
    :goto_d2
    nop

    .line 257
    :try_start_d3
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_d6
    .catch Ljava/lang/Exception; {:try_start_d3 .. :try_end_d6} :catch_d7

    .line 259
    goto :goto_d8

    .line 258
    :catch_d7
    move-exception p1

    .line 261
    :goto_d8
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_e1

    .line 262
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 231
    :cond_e1
    return-object p0

    .line 233
    :cond_e2
    const/4 v8, 0x0

    :try_start_e3
    invoke-virtual {p1, v3, v8, v7}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_ba

    .line 235
    :cond_e7
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_ea
    .catch Ljava/lang/Exception; {:try_start_e3 .. :try_end_ea} :catch_183
    .catchall {:try_start_e3 .. :try_end_ea} :catchall_181

    .line 236
    nop

    .line 237
    :try_start_eb
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "copied "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " bytes -> "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    invoke-static {p0, v4}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->importPackage(Landroid/content/Context;Ljava/io/File;)Lcom/samsung/android/gearoplugin/localstore/ValidateResult;

    move-result-object p0

    .line 239
    iget-boolean p1, p0, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->ok:Z

    if-nez p1, :cond_13a

    .line 240
    iget-object p1, p0, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->error:Ljava/lang/String;

    if-eqz p1, :cond_126

    iget-object p1, p0, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->error:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_126

    iget-object p0, p0, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->error:Ljava/lang/String;

    goto :goto_128

    :cond_126
    const-string p0, "import rejected"
    :try_end_128
    .catch Ljava/lang/Exception; {:try_start_eb .. :try_end_128} :catch_189
    .catchall {:try_start_eb .. :try_end_128} :catchall_185

    .line 249
    :goto_128
    if-eqz v2, :cond_12f

    .line 251
    :try_start_12a
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_12d
    .catch Ljava/lang/Exception; {:try_start_12a .. :try_end_12d} :catch_12e

    .line 253
    goto :goto_12f

    .line 252
    :catch_12e
    move-exception p1

    .line 255
    :cond_12f
    :goto_12f
    nop

    .line 261
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_139

    .line 262
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 240
    :cond_139
    return-object p0

    .line 242
    :cond_13a
    :try_start_13a
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "imported id="

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v3, p0, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;
    :try_end_147
    .catch Ljava/lang/Exception; {:try_start_13a .. :try_end_147} :catch_189
    .catchall {:try_start_13a .. :try_end_147} :catchall_185

    const-string v5, "?"

    if-eqz v3, :cond_150

    :try_start_14b
    iget-object v3, p0, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    iget-object v3, v3, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    goto :goto_151

    :cond_150
    move-object v3, v5

    :goto_151
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " type="

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 243
    iget-object v3, p0, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    if-eqz v3, :cond_163

    iget-object p0, p0, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    iget-object v5, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->type:Ljava/lang/String;

    :cond_163
    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 242
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_16e
    .catch Ljava/lang/Exception; {:try_start_14b .. :try_end_16e} :catch_189
    .catchall {:try_start_14b .. :try_end_16e} :catchall_185

    .line 244
    nop

    .line 249
    if-eqz v2, :cond_176

    .line 251
    :try_start_171
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_174
    .catch Ljava/lang/Exception; {:try_start_171 .. :try_end_174} :catch_175

    .line 253
    goto :goto_176

    .line 252
    :catch_175
    move-exception p0

    .line 255
    :cond_176
    :goto_176
    nop

    .line 261
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_180

    .line 262
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 244
    :cond_180
    return-object v1

    .line 249
    :catchall_181
    move-exception p0

    goto :goto_187

    .line 245
    :catch_183
    move-exception p0

    goto :goto_18b

    .line 249
    :catchall_185
    move-exception p0

    move-object p1, v1

    :goto_187
    move-object v1, v2

    goto :goto_1c9

    .line 245
    :catch_189
    move-exception p0

    move-object p1, v1

    :goto_18b
    move-object v1, v2

    goto :goto_196

    .line 249
    :catchall_18d
    move-exception p0

    move-object p1, v1

    goto :goto_1c9

    .line 245
    :catch_190
    move-exception p0

    move-object p1, v1

    goto :goto_196

    :catch_193
    move-exception p0

    move-object p1, v1

    move-object v4, p1

    .line 246
    :goto_196
    :try_start_196
    const-string v2, "importUri failed"

    invoke-static {v0, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 247
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1a6

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    goto :goto_1ae

    :cond_1a6
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0
    :try_end_1ae
    .catchall {:try_start_196 .. :try_end_1ae} :catchall_1c8

    .line 249
    :goto_1ae
    if-eqz v1, :cond_1b5

    .line 251
    :try_start_1b0
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1b3
    .catch Ljava/lang/Exception; {:try_start_1b0 .. :try_end_1b3} :catch_1b4

    .line 253
    goto :goto_1b5

    .line 252
    :catch_1b4
    move-exception v0

    .line 255
    :cond_1b5
    :goto_1b5
    if-eqz p1, :cond_1bc

    .line 257
    :try_start_1b7
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_1ba
    .catch Ljava/lang/Exception; {:try_start_1b7 .. :try_end_1ba} :catch_1bb

    .line 259
    goto :goto_1bc

    .line 258
    :catch_1bb
    move-exception p1

    .line 261
    :cond_1bc
    :goto_1bc
    if-eqz v4, :cond_1c7

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1c7

    .line 262
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 247
    :cond_1c7
    return-object p0

    .line 249
    :catchall_1c8
    move-exception p0

    :goto_1c9
    if-eqz v1, :cond_1d0

    .line 251
    :try_start_1cb
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1ce
    .catch Ljava/lang/Exception; {:try_start_1cb .. :try_end_1ce} :catch_1cf

    .line 253
    goto :goto_1d0

    .line 252
    :catch_1cf
    move-exception v0

    .line 255
    :cond_1d0
    :goto_1d0
    if-eqz p1, :cond_1d7

    .line 257
    :try_start_1d2
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_1d5
    .catch Ljava/lang/Exception; {:try_start_1d2 .. :try_end_1d5} :catch_1d6

    .line 259
    goto :goto_1d7

    .line 258
    :catch_1d6
    move-exception p1

    .line 261
    :cond_1d7
    :goto_1d7
    if-eqz v4, :cond_1e2

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1e2

    .line 262
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 264
    :cond_1e2
    throw p0
.end method

.method public static install(Landroid/content/Context;Lcom/legacywearable/library/LwLibraryRow;)Ljava/lang/String;
    .registers 6

    .line 34
    if-eqz p1, :cond_48

    iget-object v0, p1, Lcom/legacywearable/library/LwLibraryRow;->id:Ljava/lang/String;

    if-nez v0, :cond_7

    goto :goto_48

    .line 37
    :cond_7
    invoke-static {p0}, Lcom/legacywearable/library/LwWatchInventory;->isConnected(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_10

    .line 38
    const-string p0, "Connect the watch first"

    return-object p0

    .line 40
    :cond_10
    const-string v0, "watch"

    iget-object v1, p1, Lcom/legacywearable/library/LwLibraryRow;->state:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 41
    const-string p0, "No library file (on watch only)"

    return-object p0

    .line 43
    :cond_1d
    iget-object v0, p1, Lcom/legacywearable/library/LwLibraryRow;->id:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->packageFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 44
    if-nez v0, :cond_28

    .line 45
    const-string p0, "Package file missing from library"

    return-object p0

    .line 47
    :cond_28
    iget-object v1, p1, Lcom/legacywearable/library/LwLibraryRow;->id:Ljava/lang/String;

    const-string v2, ""

    const-string v3, "pending"

    invoke-static {p0, v1, v3, v2}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->setInstallStatus(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    .line 48
    invoke-static {p0, v0}, Lcom/legacywearable/bnr/LwArchivePacker;->installPackage(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 49
    if-eqz v0, :cond_3f

    .line 50
    iget-object p1, p1, Lcom/legacywearable/library/LwLibraryRow;->id:Ljava/lang/String;

    const-string v1, "failed"

    invoke-static {p0, p1, v1, v0}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->setInstallStatus(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    .line 51
    return-object v0

    .line 53
    :cond_3f
    iget-object p1, p1, Lcom/legacywearable/library/LwLibraryRow;->id:Ljava/lang/String;

    const-string v0, "install started"

    invoke-static {p0, p1, v3, v0}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->setInstallStatus(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    .line 55
    const/4 p0, 0x0

    return-object p0

    .line 35
    :cond_48
    :goto_48
    const-string p0, "Nothing to install"

    return-object p0
.end method

.method private static looksLikePackage(Ljava/lang/String;)Z
    .registers 2

    .line 296
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 297
    const-string v0, ".wgt"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_19

    const-string v0, ".tpk"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_17

    goto :goto_19

    :cond_17
    const/4 p0, 0x0

    goto :goto_1a

    :cond_19
    :goto_19
    const/4 p0, 0x1

    :goto_1a
    return p0
.end method

.method public static removeFromLibrary(Landroid/content/Context;Lcom/legacywearable/library/LwLibraryRow;)Z
    .registers 3

    .line 77
    if-eqz p1, :cond_12

    iget-object v0, p1, Lcom/legacywearable/library/LwLibraryRow;->id:Ljava/lang/String;

    if-eqz v0, :cond_12

    iget-object v0, p1, Lcom/legacywearable/library/LwLibraryRow;->record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    if-nez v0, :cond_b

    goto :goto_12

    .line 80
    :cond_b
    iget-object p1, p1, Lcom/legacywearable/library/LwLibraryRow;->id:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->remove(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 78
    :cond_12
    :goto_12
    const/4 p0, 0x0

    return p0
.end method

.method private static sanitize(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 301
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 302
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_7
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_4c

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    const/16 v4, 0x78

    if-ge v3, v4, :cond_4c

    .line 303
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 304
    const/16 v4, 0x61

    const/16 v5, 0x5f

    if-lt v3, v4, :cond_23

    const/16 v4, 0x7a

    if-le v3, v4, :cond_40

    :cond_23
    const/16 v4, 0x41

    if-lt v3, v4, :cond_2b

    const/16 v4, 0x5a

    if-le v3, v4, :cond_40

    :cond_2b
    const/16 v4, 0x30

    if-lt v3, v4, :cond_33

    const/16 v4, 0x39

    if-le v3, v4, :cond_40

    :cond_33
    const/16 v4, 0x2e

    if-eq v3, v4, :cond_40

    if-eq v3, v5, :cond_40

    const/16 v4, 0x2d

    if-ne v3, v4, :cond_3e

    goto :goto_40

    :cond_3e
    const/4 v4, 0x0

    goto :goto_41

    :cond_40
    :goto_40
    const/4 v4, 0x1

    .line 306
    :goto_41
    if-eqz v4, :cond_44

    goto :goto_46

    :cond_44
    const/16 v3, 0x5f

    :goto_46
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 302
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 308
    :cond_4c
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_55

    const-string p0, "package.wgt"

    goto :goto_59

    :cond_55
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_59
    return-object p0
.end method

.method public static startImport(Ljava/lang/Object;Landroid/app/Activity;)V
    .registers 13

    .line 116
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 117
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 118
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 119
    const-string v1, "android.intent.extra.ALLOW_MULTIPLE"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 120
    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 122
    const/16 v1, 0x4c57

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, "LwLibraryActions"

    if-eqz p0, :cond_5e

    .line 123
    nop

    .line 124
    :try_start_23
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_27} :catch_5c

    move-object v7, v3

    .line 125
    :goto_28
    const/4 v8, 0x2

    if-eqz v6, :cond_44

    if-nez v7, :cond_44

    .line 127
    :try_start_2d
    const-string v9, "startActivityForResult"

    new-array v8, v8, [Ljava/lang/Class;

    const-class v10, Landroid/content/Intent;

    aput-object v10, v8, v4

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v8, v2

    invoke-virtual {v6, v9, v8}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7
    :try_end_3d
    .catch Ljava/lang/NoSuchMethodException; {:try_start_2d .. :try_end_3d} :catch_3e
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_3d} :catch_5c

    goto :goto_43

    .line 128
    :catch_3e
    move-exception v8

    .line 129
    :try_start_3f
    invoke-virtual {v6}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v6

    .line 130
    :goto_43
    goto :goto_28

    .line 132
    :cond_44
    if-eqz v7, :cond_5e

    .line 133
    invoke-virtual {v7, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 134
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-array v6, v8, [Ljava/lang/Object;

    aput-object v0, v6, v4

    aput-object v1, v6, v2

    invoke-virtual {v7, p0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 135
    const-string p0, "startImport via fragment.startActivityForResult req=19543"

    invoke-static {v5, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    return-void

    .line 145
    :catch_5c
    move-exception p0

    goto :goto_6f

    .line 139
    :cond_5e
    if-eqz p1, :cond_69

    .line 140
    invoke-virtual {p1, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 141
    const-string p0, "startImport via activity.startActivityForResult req=19543"

    invoke-static {v5, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    return-void

    .line 144
    :cond_69
    const-string p0, "startImport: no fragment or activity"

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6e
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_6e} :catch_5c

    .line 151
    goto :goto_83

    .line 146
    :goto_6f
    const-string v0, "startImport failed"

    invoke-static {v5, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 147
    if-eqz p1, :cond_77

    goto :goto_78

    :cond_77
    move-object p1, v3

    .line 148
    :goto_78
    if-eqz p1, :cond_83

    .line 149
    const-string p0, "Cannot open file picker"

    invoke-static {p1, p0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 152
    :cond_83
    :goto_83
    return-void
.end method

.method public static toast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 312
    if-eqz p0, :cond_c

    if-eqz p1, :cond_c

    .line 313
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 315
    :cond_c
    return-void
.end method

.method public static uninstall(Landroid/content/Context;Lcom/legacywearable/library/LwLibraryRow;)Ljava/lang/String;
    .registers 4

    .line 59
    if-eqz p1, :cond_3d

    iget-object v0, p1, Lcom/legacywearable/library/LwLibraryRow;->id:Ljava/lang/String;

    if-nez v0, :cond_7

    goto :goto_3d

    .line 62
    :cond_7
    invoke-static {p0}, Lcom/legacywearable/library/LwWatchInventory;->isConnected(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_10

    .line 63
    const-string p0, "Connect the watch first"

    return-object p0

    .line 65
    :cond_10
    const-string v0, "phone"

    iget-object v1, p1, Lcom/legacywearable/library/LwLibraryRow;->state:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 66
    const-string p0, "Not installed on watch"

    return-object p0

    .line 68
    :cond_1d
    iget-object v0, p1, Lcom/legacywearable/library/LwLibraryRow;->watchKind:Ljava/lang/String;

    .line 69
    if-eqz v0, :cond_27

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_32

    .line 70
    :cond_27
    invoke-virtual {p1}, Lcom/legacywearable/library/LwLibraryRow;->isFace()Z

    move-result v0

    if-eqz v0, :cond_30

    const-string v0, "face"

    goto :goto_32

    :cond_30
    const-string v0, "app"

    .line 72
    :cond_32
    :goto_32
    invoke-static {v0}, Lcom/legacywearable/library/LwWatchInventory;->uninstallFrom(Ljava/lang/String;)I

    move-result v0

    .line 73
    iget-object p1, p1, Lcom/legacywearable/library/LwLibraryRow;->id:Ljava/lang/String;

    invoke-static {p0, p1, v0}, Lcom/legacywearable/bnr/LwArchivePacker;->uninstallPackage(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 60
    :cond_3d
    :goto_3d
    const-string p0, "Nothing to uninstall"

    return-object p0
.end method
