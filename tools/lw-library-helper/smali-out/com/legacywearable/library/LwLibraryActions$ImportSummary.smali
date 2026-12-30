.class public final Lcom/legacywearable/library/LwLibraryActions$ImportSummary;
.super Ljava/lang/Object;
.source "LwLibraryActions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/legacywearable/library/LwLibraryActions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ImportSummary"
.end annotation


# instance fields
.field public fail:I

.field public lastError:Ljava/lang/String;

.field public ok:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 154
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 157
    const-string v0, ""

    iput-object v0, p0, Lcom/legacywearable/library/LwLibraryActions$ImportSummary;->lastError:Ljava/lang/String;

    return-void
.end method
