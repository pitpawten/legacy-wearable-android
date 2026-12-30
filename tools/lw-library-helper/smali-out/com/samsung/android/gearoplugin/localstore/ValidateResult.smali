.class public final Lcom/samsung/android/gearoplugin/localstore/ValidateResult;
.super Ljava/lang/Object;
.source "ValidateResult.java"


# instance fields
.field public final error:Ljava/lang/String;

.field public final ok:Z

.field public record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;


# direct methods
.method private constructor <init>(ZLjava/lang/String;Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;)V
    .registers 4

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput-boolean p1, p0, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->ok:Z

    .line 11
    if-nez p2, :cond_9

    const-string p2, ""

    :cond_9
    iput-object p2, p0, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->error:Ljava/lang/String;

    .line 12
    iput-object p3, p0, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;->record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    .line 13
    return-void
.end method

.method public static fail(Ljava/lang/String;)Lcom/samsung/android/gearoplugin/localstore/ValidateResult;
    .registers 4

    .line 16
    new-instance v0, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;-><init>(ZLjava/lang/String;Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;)V

    return-object v0
.end method

.method public static ok(Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;)Lcom/samsung/android/gearoplugin/localstore/ValidateResult;
    .registers 4

    .line 20
    new-instance v0, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;

    const/4 v1, 0x1

    const-string v2, ""

    invoke-direct {v0, v1, v2, p0}, Lcom/samsung/android/gearoplugin/localstore/ValidateResult;-><init>(ZLjava/lang/String;Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;)V

    return-object v0
.end method
