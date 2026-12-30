.class public final Lcom/samsung/android/gearoplugin/localstore/LocalStorePaths;
.super Ljava/lang/Object;
.source "LocalStorePaths.java"


# static fields
.field public static final DIR_PACKAGES:Ljava/lang/String; = "packages"

.field public static final DIR_PREVIEWS:Ljava/lang/String; = "previews"

.field public static final DIR_ROOT:Ljava/lang/String; = "local_store"

.field public static final INDEX_FILE:Ljava/lang/String; = "index.json"

.field public static final MAX_PACKAGE_BYTES:J = 0x5000000L

.field public static final SCHEMA_VERSION:I = 0x1


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    return-void
.end method

.method public static ensureDirs(Landroid/content/Context;)V
    .registers 2

    .line 49
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStorePaths;->packagesDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 50
    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStorePaths;->previewsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 51
    return-void
.end method

.method public static indexFile(Landroid/content/Context;)Ljava/io/File;
    .registers 3

    .line 45
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStorePaths;->root(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    const-string v1, "index.json"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static packagesDir(Landroid/content/Context;)Ljava/io/File;
    .registers 3

    .line 37
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStorePaths;->root(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    const-string v1, "packages"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static previewsDir(Landroid/content/Context;)Ljava/io/File;
    .registers 3

    .line 41
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/samsung/android/gearoplugin/localstore/LocalStorePaths;->root(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    const-string v1, "previews"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static root(Landroid/content/Context;)Ljava/io/File;
    .registers 3

    .line 33
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "local_store"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method
