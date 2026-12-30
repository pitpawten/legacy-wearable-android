.class public final Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;
.super Ljava/lang/Object;
.source "PackageArchiveParser.java"


# static fields
.field private static final CONFIG_XML:Ljava/lang/String; = "config.xml"

.field private static final MAX_MANIFEST_BYTES:I = 0x100000

.field private static final TIZEN_MANIFEST:Ljava/lang/String; = "tizen-manifest.xml"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    return-void
.end method

.method static applyCompatWarning(Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;)V
    .registers 5

    .line 122
    const-string v0, ""

    iput-object v0, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->compatWarning:Ljava/lang/String;

    .line 123
    iget-object v0, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->apiVersion:Ljava/lang/String;

    .line 124
    if-eqz v0, :cond_51

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_f

    goto :goto_51

    .line 127
    :cond_f
    invoke-static {v0}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->leadingInt(Ljava/lang/String;)I

    move-result v1

    .line 128
    const/16 v2, 0x2e

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 129
    nop

    .line 130
    if-ltz v2, :cond_2d

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_2d

    .line 131
    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->leadingInt(Ljava/lang/String;)I

    move-result v2

    goto :goto_2e

    .line 133
    :cond_2d
    const/4 v2, 0x0

    :goto_2e
    const/4 v3, 0x5

    if-gt v1, v3, :cond_35

    if-ne v1, v3, :cond_50

    if-lt v2, v3, :cond_50

    .line 134
    :cond_35
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "api-version "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " may not target Gear S3"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->compatWarning:Ljava/lang/String;

    .line 136
    :cond_50
    return-void

    .line 125
    :cond_51
    :goto_51
    return-void
.end method

