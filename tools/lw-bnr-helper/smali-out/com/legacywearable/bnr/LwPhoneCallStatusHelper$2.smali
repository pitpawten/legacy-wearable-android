.class Lcom/legacywearable/bnr/LwPhoneCallStatusHelper$2;
.super Ljava/lang/Object;
.source "LwPhoneCallStatusHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 94
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    # invokes: Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->confirmAndEnable(Landroid/content/Context;)V
    invoke-static {p1}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->access$000(Landroid/content/Context;)V

    .line 95
    return-void
.end method
