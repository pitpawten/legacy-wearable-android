.class public final Lcom/legacywearable/library/LwWatchInventory;
.super Ljava/lang/Object;
.source "LwWatchInventory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/legacywearable/library/LwWatchInventory$Entry;
    }
.end annotation


# static fields
.field private static final APPID_ATTR:Ljava/util/regex/Pattern;

.field private static final APPID_ELEM:Ljava/util/regex/Pattern;

.field public static final KIND_APP:Ljava/lang/String; = "app"

.field public static final KIND_FACE:Ljava/lang/String; = "face"

.field public static final KIND_IME:Ljava/lang/String; = "ime"

.field private static final NAME_ATTR:Ljava/util/regex/Pattern;

.field private static final NAME_ELEM:Ljava/util/regex/Pattern;

.field private static final PKG_ATTR:Ljava/util/regex/Pattern;

.field private static final PKG_ELEM:Ljava/util/regex/Pattern;

.field private static final PRELOAD_ELEM:Ljava/util/regex/Pattern;

.field private static final REMOVABLE_ELEM:Ljava/util/regex/Pattern;

.field private static final TAG:Ljava/lang/String; = "LwWatchInventory"


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 24
    const-string v0, "Package(?:Name)?\\s*=\\s*\"([^\"]+)\""

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/legacywearable/library/LwWatchInventory;->PKG_ATTR:Ljava/util/regex/Pattern;

    .line 26
    const-string v0, "AppId\\s*=\\s*\"([^\"]+)\""

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/legacywearable/library/LwWatchInventory;->APPID_ATTR:Ljava/util/regex/Pattern;

    .line 28
    const-string v0, "(?:AppName|ClockName|Name)\\s*=\\s*\"([^\"]+)\""

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/legacywearable/library/LwWatchInventory;->NAME_ATTR:Ljava/util/regex/Pattern;

    .line 31
    const-string v0, "<PackageName>\\s*([^<]+?)\\s*</PackageName>"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/legacywearable/library/LwWatchInventory;->PKG_ELEM:Ljava/util/regex/Pattern;

    .line 33
    const-string v0, "<AppId>\\s*([^<]+?)\\s*</AppId>"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/legacywearable/library/LwWatchInventory;->APPID_ELEM:Ljava/util/regex/Pattern;

    .line 35
    const-string v0, "<(?:AppName|ClockName|Name)>\\s*([^<]+?)\\s*</(?:AppName|ClockName|Name)>"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/legacywearable/library/LwWatchInventory;->NAME_ELEM:Ljava/util/regex/Pattern;

    .line 38
    const-string v0, "<PreLoad>\\s*([^<]+?)\\s*</PreLoad>"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/legacywearable/library/LwWatchInventory;->PRELOAD_ELEM:Ljava/util/regex/Pattern;

    .line 40
    const-string v0, "<IsRemovable>\\s*([^<]+?)\\s*</IsRemovable>"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/legacywearable/library/LwWatchInventory;->REMOVABLE_ELEM:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static currentDeviceId(Landroid/content/Context;)Ljava/lang/String;
    .registers 7

    .line 113
    :try_start_0
    const-string v0, "com.samsung.android.gearoplugin.util.HostManagerUtils"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 114
    const-string v1, "getCurrentDeviceID"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/content/Context;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p0, v1, v5

    const/4 p0, 0x0

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1f} :catch_20

    return-object p0

    .line 115
    :catch_20
    move-exception p0

    .line 116
    const-string p0, ""

    return-object p0
.end method