.method private static applyElement(Lorg/w3c/dom/Element;Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;)V
    .registers 6

    .line 198
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->localName(Lorg/w3c/dom/Element;)Ljava/lang/String;

    move-result-object v0

    .line 199
    const-string v1, "manifest"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "version"

    const-string v3, "package"

    if-eqz v1, :cond_50

    .line 200
    iget-object v0, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_24

    .line 201
    invoke-static {p0, v3}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->attr(Lorg/w3c/dom/Element;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 202
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_24

    .line 203
    iput-object v0, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    .line 206
    :cond_24
    iget-object v0, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->version:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_38

    .line 207
    invoke-static {p0, v2}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->attr(Lorg/w3c/dom/Element;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 208
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_38

    .line 209
    iput-object v0, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->version:Ljava/lang/String;

    .line 212
    :cond_38
    iget-object v0, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->apiVersion:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_154

    .line 213
    const-string v0, "api-version"

    invoke-static {p0, v0}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->attr(Lorg/w3c/dom/Element;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 214
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_4e

    .line 215
    iput-object p0, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->apiVersion:Ljava/lang/String;

    .line 217
    :cond_4e
    goto/16 :goto_154

    .line 218
    :cond_50
    const-string v1, "widget"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6e

    .line 219
    iget-object v0, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->version:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_154

    .line 220
    invoke-static {p0, v2}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->attr(Lorg/w3c/dom/Element;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 221
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_6c

    .line 222
    iput-object p0, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->version:Ljava/lang/String;

    .line 224
    :cond_6c
    goto/16 :goto_154

    .line 225
    :cond_6e
    const-string v1, "application"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b1

    .line 226
    const-string v0, "id"

    invoke-static {p0, v0}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->attr(Lorg/w3c/dom/Element;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 227
    invoke-static {p0, v3}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->attr(Lorg/w3c/dom/Element;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 228
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_89

    .line 229
    iput-object v0, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    goto :goto_99

    .line 230
    :cond_89
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_99

    iget-object v0, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_99

    .line 231
    iput-object v1, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    .line 233
    :cond_99
    :goto_99
    iget-object v0, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->apiVersion:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_af

    .line 234
    const-string v0, "required_version"

    invoke-static {p0, v0}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->attr(Lorg/w3c/dom/Element;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 235
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_af

    .line 236
    iput-object p0, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->apiVersion:Ljava/lang/String;

    .line 239
    :cond_af
    goto/16 :goto_154

    :cond_b1
    const-string v1, "ui-application"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_145

    const-string v1, "service-application"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c3

    goto/16 :goto_145

    .line 244
    :cond_c3
    const-string v1, "name"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_130

    const-string v2, "label"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d4

    goto :goto_130

    .line 251
    :cond_d4
    const-string v2, "icon"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f7

    .line 252
    iget-object v0, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->iconPath:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_154

    .line 253
    const-string v0, "src"

    invoke-static {p0, v0}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->attr(Lorg/w3c/dom/Element;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 254
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_f4

    .line 255
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->textOf(Lorg/w3c/dom/Element;)Ljava/lang/String;

    move-result-object v0

    .line 257
    :cond_f4
    iput-object v0, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->iconPath:Ljava/lang/String;

    .line 258
    goto :goto_154

    .line 259
    :cond_f7
    const-string v2, "category"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_10d

    .line 260
    invoke-static {p0, v1}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->attr(Lorg/w3c/dom/Element;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->isWatchfaceToken(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_154

    .line 261
    iput-boolean v3, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->watchfaceHint:Z

    goto :goto_154

    .line 263
    :cond_10d
    const-string v1, "metadata"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_154

    .line 264
    const-string v0, "key"

    invoke-static {p0, v0}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->attr(Lorg/w3c/dom/Element;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->isWatchfaceToken(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_12d

    const-string v0, "value"

    invoke-static {p0, v0}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->attr(Lorg/w3c/dom/Element;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->isWatchfaceToken(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_154

    .line 265
    :cond_12d
    iput-boolean v3, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->watchfaceHint:Z

    goto :goto_154

    .line 245
    :cond_130
    :goto_130
    iget-object v0, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_154

    .line 246
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->textOf(Lorg/w3c/dom/Element;)Ljava/lang/String;

    move-result-object p0

    .line 247
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_144

    .line 248
    iput-object p0, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->name:Ljava/lang/String;

    .line 250
    :cond_144
    goto :goto_154

    .line 240
    :cond_145
    :goto_145
    const-string v0, "appid"

    invoke-static {p0, v0}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->attr(Lorg/w3c/dom/Element;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 241
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_153

    .line 242
    iput-object p0, p1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    .line 244
    :cond_153
    nop

    .line 268
    :cond_154
    :goto_154
    return-void
.end method

.method private static attr(Lorg/w3c/dom/Element;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 294
    invoke-interface {p0, p1}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 295
    if-nez p0, :cond_9

    .line 296
    const-string p0, ""

    return-object p0

    .line 298
    :cond_9
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static close(Ljava/util/zip/ZipFile;)V
    .registers 1

    .line 364
    if-eqz p0, :cond_7

    .line 366
    :try_start_2
    invoke-virtual {p0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_5} :catch_6

    .line 368
    goto :goto_7

    .line 367
    :catch_6
    move-exception p0

    .line 370
    :cond_7
    :goto_7
    return-void
.end method

.method private static extensionOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 333
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 334
    if-ltz v0, :cond_1e

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ne v0, v1, :cond_11

    goto :goto_1e

    .line 337
    :cond_11
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 335
    :cond_1e
    :goto_1e
    const-string p0, ""

    return-object p0
.end method

.method private static findRootEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)Ljava/util/zip/ZipEntry;
    .registers 5

    .line 310
    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v0

    .line 311
    if-eqz v0, :cond_11

    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->isRootName(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 312
    return-object v0

    .line 314
    :cond_11
    invoke-virtual {p0}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object p0

    .line 315
    :goto_15
    invoke-interface {p0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    if-eqz v0, :cond_33

    .line 316
    invoke-interface {p0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/zip/ZipEntry;

    .line 317
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v1

    .line 318
    invoke-static {v1}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->isRootName(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_32

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_32

    .line 319
    return-object v0

    .line 321
    :cond_32
    goto :goto_15

    .line 322
    :cond_33
    const/4 p0, 0x0

    return-object p0
.end method

.method private static isRootName(Ljava/lang/String;)Z
    .registers 2

    .line 326
    if-eqz p0, :cond_1c

    .line 327
    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_1c

    .line 328
    const/16 v0, 0x5c

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_1c

    .line 329
    const-string v0, ".."

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    if-gez p0, :cond_1c

    const/4 p0, 0x1

    goto :goto_1d

    :cond_1c
    const/4 p0, 0x0

    .line 326
    :goto_1d
    return p0
.end method

.method static isSafeId(Ljava/lang/String;)Z
    .registers 10

    .line 102
    const/4 v0, 0x0

    if-eqz p0, :cond_56

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_56

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x80

    if-le v1, v2, :cond_12

    goto :goto_56

    .line 105
    :cond_12
    const/4 v1, 0x0

    :goto_13
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_55

    .line 106
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 107
    const/16 v4, 0x61

    const/16 v5, 0x2d

    const/16 v6, 0x39

    const/16 v7, 0x2e

    const/16 v8, 0x30

    if-lt v2, v4, :cond_2e

    const/16 v4, 0x7a

    if-le v2, v4, :cond_44

    :cond_2e
    const/16 v4, 0x41

    if-lt v2, v4, :cond_36

    const/16 v4, 0x5a

    if-le v2, v4, :cond_44

    :cond_36
    if-lt v2, v8, :cond_3a

    if-le v2, v6, :cond_44

    :cond_3a
    if-eq v2, v7, :cond_44

    const/16 v4, 0x5f

    if-eq v2, v4, :cond_44

    if-ne v2, v5, :cond_43

    goto :goto_44

    :cond_43
    const/4 v3, 0x0

    .line 111
    :cond_44
    :goto_44
    if-nez v3, :cond_47

    .line 112
    return v0

    .line 114
    :cond_47
    if-nez v1, :cond_52

    if-eq v2, v7, :cond_51

    if-eq v2, v5, :cond_51

    if-lt v2, v8, :cond_52

    if-gt v2, v6, :cond_52

    .line 115
    :cond_51
    return v0

    .line 105
    :cond_52
    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    .line 118
    :cond_55
    return v3

    .line 103
    :cond_56
    :goto_56
    return v0
.end method

.method static isWatchfaceToken(Ljava/lang/String;)Z
    .registers 3

    .line 271
    const/4 v0, 0x0

    if-eqz p0, :cond_32

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_32

    .line 274
    :cond_a
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 275
    const-string v1, "wearable_clock"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_30

    .line 276
    const-string v1, "watchface"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_30

    .line 277
    const-string v1, "watch-face"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_30

    .line 278
    const-string v1, "watch_face"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_31

    :cond_30
    const/4 v0, 0x1

    .line 275
    :cond_31
    return v0

    .line 272
    :cond_32
    :goto_32
    return v0
.end method

.method private static leadingInt(Ljava/lang/String;)I
    .registers 6

    .line 139
    nop

    .line 140
    nop

    .line 141
    if-eqz p0, :cond_3a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_3a

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x30

    if-lt v1, v2, :cond_3a

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x39

    if-le v1, v3, :cond_1c

    goto :goto_3a

    :cond_1c
    const/4 v1, 0x0

    .line 144
    :goto_1d
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v0, v4, :cond_39

    .line 145
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 146
    if-lt v4, v2, :cond_39

    if-le v4, v3, :cond_2c

    .line 147
    goto :goto_39

    .line 149
    :cond_2c
    mul-int/lit8 v1, v1, 0xa

    add-int/lit8 v4, v4, -0x30

    add-int/2addr v1, v4

    .line 150
    add-int/lit8 v0, v0, 0x1

    .line 151
    const/16 v4, 0x3e8

    if-le v1, v4, :cond_38

    .line 152
    return v1

    .line 154
    :cond_38
    goto :goto_1d

    .line 155
    :cond_39
    :goto_39
    return v1

    .line 142
    :cond_3a
    :goto_3a
    const/4 p0, -0x1

    return p0
.end method

.method private static localName(Lorg/w3c/dom/Element;)Ljava/lang/String;
    .registers 3

    .line 282
    invoke-interface {p0}, Lorg/w3c/dom/Element;->getLocalName()Ljava/lang/String;

    move-result-object v0

    .line 283
    if-eqz v0, :cond_c

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1e

    .line 284
    :cond_c
    invoke-interface {p0}, Lorg/w3c/dom/Element;->getNodeName()Ljava/lang/String;

    move-result-object v0

    .line 285
    const/16 p0, 0x3a

    invoke-virtual {v0, p0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    .line 286
    if-ltz p0, :cond_1e

    .line 287
    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 290
    :cond_1e
    return-object v0
.end method

.method private static parseManifest([B)Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 159
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v0

    .line 160
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljavax/xml/parsers/DocumentBuilderFactory;->setNamespaceAware(Z)V

    .line 161
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljavax/xml/parsers/DocumentBuilderFactory;->setExpandEntityReferences(Z)V

    .line 163
    :try_start_c
    const-string v3, "http://apache.org/xml/features/disallow-doctype-decl"

    invoke-virtual {v0, v3, v1}, Ljavax/xml/parsers/DocumentBuilderFactory;->setFeature(Ljava/lang/String;Z)V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_11} :catch_12

    .line 167
    goto :goto_13

    .line 164
    :catch_12
    move-exception v1

    .line 169
    :goto_13
    :try_start_13
    const-string v1, "http://xml.org/sax/features/external-general-entities"

    invoke-virtual {v0, v1, v2}, Ljavax/xml/parsers/DocumentBuilderFactory;->setFeature(Ljava/lang/String;Z)V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_18} :catch_19

    .line 171
    goto :goto_1a

    .line 170
    :catch_19
    move-exception v1

    .line 173
    :goto_1a
    :try_start_1a
    const-string v1, "http://xml.org/sax/features/external-parameter-entities"

    invoke-virtual {v0, v1, v2}, Ljavax/xml/parsers/DocumentBuilderFactory;->setFeature(Ljava/lang/String;Z)V
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1f} :catch_20

    .line 175
    goto :goto_21

    .line 174
    :catch_20
    move-exception v1

    .line 176
    :goto_21
    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v0

    .line 177
    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v0, v1}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/InputStream;)Lorg/w3c/dom/Document;

    move-result-object p0

    .line 178
    invoke-interface {p0}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object p0

    .line 179
    new-instance v0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    invoke-direct {v0}, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;-><init>()V

    .line 180
    if-eqz p0, :cond_3c

    .line 181
    invoke-static {p0, v0}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->walk(Lorg/w3c/dom/Element;Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;)V

    .line 183
    :cond_3c
    return-object v0
.end method

.method private static readCapped(Ljava/io/InputStream;I)[B
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 343
    const/16 v0, 0x1000

    :try_start_2
    new-array v0, v0, [B

    .line 344
    nop

    .line 345
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 347
    :goto_c
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v4
    :try_end_10
    .catchall {:try_start_2 .. :try_end_10} :catchall_2b

    if-ltz v4, :cond_21

    .line 348
    add-int/2addr v3, v4

    .line 349
    if-le v3, p1, :cond_1d

    .line 350
    nop

    .line 357
    :try_start_16
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_19} :catch_1a

    .line 359
    goto :goto_1b

    .line 358
    :catch_1a
    move-exception p0

    .line 350
    :goto_1b
    const/4 p0, 0x0

    return-object p0

    .line 352
    :cond_1d
    :try_start_1d
    invoke-virtual {v1, v0, v2, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_c

    .line 354
    :cond_21
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_25
    .catchall {:try_start_1d .. :try_end_25} :catchall_2b

    .line 357
    :try_start_25
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_28
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_28} :catch_29

    .line 359
    goto :goto_2a

    .line 358
    :catch_29
    move-exception p0

    .line 354
    :goto_2a
    return-object p1

    .line 356
    :catchall_2b
    move-exception p1

    .line 357
    :try_start_2c
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2f
    .catch Ljava/io/IOException; {:try_start_2c .. :try_end_2f} :catch_30

    .line 359
    goto :goto_31

    .line 358
    :catch_30
    move-exception p0

    .line 360
    :goto_31
    throw p1
.end method

.method private static textOf(Lorg/w3c/dom/Element;)Ljava/lang/String;
    .registers 1

    .line 302
    invoke-interface {p0}, Lorg/w3c/dom/Element;->getTextContent()Ljava/lang/String;

    move-result-object p0

    .line 303
    if-nez p0, :cond_9

    .line 304
    const-string p0, ""

    return-object p0

    .line 306
    :cond_9
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static validate(Ljava/io/File;)Lcom/samsung/android/gearoplugin/localstore/ValidateResult;
    .registers 10

    .line 37
    if-nez p0, :cond_9

    .line 38
    const-string p0, "missing file"

    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->fail(Ljava/lang/String;)Lcom/samsung/android/gearoplugin/localstore/ValidateResult;

    move-result-object p0

    return-object p0

    .line 40
    :cond_9
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_16

    .line 41
    const-string p0, "not a regular file"

    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->fail(Ljava/lang/String;)Lcom/samsung/android/gearoplugin/localstore/ValidateResult;

    move-result-object p0

    return-object p0

    .line 43
    :cond_16
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    .line 44
    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_27

    .line 45
    const-string p0, "empty file"

    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->fail(Ljava/lang/String;)Lcom/samsung/android/gearoplugin/localstore/ValidateResult;

    move-result-object p0

    return-object p0

    .line 47
    :cond_27
    const-wide/32 v2, 0x5000000

    cmp-long v4, v0, v2

    if-lez v4, :cond_35

    .line 48
    const-string p0, "package exceeds size limit"

    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->fail(Ljava/lang/String;)Lcom/samsung/android/gearoplugin/localstore/ValidateResult;

    move-result-object p0

    return-object p0

    .line 50
    :cond_35
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->extensionOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 51
    const-string v3, "wgt"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v5, "tpk"

    if-nez v4, :cond_54

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_54

    .line 52
    const-string p0, "unsupported extension"

    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->fail(Ljava/lang/String;)Lcom/samsung/android/gearoplugin/localstore/ValidateResult;

    move-result-object p0

    return-object p0

    .line 55
    :cond_54
    nop

    .line 57
    const/4 v4, 0x0

    :try_start_56
    new-instance v6, Ljava/util/zip/ZipFile;

    invoke-direct {v6, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_5b
    .catch Ljava/util/zip/ZipException; {:try_start_56 .. :try_end_5b} :catch_13c
    .catch Ljava/lang/Exception; {:try_start_56 .. :try_end_5b} :catch_131
    .catchall {:try_start_56 .. :try_end_5b} :catchall_12f

    .line 58
    :try_start_5b
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_5f
    .catch Ljava/util/zip/ZipException; {:try_start_5b .. :try_end_5f} :catch_12c
    .catch Ljava/lang/Exception; {:try_start_5b .. :try_end_5f} :catch_129
    .catchall {:try_start_5b .. :try_end_5f} :catchall_126

    const-string v4, "config.xml"

    const-string v7, "tizen-manifest.xml"

    if-eqz p0, :cond_67

    move-object p0, v7

    goto :goto_68

    :cond_67
    move-object p0, v4

    .line 59
    :goto_68
    :try_start_68
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6f

    goto :goto_70

    :cond_6f
    move-object v4, v7

    .line 60
    :goto_70
    invoke-static {v6, p0}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->findRootEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p0

    .line 61
    nop

    .line 62
    if-nez p0, :cond_7c

    .line 63
    invoke-static {v6, v4}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->findRootEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p0

    .line 64
    nop

    .line 66
    :cond_7c
    if-eqz p0, :cond_11c

    invoke-virtual {p0}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_86

    goto/16 :goto_11c

    .line 69
    :cond_86
    invoke-virtual {v6, p0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v4

    const/high16 v8, 0x100000

    invoke-static {v4, v8}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->readCapped(Ljava/io/InputStream;I)[B

    move-result-object v4

    .line 70
    if-nez v4, :cond_9c

    .line 71
    const-string p0, "manifest too large"

    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->fail(Ljava/lang/String;)Lcom/samsung/android/gearoplugin/localstore/ValidateResult;

    move-result-object p0
    :try_end_98
    .catch Ljava/util/zip/ZipException; {:try_start_68 .. :try_end_98} :catch_12c
    .catch Ljava/lang/Exception; {:try_start_68 .. :try_end_98} :catch_129
    .catchall {:try_start_68 .. :try_end_98} :catchall_126

    .line 97
    invoke-static {v6}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->close(Ljava/util/zip/ZipFile;)V

    .line 71
    return-object p0

    .line 73
    :cond_9c
    :try_start_9c
    invoke-static {v4}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->parseManifest([B)Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    move-result-object v4

    .line 74
    iget-object v8, v4, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_b2

    .line 75
    const-string p0, "missing package id"

    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->fail(Ljava/lang/String;)Lcom/samsung/android/gearoplugin/localstore/ValidateResult;

    move-result-object p0
    :try_end_ae
    .catch Ljava/util/zip/ZipException; {:try_start_9c .. :try_end_ae} :catch_12c
    .catch Ljava/lang/Exception; {:try_start_9c .. :try_end_ae} :catch_129
    .catchall {:try_start_9c .. :try_end_ae} :catchall_126

    .line 97
    invoke-static {v6}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->close(Ljava/util/zip/ZipFile;)V

    .line 75
    return-object p0

    .line 77
    :cond_b2
    :try_start_b2
    iget-object v8, v4, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    invoke-static {v8}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->isSafeId(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_c4

    .line 78
    const-string p0, "package id rejected"

    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->fail(Ljava/lang/String;)Lcom/samsung/android/gearoplugin/localstore/ValidateResult;

    move-result-object p0
    :try_end_c0
    .catch Ljava/util/zip/ZipException; {:try_start_b2 .. :try_end_c0} :catch_12c
    .catch Ljava/lang/Exception; {:try_start_b2 .. :try_end_c0} :catch_129
    .catchall {:try_start_b2 .. :try_end_c0} :catchall_126

    .line 97
    invoke-static {v6}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->close(Ljava/util/zip/ZipFile;)V

    .line 78
    return-object p0

    .line 80
    :cond_c4
    :try_start_c4
    iget-object v8, v4, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->name:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_d0

    .line 81
    iget-object v8, v4, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    iput-object v8, v4, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->name:Ljava/lang/String;

    .line 83
    :cond_d0
    iget-object v8, v4, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->version:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_dc

    .line 84
    const-string v8, "0"

    iput-object v8, v4, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->version:Ljava/lang/String;

    .line 86
    :cond_dc
    iget-boolean v8, v4, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->watchfaceHint:Z

    if-eqz v8, :cond_e3

    const-string v8, "watchface"

    goto :goto_e5

    :cond_e3
    const-string v8, "app"

    :goto_e5
    iput-object v8, v4, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->type:Ljava/lang/String;

    .line 87
    invoke-virtual {p0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v7, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_f2

    move-object v3, v5

    :cond_f2
    iput-object v3, v4, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->sourceFormat:Ljava/lang/String;

    .line 88
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v4, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, "."

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v4, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->fileName:Ljava/lang/String;

    .line 89
    iput-wide v0, v4, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->sizeBytes:J

    .line 90
    invoke-static {v4}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->applyCompatWarning(Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;)V

    .line 91
    invoke-static {v4}, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->ok(Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;)Lcom/samsung/android/gearoplugin/localstore/ValidateResult;

    move-result-object p0
    :try_end_118
    .catch Ljava/util/zip/ZipException; {:try_start_c4 .. :try_end_118} :catch_12c
    .catch Ljava/lang/Exception; {:try_start_c4 .. :try_end_118} :catch_129
    .catchall {:try_start_c4 .. :try_end_118} :catchall_126

    .line 97
    invoke-static {v6}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->close(Ljava/util/zip/ZipFile;)V

    .line 91
    return-object p0

    .line 67
    :cond_11c
    :goto_11c
    :try_start_11c
    const-string p0, "missing config.xml or tizen-manifest.xml"

    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->fail(Ljava/lang/String;)Lcom/samsung/android/gearoplugin/localstore/ValidateResult;

    move-result-object p0
    :try_end_122
    .catch Ljava/util/zip/ZipException; {:try_start_11c .. :try_end_122} :catch_12c
    .catch Ljava/lang/Exception; {:try_start_11c .. :try_end_122} :catch_129
    .catchall {:try_start_11c .. :try_end_122} :catchall_126

    .line 97
    invoke-static {v6}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->close(Ljava/util/zip/ZipFile;)V

    .line 67
    return-object p0

    .line 97
    :catchall_126
    move-exception p0

    move-object v4, v6

    goto :goto_147

    .line 94
    :catch_129
    move-exception p0

    move-object v4, v6

    goto :goto_132

    .line 92
    :catch_12c
    move-exception p0

    move-object v4, v6

    goto :goto_13d

    .line 97
    :catchall_12f
    move-exception p0

    goto :goto_147

    .line 94
    :catch_131
    move-exception p0

    .line 95
    :goto_132
    :try_start_132
    const-string p0, "unreadable package"

    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->fail(Ljava/lang/String;)Lcom/samsung/android/gearoplugin/localstore/ValidateResult;

    move-result-object p0
    :try_end_138
    .catchall {:try_start_132 .. :try_end_138} :catchall_12f

    .line 97
    invoke-static {v4}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->close(Ljava/util/zip/ZipFile;)V

    .line 95
    return-object p0

    .line 92
    :catch_13c
    move-exception p0

    .line 93
    :goto_13d
    :try_start_13d
    const-string p0, "not a zip archive"

    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->fail(Ljava/lang/String;)Lcom/samsung/android/gearoplugin/localstore/ValidateResult;

    move-result-object p0
    :try_end_143
    .catchall {:try_start_13d .. :try_end_143} :catchall_12f

    .line 97
    invoke-static {v4}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->close(Ljava/util/zip/ZipFile;)V

    .line 93
    return-object p0

    .line 97
    :goto_147
    invoke-static {v4}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->close(Ljava/util/zip/ZipFile;)V

    .line 98
    throw p0
.end method

.method private static walk(Lorg/w3c/dom/Element;Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;)V
    .registers 5

    .line 187
    invoke-static {p0, p1}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->applyElement(Lorg/w3c/dom/Element;Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;)V

    .line 188
    invoke-interface {p0}, Lorg/w3c/dom/Element;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object p0

    .line 189
    const/4 v0, 0x0

    :goto_8
    invoke-interface {p0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v1

    if-ge v0, v1, :cond_1e

    .line 190
    invoke-interface {p0, v0}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v1

    .line 191
    instance-of v2, v1, Lorg/w3c/dom/Element;

    if-eqz v2, :cond_1b

    .line 192
    check-cast v1, Lorg/w3c/dom/Element;

    invoke-static {v1, p1}, Lcom/samsung/android/gearoplugin/localstore/PackageArchiveParser;->walk(Lorg/w3c/dom/Element;Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;)V

    .line 189
    :cond_1b
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 195
    :cond_1e
    return-void
.end method
