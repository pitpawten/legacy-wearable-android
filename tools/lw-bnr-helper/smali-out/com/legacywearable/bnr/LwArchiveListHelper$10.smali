.class Lcom/legacywearable/bnr/LwArchiveListHelper$10;
.super Landroid/os/AsyncTask;
.source "LwArchiveListHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/bnr/LwArchiveListHelper;->runRestore(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$archive:Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$progress:Landroid/app/ProgressDialog;

.field final synthetic val$root:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;Landroid/app/ProgressDialog;Landroid/view/View;)V
    .registers 5

    .line 381
    iput-object p1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$10;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$10;->val$archive:Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    iput-object p3, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$10;->val$progress:Landroid/app/ProgressDialog;

    iput-object p4, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$10;->val$root:Landroid/view/View;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 381
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper$10;->doInBackground([Ljava/lang/Void;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/String;
    .registers 3

    .line 383
    iget-object p1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$10;->val$context:Landroid/content/Context;

    iget-object v0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$10;->val$archive:Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    iget-object v0, v0, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->dir:Ljava/io/File;

    invoke-static {p1, v0}, Lcom/legacywearable/bnr/LwArchivePacker;->seedForRestore(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    .line 384
    if-eqz p1, :cond_d

    .line 385
    return-object p1

    .line 388
    :cond_d
    :try_start_d
    iget-object p1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$10;->val$context:Landroid/content/Context;

    invoke-static {p1}, Lcom/legacywearable/bnr/LwArchivePacker;->startSystemRestore(Landroid/content/Context;)V

    .line 391
    iget-object p1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$10;->val$context:Landroid/content/Context;

    invoke-static {p1}, Lcom/legacywearable/bnr/LwArchivePacker;->applyLayoutToWatch(Landroid/content/Context;)V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_17} :catch_19

    .line 392
    const/4 p1, 0x0

    return-object p1

    .line 393
    :catch_19
    move-exception p1

    .line 394
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 2

    .line 381
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper$10;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .registers 5

    .line 400
    :try_start_0
    iget-object v0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$10;->val$progress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    .line 402
    goto :goto_7

    .line 401
    :catch_6
    move-exception v0

    .line 403
    :goto_7
    if-eqz p1, :cond_27

    .line 404
    iget-object v0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$10;->val$context:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Couldn\'t restore: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 405
    return-void

    .line 407
    :cond_27
    iget-object p1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$10;->val$root:Landroid/view/View;

    iget-object v0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$10;->val$context:Landroid/content/Context;

    const-string v1, "tv_restore_time"

    # invokes: Lcom/legacywearable/bnr/LwArchiveListHelper;->id(Landroid/content/Context;Ljava/lang/String;)I
    invoke-static {v0, v1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->access$600(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 408
    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_50

    .line 409
    check-cast p1, Landroid/widget/TextView;

    .line 410
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    .line 409
    const/4 v1, 0x3

    invoke-static {v1, v1, v0}, Ljava/text/DateFormat;->getDateTimeInstance(IILjava/util/Locale;)Ljava/text/DateFormat;

    move-result-object v0

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    .line 410
    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 409
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 412
    :cond_50
    iget-object p1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$10;->val$context:Landroid/content/Context;

    const-string v0, "Restore in progress\u2026"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 413
    iget-object p1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$10;->val$context:Landroid/content/Context;

    iget-object v0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$10;->val$root:Landroid/view/View;

    iget-object v1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$10;->val$archive:Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    # invokes: Lcom/legacywearable/bnr/LwArchiveListHelper;->watchRestoreFinish(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V
    invoke-static {p1, v0, v1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->access$1100(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V

    .line 414
    return-void
.end method