.method private static firstMatch(Ljava/util/regex/Pattern;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 223
    invoke-virtual {p0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 224
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_14

    .line 225
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 227
    :cond_14
    const-string p0, ""

    return-object p0
.end method

.method public static installedIds(Landroid/content/Context;)Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 80
    new-instance v0, Ljava/util/HashSet;

    invoke-static {p0}, Lcom/legacywearable/library/LwWatchInventory;->load(Landroid/content/Context;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public static isConnected(Landroid/content/Context;)Z
    .registers 8

    .line 96
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "com.samsung.android.gearoplugin.HostManagerInterface"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 97
    const-string v2, "getInstance"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v0, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 98
    invoke-static {p0}, Lcom/legacywearable/library/LwWatchInventory;->currentDeviceId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 99
    if-eqz p0, :cond_46

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_23

    goto :goto_46

    .line 102
    :cond_23
    const-string v3, "isConnected"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    aput-object v6, v5, v0

    invoke-virtual {v1, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 103
    new-array v3, v4, [Ljava/lang/Object;

    aput-object p0, v3, v0

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 104
    instance-of v1, p0, Ljava/lang/Boolean;

    if-eqz v1, :cond_45

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_42} :catch_47

    if-eqz p0, :cond_45

    const/4 v0, 0x1

    :cond_45
    return v0

    .line 100
    :cond_46
    :goto_46
    return v0

    .line 105
    :catch_47
    move-exception p0

    .line 106
    const-string v1, "LwWatchInventory"

    const-string v2, "isConnected failed"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 107
    return v0
.end method

.method public static load(Landroid/content/Context;)Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/legacywearable/library/LwWatchInventory$Entry;",
            ">;"
        }
    .end annotation

    .line 68
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 69
    invoke-static {p0}, Lcom/legacywearable/library/LwWatchInventory;->resolveModelDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 70
    if-nez p0, :cond_c

    .line 71
    return-object v0

    .line 73
    :cond_c
    new-instance v1, Ljava/io/File;

    const-string v2, "clocklist.xml"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "face"

    invoke-static {v1, v2, v0}, Lcom/legacywearable/library/LwWatchInventory;->parseList(Ljava/io/File;Ljava/lang/String;Ljava/util/Map;)V

    .line 74
    new-instance v1, Ljava/io/File;

    const-string v2, "wapplist.xml"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "app"

    invoke-static {v1, v2, v0}, Lcom/legacywearable/library/LwWatchInventory;->parseList(Ljava/io/File;Ljava/lang/String;Ljava/util/Map;)V

    .line 75
    new-instance v1, Ljava/io/File;

    const-string v2, "imelist.xml"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string p0, "ime"

    invoke-static {v1, p0, v0}, Lcom/legacywearable/library/LwWatchInventory;->parseList(Ljava/io/File;Ljava/lang/String;Ljava/util/Map;)V

    .line 76
    return-object v0
.end method

.method private static parseBool(Ljava/lang/String;Z)Z
    .registers 3

    .line 209
    if-eqz p0, :cond_4a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_4a

    .line 212
    :cond_9
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 213
    const-string v0, "true"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_48

    const-string v0, "1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_48

    const-string v0, "yes"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    goto :goto_48

    .line 216
    :cond_2c
    const-string v0, "false"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_46

    const-string v0, "0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_46

    const-string v0, "no"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_45

    goto :goto_46

    .line 219
    :cond_45
    return p1

    .line 217
    :cond_46
    :goto_46
    const/4 p0, 0x0

    return p0

    .line 214
    :cond_48
    :goto_48
    const/4 p0, 0x1

    return p0

    .line 210
    :cond_4a
    :goto_4a
    return p1
.end method

.method private static parseList(Ljava/io/File;Ljava/lang/String;Ljava/util/Map;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/legacywearable/library/LwWatchInventory$Entry;",
            ">;)V"
        }
    .end annotation

    .line 165
    if-eqz p0, :cond_ed

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_a

    goto/16 :goto_ed

    .line 168
    :cond_a
    const/high16 v0, 0x200000

    invoke-static {p0, v0}, Lcom/legacywearable/library/LwWatchInventory;->readCapped(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v0

    .line 169
    if-eqz v0, :cond_ec

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1a

    goto/16 :goto_ec

    .line 174
    :cond_1a
    const-string v1, "(?i)<item\\b"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 175
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_22
    array-length v3, v0

    if-ge v2, v3, :cond_b1

    .line 176
    aget-object v3, v0, v2

    .line 177
    sget-object v4, Lcom/legacywearable/library/LwWatchInventory;->PKG_ELEM:Ljava/util/regex/Pattern;

    invoke-static {v4, v3}, Lcom/legacywearable/library/LwWatchInventory;->firstMatch(Ljava/util/regex/Pattern;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 178
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_39

    .line 179
    sget-object v4, Lcom/legacywearable/library/LwWatchInventory;->PKG_ATTR:Ljava/util/regex/Pattern;

    invoke-static {v4, v3}, Lcom/legacywearable/library/LwWatchInventory;->firstMatch(Ljava/util/regex/Pattern;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 181
    :cond_39
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_45

    .line 182
    sget-object v4, Lcom/legacywearable/library/LwWatchInventory;->APPID_ELEM:Ljava/util/regex/Pattern;

    invoke-static {v4, v3}, Lcom/legacywearable/library/LwWatchInventory;->firstMatch(Ljava/util/regex/Pattern;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 184
    :cond_45
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_51

    .line 185
    sget-object v4, Lcom/legacywearable/library/LwWatchInventory;->APPID_ATTR:Ljava/util/regex/Pattern;

    invoke-static {v4, v3}, Lcom/legacywearable/library/LwWatchInventory;->firstMatch(Ljava/util/regex/Pattern;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 187
    :cond_51
    invoke-static {v4}, Lcom/legacywearable/library/LwWatchInventory;->unescapeXml(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 188
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :cond_ab

    const/16 v4, 0x2e

    invoke-virtual {v6, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-gez v4, :cond_69

    .line 189
    move-object v8, p1

    goto :goto_ac

    .line 191
    :cond_69
    invoke-interface {p2, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_71

    .line 192
    move-object v8, p1

    goto :goto_ac

    .line 194
    :cond_71
    sget-object v4, Lcom/legacywearable/library/LwWatchInventory;->NAME_ELEM:Ljava/util/regex/Pattern;

    invoke-static {v4, v3}, Lcom/legacywearable/library/LwWatchInventory;->firstMatch(Ljava/util/regex/Pattern;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 195
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_83

    .line 196
    sget-object v4, Lcom/legacywearable/library/LwWatchInventory;->NAME_ATTR:Ljava/util/regex/Pattern;

    invoke-static {v4, v3}, Lcom/legacywearable/library/LwWatchInventory;->firstMatch(Ljava/util/regex/Pattern;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 198
    :cond_83
    invoke-static {v4}, Lcom/legacywearable/library/LwWatchInventory;->unescapeXml(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 199
    sget-object v4, Lcom/legacywearable/library/LwWatchInventory;->PRELOAD_ELEM:Ljava/util/regex/Pattern;

    invoke-static {v4, v3}, Lcom/legacywearable/library/LwWatchInventory;->firstMatch(Ljava/util/regex/Pattern;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v1}, Lcom/legacywearable/library/LwWatchInventory;->parseBool(Ljava/lang/String;Z)Z

    move-result v9

    .line 201
    sget-object v4, Lcom/legacywearable/library/LwWatchInventory;->REMOVABLE_ELEM:Ljava/util/regex/Pattern;

    invoke-static {v4, v3}, Lcom/legacywearable/library/LwWatchInventory;->firstMatch(Ljava/util/regex/Pattern;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    xor-int/lit8 v4, v9, 0x1

    invoke-static {v3, v4}, Lcom/legacywearable/library/LwWatchInventory;->parseBool(Ljava/lang/String;Z)Z

    move-result v10

    .line 202
    new-instance v5, Lcom/legacywearable/library/LwWatchInventory$Entry;

    move-object v8, p1

    invoke-direct/range {v5 .. v10}, Lcom/legacywearable/library/LwWatchInventory$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    invoke-interface {p2, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_ac

    .line 188
    :cond_ab
    move-object v8, p1

    .line 175
    :goto_ac
    add-int/lit8 v2, v2, 0x1

    move-object p1, v8

    goto/16 :goto_22

    .line 204
    :cond_b1
    move-object v8, p1

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "parsed "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " entries now total="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " from "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 205
    if-eqz p0, :cond_dc

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    goto :goto_de

    :cond_dc
    const-string p0, "?"

    :goto_de
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 204
    const-string p1, "LwWatchInventory"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    return-void

    .line 170
    :cond_ec
    :goto_ec
    return-void

    .line 166
    :cond_ed
    :goto_ed
    return-void
.end method

.method private static readCapped(Ljava/io/File;I)Ljava/lang/String;
    .registers 9

    .line 239
    nop

    .line 241
    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_7} :catch_31
    .catchall {:try_start_2 .. :try_end_7} :catchall_2f

    .line 242
    const/16 v2, 0x1000

    :try_start_9
    new-array v2, v2, [B

    .line 243
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 245
    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 246
    :goto_12
    invoke-virtual {v1, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v6

    if-ltz v6, :cond_20

    .line 247
    add-int/2addr v5, v6

    .line 248
    if-le v5, p1, :cond_1c

    .line 249
    goto :goto_20

    .line 251
    :cond_1c
    invoke-virtual {v3, v2, v4, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_12

    .line 253
    :cond_20
    :goto_20
    const-string p1, "UTF-8"

    invoke-virtual {v3, p1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_26} :catch_2d
    .catchall {:try_start_9 .. :try_end_26} :catchall_58

    .line 258
    nop

    .line 260
    :try_start_27
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_2a} :catch_2b

    .line 262
    goto :goto_2c

    .line 261
    :catch_2b
    move-exception p1

    .line 253
    :goto_2c
    return-object p0

    .line 254
    :catch_2d
    move-exception p1

    goto :goto_33

    .line 258
    :catchall_2f
    move-exception p0

    goto :goto_5a

    .line 254
    :catch_31
    move-exception p1

    move-object v1, v0

    .line 255
    :goto_33
    :try_start_33
    const-string v2, "LwWatchInventory"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "read failed "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4f
    .catchall {:try_start_33 .. :try_end_4f} :catchall_58

    .line 256
    nop

    .line 258
    if-eqz v1, :cond_57

    .line 260
    :try_start_52
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_52 .. :try_end_55} :catch_56

    .line 262
    goto :goto_57

    .line 261
    :catch_56
    move-exception p0

    .line 256
    :cond_57
    :goto_57
    return-object v0

    .line 258
    :catchall_58
    move-exception p0

    move-object v0, v1

    :goto_5a
    if-eqz v0, :cond_61

    .line 260
    :try_start_5c
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_5f
    .catch Ljava/lang/Exception; {:try_start_5c .. :try_end_5f} :catch_60

    .line 262
    goto :goto_61

    .line 261
    :catch_60
    move-exception p1

    .line 264
    :cond_61
    :goto_61
    throw p0
.end method

.method private static resolveModelDir(Landroid/content/Context;)Ljava/io/File;
    .registers 7

    .line 123
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object v1

    .line 124
    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    .line 125
    if-eqz v1, :cond_95

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_13

    goto/16 :goto_95

    .line 128
    :cond_13
    invoke-static {p0}, Lcom/legacywearable/library/LwWatchInventory;->currentDeviceId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 129
    nop

    .line 130
    if-eqz p0, :cond_26

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_26

    .line 131
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_27

    .line 133
    :cond_26
    move-object v2, v0

    :goto_27
    const/4 p0, 0x0

    if-eqz v2, :cond_30

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_56

    .line 134
    :cond_30
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 135
    if-eqz v1, :cond_56

    .line 136
    const/4 v3, 0x0

    :goto_37
    array-length v4, v1

    if-ge v3, v4, :cond_56

    .line 137
    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_53

    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x3a

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-lez v4, :cond_53

    .line 138
    aget-object v2, v1, v3

    .line 139
    goto :goto_56

    .line 136
    :cond_53
    add-int/lit8 v3, v3, 0x1

    goto :goto_37

    .line 144
    :cond_56
    :goto_56
    if-eqz v2, :cond_94

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_5f

    goto :goto_94

    .line 147
    :cond_5f
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 148
    if-eqz v1, :cond_85

    .line 149
    nop

    :goto_66
    array-length v3, v1

    if-ge p0, v3, :cond_85

    .line 150
    aget-object v3, v1, p0

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_82

    aget-object v3, v1, p0

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "SM-"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_82

    .line 151
    aget-object p0, v1, p0

    return-object p0

    .line 149
    :cond_82
    add-int/lit8 p0, p0, 0x1

    goto :goto_66

    .line 155
    :cond_85
    new-instance p0, Ljava/io/File;

    const-string v1, "clocklist.xml"

    invoke-direct {p0, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p0
    :try_end_90
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_90} :catch_96

    if-eqz p0, :cond_93

    .line 156
    return-object v2

    .line 160
    :cond_93
    goto :goto_9e

    .line 145
    :cond_94
    :goto_94
    return-object v0

    .line 126
    :cond_95
    :goto_95
    return-object v0

    .line 158
    :catch_96
    move-exception p0

    .line 159
    const-string v1, "LwWatchInventory"

    const-string v2, "resolveModelDir failed"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 161
    :goto_9e
    return-object v0
.end method

.method private static unescapeXml(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 231
    if-nez p0, :cond_5

    .line 232
    const-string p0, ""

    return-object p0

    .line 234
    :cond_5
    const-string v0, "&amp;"

    const-string v1, "&"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "&lt;"

    const-string v1, "<"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "&gt;"

    const-string v1, ">"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 235
    const-string v0, "&quot;"

    const-string v1, "\""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "&apos;"

    const-string v1, "\'"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 234
    return-object p0
.end method

.method public static uninstallFrom(Ljava/lang/String;)I
    .registers 2

    .line 85
    const-string v0, "face"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 86
    const/4 p0, 0x2

    return p0

    .line 88
    :cond_a
    const-string v0, "ime"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    .line 89
    const/4 p0, 0x6

    return p0

    .line 91
    :cond_14
    const/4 p0, 0x3

    return p0
.end method
