.class Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$1;
.super Ljava/lang/Object;
.source "LwPhoneCallStatusHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->decorate(Landroid/content/Context;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .line 78
    invoke-static {}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->refresh()V

    return-void
.end method
