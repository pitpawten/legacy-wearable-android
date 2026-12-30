.class Lcom/legacywearable/perm/LwPermsActivity$2;
.super Ljava/lang/Object;
.source "LwPermsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/perm/LwPermsActivity;->buildUi()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/legacywearable/perm/LwPermsActivity;


# direct methods
.method constructor <init>(Lcom/legacywearable/perm/LwPermsActivity;)V
    .registers 2

    .line 130
    iput-object p1, p0, Lcom/legacywearable/perm/LwPermsActivity$2;->this$0:Lcom/legacywearable/perm/LwPermsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 131
    iget-object p1, p0, Lcom/legacywearable/perm/LwPermsActivity$2;->this$0:Lcom/legacywearable/perm/LwPermsActivity;

    # invokes: Lcom/legacywearable/perm/LwPermsActivity;->openAppSettings()V
    invoke-static {p1}, Lcom/legacywearable/perm/LwPermsActivity;->access$100(Lcom/legacywearable/perm/LwPermsActivity;)V

    return-void
.end method
