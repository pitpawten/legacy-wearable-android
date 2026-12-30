.class public final Lcom/legacywearable/bnr/LwArchivePacker$Result;
.super Ljava/lang/Object;
.source "LwArchivePacker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/legacywearable/bnr/LwArchivePacker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Result"
.end annotation


# instance fields
.field public final archiveDir:Ljava/io/File;

.field public final error:Ljava/lang/String;

.field public final requiredOk:Z

.field public final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/io/File;ZLjava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, Lcom/legacywearable/bnr/LwArchivePacker$Result;->archiveDir:Ljava/io/File;

    .line 56
    iput-boolean p2, p0, Lcom/legacywearable/bnr/LwArchivePacker$Result;->requiredOk:Z

    .line 57
    iput-object p3, p0, Lcom/legacywearable/bnr/LwArchivePacker$Result;->title:Ljava/lang/String;

    .line 58
    iput-object p4, p0, Lcom/legacywearable/bnr/LwArchivePacker$Result;->error:Ljava/lang/String;

    .line 59
    return-void
.end method
