.class public final Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;
.super Ljava/lang/Object;
.source "LocalPackageRecord.java"


# static fields
.field public static final STATUS_FAILED:Ljava/lang/String; = "failed"

.field public static final STATUS_NONE:Ljava/lang/String; = "none"

.field public static final STATUS_PENDING:Ljava/lang/String; = "pending"

.field public static final STATUS_SUCCESS:Ljava/lang/String; = "success"

.field public static final TYPE_APP:Ljava/lang/String; = "app"

.field public static final TYPE_UNKNOWN:Ljava/lang/String; = "unknown"

.field public static final TYPE_WATCHFACE:Ljava/lang/String; = "watchface"


# instance fields
.field public addedAt:J

.field public apiVersion:Ljava/lang/String;

.field public compatWarning:Ljava/lang/String;

.field public fileName:Ljava/lang/String;

.field public iconPath:Ljava/lang/String;

.field public id:Ljava/lang/String;

.field public lastInstallError:Ljava/lang/String;

.field public lastInstallStatus:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public previewFile:Ljava/lang/String;

.field public sizeBytes:J

.field public sourceFormat:Ljava/lang/String;

.field public type:Ljava/lang/String;

.field public version:Ljava/lang/String;

.field public watchfaceHint:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    const-string v0, ""

    iput-object v0, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    .line 22
    iput-object v0, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->name:Ljava/lang/String;

    .line 23
    iput-object v0, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->version:Ljava/lang/String;

    .line 24
    const-string v1, "unknown"

    iput-object v1, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->type:Ljava/lang/String;

    .line 25
    iput-object v0, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->fileName:Ljava/lang/String;

    .line 26
    iput-object v0, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->previewFile:Ljava/lang/String;

    .line 28
    const-string v1, "none"

    iput-object v1, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->lastInstallStatus:Ljava/lang/String;

    .line 29
    iput-object v0, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->lastInstallError:Ljava/lang/String;

    .line 31
    iput-object v0, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->apiVersion:Ljava/lang/String;

    .line 32
    iput-object v0, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->sourceFormat:Ljava/lang/String;

    .line 34
    iput-object v0, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->compatWarning:Ljava/lang/String;

    .line 37
    iput-object v0, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->iconPath:Ljava/lang/String;

    return-void
.end method

.method public static fromJson(Lorg/json/JSONObject;)Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;
    .registers 8

    .line 60
    new-instance v0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    invoke-direct {v0}, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;-><init>()V

    .line 61
    const-string v1, "id"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    .line 62
    const-string v1, "name"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->name:Ljava/lang/String;

    .line 63
    const-string v1, "version"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->version:Ljava/lang/String;

    .line 64
    const-string v1, "type"

    const-string v3, "unknown"

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->type:Ljava/lang/String;

    .line 65
    const-string v1, "fileName"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->fileName:Ljava/lang/String;

    .line 66
    const-string v1, "previewFile"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->previewFile:Ljava/lang/String;

    .line 67
    const-string v1, "addedAt"

    const-wide/16 v3, 0x0

    invoke-virtual {p0, v1, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    iput-wide v5, v0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->addedAt:J

    .line 68
    const-string v1, "lastInstallStatus"

    const-string v5, "none"

    invoke-virtual {p0, v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->lastInstallStatus:Ljava/lang/String;

    .line 69
    const-string v1, "lastInstallError"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->lastInstallError:Ljava/lang/String;

    .line 70
    const-string v1, "sizeBytes"

    invoke-virtual {p0, v1, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, v0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->sizeBytes:J

    .line 71
    const-string v1, "apiVersion"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->apiVersion:Ljava/lang/String;

    .line 72
    const-string v1, "sourceFormat"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->sourceFormat:Ljava/lang/String;

    .line 73
    const-string v1, "compatWarning"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->compatWarning:Ljava/lang/String;

    .line 74
    return-object v0
.end method


# virtual methods
.method public toJson()Lorg/json/JSONObject;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 42
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 43
    const-string v1, "id"

    iget-object v2, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 44
    const-string v1, "name"

    iget-object v2, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->name:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 45
    const-string v1, "version"

    iget-object v2, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->version:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 46
    const-string v1, "type"

    iget-object v2, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->type:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 47
    const-string v1, "fileName"

    iget-object v2, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->fileName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 48
    const-string v1, "previewFile"

    iget-object v2, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->previewFile:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 49
    const-string v1, "addedAt"

    iget-wide v2, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->addedAt:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 50
    const-string v1, "lastInstallStatus"

    iget-object v2, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->lastInstallStatus:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 51
    const-string v1, "lastInstallError"

    iget-object v2, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->lastInstallError:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 52
    const-string v1, "sizeBytes"

    iget-wide v2, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->sizeBytes:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 53
    const-string v1, "apiVersion"

    iget-object v2, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->apiVersion:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 54
    const-string v1, "sourceFormat"

    iget-object v2, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->sourceFormat:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 55
    const-string v1, "compatWarning"

    iget-object v2, p0, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->compatWarning:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 56
    return-object v0
.end method
