.class final Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;
.super Ljava/lang/Object;
.source "LwArchiveListHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/legacywearable/bnr/LwArchiveListHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Archive"
.end annotation


# instance fields
.field bytes:J

.field createdAtMs:J

.field dir:Ljava/io/File;

.field model:Ljava/lang/String;

.field packageCount:I

.field requiredOk:Z

.field title:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 991
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/legacywearable/bnr/LwArchiveListHelper$1;)V
    .registers 2

    .line 991
    invoke-direct {p0}, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;-><init>()V

    return-void
.end method
