.class public final Lcom/legacywearable/perm/LwRuntimePerms;
.super Ljava/lang/Object;
.source "LwRuntimePerms.java"


# static fields
.field public static final ASK_EXTRA:[Ljava/lang/String;

.field public static final ASK_SMS:[Ljava/lang/String;

.field public static final CRITICAL:[Ljava/lang/String;

.field public static final GATE:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 16

    .line 23
    const-string v6, "android.permission.READ_PHONE_STATE"

    const-string v7, "android.permission.READ_PHONE_NUMBERS"

    const-string v0, "android.permission.BLUETOOTH_CONNECT"

    const-string v1, "android.permission.BLUETOOTH_SCAN"

    const-string v2, "android.permission.BLUETOOTH_ADVERTISE"

    const-string v3, "android.permission.ACCESS_FINE_LOCATION"

    const-string v4, "android.permission.ACCESS_COARSE_LOCATION"

    const-string v5, "android.permission.POST_NOTIFICATIONS"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/legacywearable/perm/LwRuntimePerms;->GATE:[Ljava/lang/String;

    .line 37
    const-string v14, "android.permission.READ_MEDIA_AUDIO"

    const-string v15, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v1, "android.permission.READ_CONTACTS"

    const-string v2, "android.permission.WRITE_CONTACTS"

    const-string v3, "android.permission.GET_ACCOUNTS"

    const-string v4, "android.permission.READ_CALL_LOG"

    const-string v5, "android.permission.WRITE_CALL_LOG"

    const-string v6, "android.permission.CALL_PHONE"

    const-string v7, "android.permission.ANSWER_PHONE_CALLS"

    const-string v8, "android.permission.PROCESS_OUTGOING_CALLS"

    const-string v9, "android.permission.READ_CALENDAR"

    const-string v10, "android.permission.WRITE_CALENDAR"

    const-string v11, "android.permission.RECORD_AUDIO"

    const-string v12, "android.permission.READ_MEDIA_IMAGES"

    const-string v13, "android.permission.READ_MEDIA_VIDEO"

    filled-new-array/range {v1 .. v15}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/legacywearable/perm/LwRuntimePerms;->ASK_EXTRA:[Ljava/lang/String;

    .line 62
    const-string v0, "android.permission.READ_SMS"

    const-string v1, "android.permission.RECEIVE_SMS"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/legacywearable/perm/LwRuntimePerms;->ASK_SMS:[Ljava/lang/String;

    .line 68
    sget-object v0, Lcom/legacywearable/perm/LwRuntimePerms;->GATE:[Ljava/lang/String;

    sget-object v1, Lcom/legacywearable/perm/LwRuntimePerms;->ASK_EXTRA:[Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/legacywearable/perm/LwRuntimePerms;->concat([Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/legacywearable/perm/LwRuntimePerms;->CRITICAL:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static appliesToPackage(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 8

    .line 133
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0x21

    const/4 v2, 0x0

    if-eqz v0, :cond_10

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge v0, v1, :cond_10

    .line 134
    return v2

    .line 136
    :cond_10
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-ge v0, v3, :cond_1f

    const-string v0, "android.permission.BLUETOOTH_"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 137
    return v2

    .line 139
    :cond_1f
    const-string v0, "android.permission.READ_MEDIA_"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge v0, v1, :cond_2c

    .line 140
    return v2

    .line 142
    :cond_2c
    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_39

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v1, :cond_39

    .line 143
    return v2

    .line 145
    :cond_39
    const-string v0, "com.legacywearable.gearoplugin"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_43

    .line 146
    return v1

    .line 149
    :cond_43
    const-string v0, "SMS"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4c

    return v2

    .line 150
    :cond_4c
    sget-object v0, Lcom/legacywearable/perm/LwRuntimePerms;->ASK_EXTRA:[Ljava/lang/String;

    array-length v3, v0

    move v4, v2

    :goto_50
    if-ge v4, v3, :cond_5e

    aget-object v5, v0, v4

    .line 151
    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5b

    return v2

    .line 150
    :cond_5b
    add-int/lit8 v4, v4, 0x1

    goto :goto_50

    .line 154
    :cond_5e
    const-string v0, "com.legacywearable.accessory"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6f

    const-string p0, "PHONE"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_6f

    .line 155
    return v2

    .line 157
    :cond_6f
    return v1
.end method

.method private static concat([Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;
    .registers 5

    .line 71
    array-length v0, p0

    array-length v1, p1

    add-int/2addr v0, v1

    new-array v0, v0, [Ljava/lang/String;

    .line 72
    array-length v1, p0

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 73
    array-length p0, p0

    array-length v1, p1

    invoke-static {p1, v2, v0, p0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 74
    return-object v0
.end method

.method private static declaredDangerous(Landroid/content/Context;)Ljava/util/HashSet;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 162
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/legacywearable/perm/LwRuntimePerms;->declaredFor(Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/util/HashSet;

    move-result-object p0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c} :catch_d

    return-object p0

    .line 163
    :catch_d
    move-exception p0

    .line 164
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    return-object p0
.end method

.method private static declaredFor(Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/util/HashSet;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/PackageManager;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 169
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 171
    const/16 v1, 0x1000

    :try_start_7
    invoke-virtual {p0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    .line 173
    if-eqz p0, :cond_1e

    .line 174
    array-length p1, p0

    const/4 v1, 0x0

    :goto_11
    if-ge v1, p1, :cond_1e

    aget-object v2, p0, v1

    .line 175
    if-eqz v2, :cond_1a

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_1a} :catch_1d

    .line 174
    :cond_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 178
    :catch_1d
    move-exception p0

    :cond_1e
    nop

    .line 179
    return-object v0
.end method

.method public static hasCritical(Landroid/content/Context;)Z
    .registers 2

    .line 79
    sget-object v0, Lcom/legacywearable/perm/LwRuntimePerms;->GATE:[Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/legacywearable/perm/LwRuntimePerms;->missing(Landroid/content/Context;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public static missing(Landroid/content/Context;[Ljava/lang/String;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 116
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 117
    if-eqz p0, :cond_3c

    if-nez p1, :cond_a

    goto :goto_3c

    .line 118
    :cond_a
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 119
    invoke-static {p0}, Lcom/legacywearable/perm/LwRuntimePerms;->declaredDangerous(Landroid/content/Context;)Ljava/util/HashSet;

    move-result-object v2

    .line 120
    array-length v3, p1

    const/4 v4, 0x0

    :goto_14
    if-ge v4, v3, :cond_3b

    aget-object v5, p1, v4

    .line 121
    if-nez v5, :cond_1b

    goto :goto_38

    .line 122
    :cond_1b
    invoke-static {v1, v5}, Lcom/legacywearable/perm/LwRuntimePerms;->appliesToPackage(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_22

    goto :goto_38

    .line 123
    :cond_22
    invoke-virtual {v2}, Ljava/util/HashSet;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2f

    invoke-virtual {v2, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2f

    goto :goto_38

    .line 124
    :cond_2f
    invoke-virtual {p0, v5}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v6

    if-eqz v6, :cond_38

    .line 125
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 120
    :cond_38
    :goto_38
    add-int/lit8 v4, v4, 0x1

    goto :goto_14

    .line 128
    :cond_3b
    return-object v0

    .line 117
    :cond_3c
    :goto_3c
    return-object v0
.end method

.method public static missingAsk(Landroid/content/Context;)Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 84
    sget-object v0, Lcom/legacywearable/perm/LwRuntimePerms;->CRITICAL:[Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/legacywearable/perm/LwRuntimePerms;->missing(Landroid/content/Context;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static missingSms(Landroid/content/Context;)Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 89
    sget-object v0, Lcom/legacywearable/perm/LwRuntimePerms;->ASK_SMS:[Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/legacywearable/perm/LwRuntimePerms;->missing(Landroid/content/Context;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static packageHasCritical(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 9

    .line 97
    const/4 v0, 0x0

    if-eqz p0, :cond_3c

    if-nez p1, :cond_6

    goto :goto_3c

    .line 98
    :cond_6
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 99
    invoke-static {p0, p1}, Lcom/legacywearable/perm/LwRuntimePerms;->declaredFor(Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/util/HashSet;

    move-result-object v1

    .line 100
    sget-object v2, Lcom/legacywearable/perm/LwRuntimePerms;->GATE:[Ljava/lang/String;

    array-length v3, v2

    move v4, v0

    :goto_12
    if-ge v4, v3, :cond_3a

    aget-object v5, v2, v4

    .line 101
    if-nez v5, :cond_19

    goto :goto_35

    .line 102
    :cond_19
    invoke-static {p1, v5}, Lcom/legacywearable/perm/LwRuntimePerms;->appliesToPackage(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_20

    goto :goto_35

    .line 103
    :cond_20
    invoke-virtual {v1}, Ljava/util/HashSet;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2d

    invoke-virtual {v1, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2d

    goto :goto_35

    .line 105
    :cond_2d
    :try_start_2d
    invoke-virtual {p0, v5, p1}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I

    move-result v5
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_31} :catch_38

    if-eqz v5, :cond_34

    .line 106
    return v0

    .line 110
    :cond_34
    nop

    .line 100
    :goto_35
    add-int/lit8 v4, v4, 0x1

    goto :goto_12

    .line 108
    :catch_38
    move-exception p0

    .line 109
    return v0

    .line 112
    :cond_3a
    const/4 p0, 0x1

    return p0

    .line 97
    :cond_3c
    :goto_3c
    return v0
.end method
