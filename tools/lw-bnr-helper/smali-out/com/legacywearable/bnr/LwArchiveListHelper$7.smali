.class Lcom/legacywearable/bnr/LwArchiveListHelper$7;
.super Landroid/os/AsyncTask;
.source "LwArchiveListHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/bnr/LwArchiveListHelper;->runBackup(Landroid/content/Context;Landroid/view/View;)V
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
        "Lcom/legacywearable/bnr/LwArchivePacker$Result;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$progress:Landroid/app/ProgressDialog;

.field final synthetic val$root:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/app/ProgressDialog;Landroid/view/View;)V
    .registers 4

    .line 280
    iput-object p1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$7;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$7;->val$progress:Landroid/app/ProgressDialog;

    iput-object p3, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$7;->val$root:Landroid/view/View;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Lcom/legacywearable/bnr/LwArchivePacker$Result;
    .registers 2

    .line 282
    iget-object p1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$7;->val$context:Landroid/content/Context;

    invoke-static {p1}, Lcom/legacywearable/bnr/LwArchivePacker;->pack(Landroid/content/Context;)Lcom/legacywearable/bnr/LwArchivePacker$Result;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 280
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper$7;->doInBackground([Ljava/lang/Void;)Lcom/legacywearable/bnr/LwArchivePacker$Result;

    move-result-object p1

    return-object p1
.end method

.method protected onPostExecute(Lcom/legacywearable/bnr/LwArchivePacker$Result;)V
    .registers 7

    .line 287
    :try_start_0
    iget-object v0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$7;->val$progress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    .line 289
    goto :goto_7

    .line 288
    :catch_6
    move-exception v0

    .line 290
    :goto_7
    const/4 v0, 0x1

    if-eqz p1, :cond_74

    iget-object v1, p1, Lcom/legacywearable/bnr/LwArchivePacker$Result;->archiveDir:Ljava/io/File;

    if-nez v1, :cond_f

    goto :goto_74

    .line 296
    :cond_f
    iget-boolean v1, p1, Lcom/legacywearable/bnr/LwArchivePacker$Result;->requiredOk:Z

    if-nez v1, :cond_1f

    .line 297
    iget-object v1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$7;->val$context:Landroid/content/Context;

    const-string v2, "Backup saved, but some watch layout files were missing. Check the watch connection and try again if restore looks incomplete."

    invoke-static {v1, v2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 299
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_2b

    .line 301
    :cond_1f
    iget-object v0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$7;->val$context:Landroid/content/Context;

    const-string v1, "Backup saved on this phone"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 304
    :goto_2b
    iget-object v0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$7;->val$root:Landroid/view/View;

    iget-object v1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$7;->val$context:Landroid/content/Context;

    const-string v2, "tv_backup_time"

    # invokes: Lcom/legacywearable/bnr/LwArchiveListHelper;->id(Landroid/content/Context;Ljava/lang/String;)I
    invoke-static {v1, v2}, Lcom/legacywearable/bnr/LwArchiveListHelper;->access$600(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 305
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_54

    .line 306
    check-cast v0, Landroid/widget/TextView;

    .line 307
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    .line 306
    const/4 v2, 0x3

    invoke-static {v2, v2, v1}, Ljava/text/DateFormat;->getDateTimeInstance(IILjava/util/Locale;)Ljava/text/DateFormat;

    move-result-object v1

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    .line 307
    invoke-virtual {v1, v2}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    .line 306
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 309
    :cond_54
    # getter for: Lcom/legacywearable/bnr/LwArchiveListHelper;->SELECTED:Ljava/util/Set;
    invoke-static {}, Lcom/legacywearable/bnr/LwArchiveListHelper;->access$700()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 310
    iget-object v0, p1, Lcom/legacywearable/bnr/LwArchivePacker$Result;->archiveDir:Ljava/io/File;

    if-eqz v0, :cond_6c

    .line 311
    # getter for: Lcom/legacywearable/bnr/LwArchiveListHelper;->SELECTED:Ljava/util/Set;
    invoke-static {}, Lcom/legacywearable/bnr/LwArchiveListHelper;->access$700()Ljava/util/Set;

    move-result-object v0

    iget-object p1, p1, Lcom/legacywearable/bnr/LwArchivePacker$Result;->archiveDir:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 313
    :cond_6c
    iget-object p1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$7;->val$context:Landroid/content/Context;

    iget-object v0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$7;->val$root:Landroid/view/View;

    # invokes: Lcom/legacywearable/bnr/LwArchiveListHelper;->refreshList(Landroid/content/Context;Landroid/view/View;)V
    invoke-static {p1, v0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->access$800(Landroid/content/Context;Landroid/view/View;)V

    .line 314
    return-void

    .line 291
    :cond_74
    :goto_74
    iget-object v1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$7;->val$context:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Backup failed"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 292
    if-eqz p1, :cond_9d

    iget-object v3, p1, Lcom/legacywearable/bnr/LwArchivePacker$Result;->error:Ljava/lang/String;

    if-eqz v3, :cond_9d

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object p1, p1, Lcom/legacywearable/bnr/LwArchivePacker$Result;->error:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_9f

    :cond_9d
    const-string p1, ""

    :goto_9f
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 291
    invoke-static {v1, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 293
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 294
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 2

    .line 280
    check-cast p1, Lcom/legacywearable/bnr/LwArchivePacker$Result;

    invoke-virtual {p0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper$7;->onPostExecute(Lcom/legacywearable/bnr/LwArchivePacker$Result;)V

    return-void
.end method
