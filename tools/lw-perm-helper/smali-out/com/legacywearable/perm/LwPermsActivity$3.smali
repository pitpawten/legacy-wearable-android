.class Lcom/legacywearable/perm/LwPermsActivity$3;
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

    .line 144
    iput-object p1, p0, Lcom/legacywearable/perm/LwPermsActivity$3;->this$0:Lcom/legacywearable/perm/LwPermsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 146
    iget-object p1, p0, Lcom/legacywearable/perm/LwPermsActivity$3;->this$0:Lcom/legacywearable/perm/LwPermsActivity;

    # invokes: Lcom/legacywearable/perm/LwPermsActivity;->returnToCaller()Z
    invoke-static {p1}, Lcom/legacywearable/perm/LwPermsActivity;->access$200(Lcom/legacywearable/perm/LwPermsActivity;)Z

    move-result p1

    if-eqz p1, :cond_14

    .line 148
    iget-object p1, p0, Lcom/legacywearable/perm/LwPermsActivity$3;->this$0:Lcom/legacywearable/perm/LwPermsActivity;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/legacywearable/perm/LwPermsActivity;->setResult(I)V

    .line 149
    iget-object p1, p0, Lcom/legacywearable/perm/LwPermsActivity$3;->this$0:Lcom/legacywearable/perm/LwPermsActivity;

    invoke-virtual {p1}, Lcom/legacywearable/perm/LwPermsActivity;->finish()V

    .line 150
    return-void

    .line 152
    :cond_14
    iget-object p1, p0, Lcom/legacywearable/perm/LwPermsActivity$3;->this$0:Lcom/legacywearable/perm/LwPermsActivity;

    const-string v0, "Permissions are required before pairing can finish."

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 154
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 155
    iget-object p1, p0, Lcom/legacywearable/perm/LwPermsActivity$3;->this$0:Lcom/legacywearable/perm/LwPermsActivity;

    invoke-virtual {p1}, Lcom/legacywearable/perm/LwPermsActivity;->finish()V

    .line 156
    return-void
.end method
