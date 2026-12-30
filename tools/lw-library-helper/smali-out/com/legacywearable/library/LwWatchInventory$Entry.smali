.class public final Lcom/legacywearable/library/LwWatchInventory$Entry;
.super Ljava/lang/Object;
.source "LwWatchInventory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/legacywearable/library/LwWatchInventory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Entry"
.end annotation


# instance fields
.field public final id:Ljava/lang/String;

.field public final kind:Ljava/lang/String;

.field public final name:Ljava/lang/String;

.field public final preload:Z

.field public final removable:Z


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V
    .registers 7

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput-object p1, p0, Lcom/legacywearable/library/LwWatchInventory$Entry;->id:Ljava/lang/String;

    .line 57
    if-eqz p2, :cond_f

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_e

    goto :goto_f

    :cond_e
    move-object p1, p2

    :cond_f
    :goto_f
    iput-object p1, p0, Lcom/legacywearable/library/LwWatchInventory$Entry;->name:Ljava/lang/String;

    .line 58
    iput-object p3, p0, Lcom/legacywearable/library/LwWatchInventory$Entry;->kind:Ljava/lang/String;

    .line 59
    iput-boolean p4, p0, Lcom/legacywearable/library/LwWatchInventory$Entry;->preload:Z

    .line 60
    iput-boolean p5, p0, Lcom/legacywearable/library/LwWatchInventory$Entry;->removable:Z

    .line 61
    return-void
.end method
