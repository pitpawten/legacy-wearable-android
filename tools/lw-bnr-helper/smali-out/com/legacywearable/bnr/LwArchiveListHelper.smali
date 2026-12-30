.class public final Lcom/legacywearable/bnr/LwArchiveListHelper;
.super Ljava/lang/Object;
.source "LwArchiveListHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;
    }
.end annotation


# static fields
.field private static final ACTION_RESTORE_COMPLETE:Ljava/lang/String; = "com.samsung.android.hostmanager.SYSTEM_RESTORE_COMPLETE"

.field private static final ACTION_WATCH_RESTORE:Ljava/lang/String; = "android.intent.watchmanager.action.RESTORE"

.field private static final FILE_PROVIDER_AUTH:Ljava/lang/String; = "com.legacywearable.gearoplugin.fileprovider"

.field private static final HM_BROADCAST_PERM:Ljava/lang/String; = "com.legacywearable.android.hostmanager.permission.ACCESS_UNIFIED_HOST_MANAGER"

.field private static final MSG_RESTORE_COMPLETE:I = 0x1003

.field private static final ROOT_DIR:Ljava/lang/String; = "lw-backup"

.field private static final SELECTED:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "LwArchiveListHelper"

.field private static volatile sRestoreFinishShown:Z

.field private static sRestoreListenerHandler:Landroid/os/Handler;

.field private static sRestoreReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 64
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/legacywearable/bnr/LwArchiveListHelper;->SELECTED:Ljava/util/Set;

    .line 65
    const/4 v0, 0x0

    sput-boolean v0, Lcom/legacywearable/bnr/LwArchiveListHelper;->sRestoreFinishShown:Z

    .line 66
    const/4 v0, 0x0

    sput-object v0, Lcom/legacywearable/bnr/LwArchiveListHelper;->sRestoreReceiver:Landroid/content/BroadcastReceiver;

    .line 67
    sput-object v0, Lcom/legacywearable/bnr/LwArchiveListHelper;->sRestoreListenerHandler:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Landroid/view/View;)V
    .registers 2

    .line 51
    invoke-static {p0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->confirmAndBackup(Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$100(Landroid/content/Context;Landroid/view/View;)V
    .registers 2

    .line 51
    invoke-static {p0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->beginRestoreFromTop(Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$1000(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V
    .registers 3

    .line 51
    invoke-static {p0, p1, p2}, Lcom/legacywearable/bnr/LwArchiveListHelper;->runRestore(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V

    return-void
.end method

.method static synthetic access$1100(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V
    .registers 3

    .line 51
    invoke-static {p0, p1, p2}, Lcom/legacywearable/bnr/LwArchiveListHelper;->watchRestoreFinish(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V

    return-void
.end method

.method static synthetic access$1200(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;Ljava/lang/String;)V
    .registers 4

    .line 51
    invoke-static {p0, p1, p2, p3}, Lcom/legacywearable/bnr/LwArchiveListHelper;->onRestoreSignal(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1300(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V
    .registers 3

    .line 51
    invoke-static {p0, p1, p2}, Lcom/legacywearable/bnr/LwArchiveListHelper;->finishRestoreUi(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V

    return-void
.end method

.method static synthetic access$1400(Landroid/content/Context;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V
    .registers 2

    .line 51
    invoke-static {p0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->shareArchive(Landroid/content/Context;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V

    return-void
.end method

.method static synthetic access$1500(Ljava/io/File;)V
    .registers 1

    .line 51
    invoke-static {p0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->deleteRecursive(Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$1700(Landroid/content/Context;)Ljava/util/List;
    .registers 1

    .line 51
    invoke-static {p0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->scan(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1800(Landroid/content/Context;Landroid/view/View;Ljava/util/List;)V
    .registers 3

    .line 51
    invoke-static {p0, p1, p2}, Lcom/legacywearable/bnr/LwArchiveListHelper;->updateActionBar(Landroid/content/Context;Landroid/view/View;Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$200(Landroid/content/Context;Landroid/view/View;)V
    .registers 2

    .line 51
    invoke-static {p0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->beginRestoreFromSelection(Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$300(Landroid/content/Context;Landroid/view/View;)V
    .registers 2

    .line 51
    invoke-static {p0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->shareSelected(Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$400(Landroid/content/Context;Landroid/view/View;)V
    .registers 2

    .line 51
    invoke-static {p0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->confirmDeleteSelected(Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$500(Landroid/content/Context;Landroid/view/View;)V
    .registers 2

    .line 51
    invoke-static {p0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->runBackup(Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$600(Landroid/content/Context;Ljava/lang/String;)I
    .registers 2

    .line 51
    invoke-static {p0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$700()Ljava/util/Set;
    .registers 1

    .line 51
    sget-object v0, Lcom/legacywearable/bnr/LwArchiveListHelper;->SELECTED:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$800(Landroid/content/Context;Landroid/view/View;)V
    .registers 2

    .line 51
    invoke-static {p0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->refreshList(Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$900(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V
    .registers 3

    .line 51
    invoke-static {p0, p1, p2}, Lcom/legacywearable/bnr/LwArchiveListHelper;->confirmRestore(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V

    return-void
.end method

.method private static beginRestoreFromSelection(Landroid/content/Context;Landroid/view/View;)V
    .registers 6

    .line 339
    invoke-static {p0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->scan(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->selectedArchives(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 340
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v1, v2, :cond_1a

    .line 341
    const-string p1, "Select one backup to restore"

    invoke-static {p0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 342
    return-void

    .line 344
    :cond_1a
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    invoke-static {p0, p1, v0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->confirmRestore(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V

    .line 345
    return-void
.end method

.method private static beginRestoreFromTop(Landroid/content/Context;Landroid/view/View;)V
    .registers 7

    .line 319
    invoke-static {p0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->scan(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 320
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_15

    .line 321
    const-string p1, "No backups on this phone yet. Create one with Back up to this phone."

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 322
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 323
    return-void

    .line 325
    :cond_15
    invoke-static {v0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->selectedArchives(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 326
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x0

    if-ne v3, v2, :cond_2a

    .line 327
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    invoke-static {p0, p1, v0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->confirmRestore(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V

    .line 328
    return-void

    .line 330
    :cond_2a
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ne v1, v2, :cond_3a

    .line 331
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    invoke-static {p0, p1, v0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->confirmRestore(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V

    .line 332
    return-void

    .line 335
    :cond_3a
    const-string v1, "Restore from this phone"

    invoke-static {p0, p1, v0, v1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->showArchivePicker(Landroid/content/Context;Landroid/view/View;Ljava/util/List;Ljava/lang/String;)V

    .line 336
    return-void
.end method

.method public static bind(Landroid/content/Context;Landroid/view/View;)V
    .registers 2

    .line 72
    if-eqz p0, :cond_c

    if-nez p1, :cond_5

    goto :goto_c

    .line 75
    :cond_5
    invoke-static {p0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->wireTopActions(Landroid/content/Context;Landroid/view/View;)V

    .line 76
    invoke-static {p0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->refreshList(Landroid/content/Context;Landroid/view/View;)V

    .line 77
    return-void

    .line 73
    :cond_c
    :goto_c
    return-void
.end method

.method private static buildRow(Landroid/content/Context;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;Landroid/view/View;)Landroid/view/View;
    .registers 13

    .line 701
    iget-object v0, p1, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->dir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 702
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 703
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 705
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 706
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 707
    const/16 v5, 0x10

    invoke-static {p0, v5}, Lcom/legacywearable/bnr/LwArchiveListHelper;->dp(Landroid/content/Context;I)I

    move-result v5

    .line 708
    const/16 v6, 0xa

    invoke-static {p0, v6}, Lcom/legacywearable/bnr/LwArchiveListHelper;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {p0, v6}, Lcom/legacywearable/bnr/LwArchiveListHelper;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v3, v5, v7, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 709
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 710
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 712
    new-instance v5, Landroid/widget/CheckBox;

    invoke-direct {v5, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 713
    sget-object v6, Lcom/legacywearable/bnr/LwArchiveListHelper;->SELECTED:Ljava/util/Set;

    invoke-interface {v6, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 714
    new-instance v6, Lcom/legacywearable/bnr/LwArchiveListHelper$20;

    invoke-direct {v6, v5, v0, p0, p2}, Lcom/legacywearable/bnr/LwArchiveListHelper$20;-><init>(Landroid/widget/CheckBox;Ljava/lang/String;Landroid/content/Context;Landroid/view/View;)V

    invoke-virtual {v5, v6}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 725
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 726
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 727
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v4, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 729
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 731
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 732
    const/high16 v7, 0x41880000    # 17.0f

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 733
    const/4 v7, -0x1

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 734
    invoke-static {p1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->formatTitle(Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 736
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 737
    const/high16 v9, 0x41500000    # 13.0f

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 738
    const v9, -0x686869

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 739
    invoke-static {p1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->formatSubtitle(Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v8, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 741
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 742
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 744
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 745
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 746
    new-instance p1, Lcom/legacywearable/bnr/LwArchiveListHelper$21;

    invoke-direct {p1, v5, v0, p0, p2}, Lcom/legacywearable/bnr/LwArchiveListHelper$21;-><init>(Landroid/widget/CheckBox;Ljava/lang/String;Landroid/content/Context;Landroid/view/View;)V

    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 758
    new-instance p1, Landroid/view/View;

    invoke-direct {p1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 759
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    .line 760
    invoke-static {p0, v2}, Lcom/legacywearable/bnr/LwArchiveListHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-direct {p2, v7, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 759
    invoke-virtual {p1, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 761
    const p0, 0x33ffffff

    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 763
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 764
    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 765
    return-object v1
.end method

.method private static clearRestoreListener()V
    .registers 8

    .line 548
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "com.samsung.android.gearoplugin.HostManagerInterface"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 549
    const-string v2, "getInstance"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 550
    const-string v4, "setRestoreListener"

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Class;

    const-class v7, Landroid/os/Handler;

    aput-object v7, v6, v3

    invoke-virtual {v1, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v4, v5, [Ljava/lang/Object;

    aput-object v0, v4, v3

    invoke-virtual {v1, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_2a} :catch_2b

    .line 552
    goto :goto_2c

    .line 551
    :catch_2b
    move-exception v1

    .line 553
    :goto_2c
    sput-object v0, Lcom/legacywearable/bnr/LwArchiveListHelper;->sRestoreListenerHandler:Landroid/os/Handler;

    .line 554
    return-void
.end method

.method private static confirmAndBackup(Landroid/content/Context;Landroid/view/View;)V
    .registers 4

    .line 266
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 267
    const-string v1, "Back up to this phone?"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 268
    const-string v1, "This saves a backup of your watch data on this phone. You can restore or share it later."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/legacywearable/bnr/LwArchiveListHelper$6;

    invoke-direct {v1, p0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper$6;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 269
    const-string p0, "Back up"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 274
    const/high16 p1, 0x1040000

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 275
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 276
    return-void
.end method

.method private static confirmDeleteSelected(Landroid/content/Context;Landroid/view/View;)V
    .registers 6

    .line 576
    invoke-static {p0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->scan(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->selectedArchives(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 577
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_f

    .line 578
    return-void

    .line 580
    :cond_f
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_3b

    .line 581
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Delete \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    invoke-static {v2}, Lcom/legacywearable/bnr/LwArchiveListHelper;->formatTitle(Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\" from this phone? This cannot be undone."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_58

    .line 582
    :cond_3b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Delete "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " backups from this phone? This cannot be undone."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 583
    :goto_58
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 584
    const-string v3, "Delete backup?"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 585
    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/legacywearable/bnr/LwArchiveListHelper$18;

    invoke-direct {v2, v0, p0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper$18;-><init>(Ljava/util/List;Landroid/content/Context;Landroid/view/View;)V

    .line 586
    const-string p0, "Delete"

    invoke-virtual {v1, p0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 598
    const/high16 p1, 0x1040000

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 599
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 600
    return-void
.end method

.method private static confirmRestore(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V
    .registers 7

    .line 365
    invoke-static {p2}, Lcom/legacywearable/bnr/LwArchiveListHelper;->formatTitle(Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)Ljava/lang/String;

    move-result-object v0

    .line 366
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 367
    const-string v2, "Restore backup?"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Are you sure you want to restore from \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\"? This will overwrite what is currently on your watch."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 368
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/legacywearable/bnr/LwArchiveListHelper$9;

    invoke-direct {v1, p0, p1, p2}, Lcom/legacywearable/bnr/LwArchiveListHelper$9;-><init>(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V

    .line 370
    const-string p0, "Restore"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 375
    const/high16 p1, 0x1040000

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 376
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 377
    return-void
.end method

.method private static deleteRecursive(Ljava/io/File;)V
    .registers 4

    .line 954
    if-eqz p0, :cond_25

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_25

    .line 957
    :cond_9
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 958
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 959
    if-eqz v0, :cond_21

    .line 960
    const/4 v1, 0x0

    :goto_16
    array-length v2, v0

    if-ge v1, v2, :cond_21

    .line 961
    aget-object v2, v0, v1

    invoke-static {v2}, Lcom/legacywearable/bnr/LwArchiveListHelper;->deleteRecursive(Ljava/io/File;)V

    .line 960
    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    .line 965
    :cond_21
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 966
    return-void

    .line 955
    :cond_25
    :goto_25
    return-void
.end method

.method private static dirSize(Ljava/io/File;)J
    .registers 6

    .line 938
    nop

    .line 939
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 940
    const-wide/16 v0, 0x0

    if-nez p0, :cond_a

    .line 941
    return-wide v0

    .line 943
    :cond_a
    const/4 v2, 0x0

    :goto_b
    array-length v3, p0

    if-ge v2, v3, :cond_30

    .line 944
    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_1e

    .line 945
    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v3

    add-long/2addr v0, v3

    goto :goto_2d

    .line 946
    :cond_1e
    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_2d

    .line 947
    aget-object v3, p0, v2

    invoke-static {v3}, Lcom/legacywearable/bnr/LwArchiveListHelper;->dirSize(Ljava/io/File;)J

    move-result-wide v3

    add-long/2addr v0, v3

    .line 943
    :cond_2d
    :goto_2d
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 950
    :cond_30
    return-wide v0
.end method

.method private static dp(Landroid/content/Context;I)I
    .registers 2

    .line 987
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 988
    int-to-float p1, p1

    mul-float p1, p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static ensureActionBar(Landroid/content/Context;Landroid/view/View;)Landroid/view/View;
    .registers 7

    .line 157
    const-string v0, "lw_archive_actions"

    invoke-static {p0, v0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 158
    if-eqz v1, :cond_d

    .line 159
    return-object v1

    .line 161
    :cond_d
    const-string v1, "lw_archive_list"

    invoke-static {p0, v1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 162
    if-eqz v1, :cond_8c

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/ViewGroup;

    if-nez v2, :cond_22

    goto :goto_8c

    .line 165
    :cond_22
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    .line 166
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 167
    invoke-static {p0, v0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    if-eqz v4, :cond_38

    .line 168
    invoke-static {p0, v0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    goto :goto_3c

    .line 169
    :cond_38
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v4

    .line 167
    :goto_3c
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setId(I)V

    .line 171
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 172
    const/4 v0, 0x0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 173
    const v0, 0x800015

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 174
    const/16 v0, 0xc

    invoke-static {p0, v0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->dp(Landroid/content/Context;I)I

    move-result v0

    .line 175
    invoke-virtual {v3, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 176
    const/16 v0, 0x8

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 178
    new-instance v0, Lcom/legacywearable/bnr/LwArchiveListHelper$3;

    invoke-direct {v0, p0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper$3;-><init>(Landroid/content/Context;Landroid/view/View;)V

    const-string v4, "Restore"

    invoke-static {p0, v4, v0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->makeActionButton(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 183
    new-instance v0, Lcom/legacywearable/bnr/LwArchiveListHelper$4;

    invoke-direct {v0, p0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper$4;-><init>(Landroid/content/Context;Landroid/view/View;)V

    const-string v4, "Share"

    invoke-static {p0, v4, v0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->makeActionButton(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 188
    new-instance v0, Lcom/legacywearable/bnr/LwArchiveListHelper$5;

    invoke-direct {v0, p0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper$5;-><init>(Landroid/content/Context;Landroid/view/View;)V

    const-string p1, "Delete"

    invoke-static {p0, p1, v0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->makeActionButton(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object p0

    invoke-virtual {v3, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 194
    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p0

    .line 195
    invoke-virtual {v2, v3, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 196
    return-object v3

    .line 163
    :cond_8c
    :goto_8c
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findActionBar(Landroid/view/View;)Landroid/view/View;
    .registers 3

    .line 239
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "lw_archive_actions"

    invoke-static {v0, v1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 240
    if-eqz v0, :cond_11

    .line 241
    return-object v0

    .line 243
    :cond_11
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1c

    .line 244
    check-cast p0, Landroid/view/ViewGroup;

    invoke-static {p0, v1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->findByTag(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    return-object p0

    .line 246
    :cond_1c
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findByTag(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;
    .registers 5

    .line 250
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_26

    .line 251
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 252
    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    .line 253
    return-object v1

    .line 255
    :cond_16
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_23

    .line 256
    check-cast v1, Landroid/view/ViewGroup;

    invoke-static {v1, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->findByTag(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 257
    if-eqz v1, :cond_23

    .line 258
    return-object v1

    .line 250
    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 262
    :cond_26
    const/4 p0, 0x0

    return-object p0
.end method

.method private static finishRestoreUi(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V
    .registers 7

    .line 510
    const-string v0, "Restore completed"

    sget-boolean v1, Lcom/legacywearable/bnr/LwArchiveListHelper;->sRestoreFinishShown:Z

    if-eqz v1, :cond_7

    .line 511
    return-void

    .line 513
    :cond_7
    const/4 v1, 0x1

    sput-boolean v1, Lcom/legacywearable/bnr/LwArchiveListHelper;->sRestoreFinishShown:Z

    .line 514
    invoke-static {p0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->unregisterRestoreReceiver(Landroid/content/Context;)V

    .line 515
    invoke-static {}, Lcom/legacywearable/bnr/LwArchiveListHelper;->clearRestoreListener()V

    .line 516
    invoke-static {p2}, Lcom/legacywearable/bnr/LwArchiveListHelper;->formatTitle(Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)Ljava/lang/String;

    move-result-object p2

    .line 517
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 518
    const-string v3, "Restore from \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, "\" finished."

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 519
    const-string p2, "\n\nWatch face order and the active face from this backup were sent to your watch."

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 521
    :try_start_2d
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 522
    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 523
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 524
    const v2, 0x104000a

    const/4 v3, 0x0

    invoke-virtual {p2, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 525
    invoke-virtual {p2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_49} :catch_4a

    .line 528
    goto :goto_52

    .line 526
    :catch_4a
    move-exception p2

    .line 527
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    .line 530
    :goto_52
    :try_start_52
    invoke-static {p0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->bind(Landroid/content/Context;Landroid/view/View;)V
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_52 .. :try_end_55} :catch_56

    .line 532
    goto :goto_57

    .line 531
    :catch_56
    move-exception p0

    .line 533
    :goto_57
    return-void
.end method

.method private static formatSubtitle(Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)Ljava/lang/String;
    .registers 7

    .line 855
    iget-wide v0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->bytes:J

    invoke-static {v0, v1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->humanBytes(J)Ljava/lang/String;

    move-result-object v0

    .line 856
    iget-wide v1, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->createdAtMs:J

    invoke-static {v1, v2}, Lcom/legacywearable/bnr/LwArchiveListHelper;->relativeAge(J)Ljava/lang/String;

    move-result-object v1

    .line 857
    iget v2, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->packageCount:I

    const-string v3, ""

    const-string v4, " \u00b7 "

    if-lez v2, :cond_2e

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v5, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->packageCount:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " pkgs"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_2f

    :cond_2e
    move-object v2, v3

    .line 858
    :goto_2f
    iget-boolean v5, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->requiredOk:Z

    if-eqz v5, :cond_34

    goto :goto_36

    :cond_34
    const-string v3, " \u00b7 incomplete"

    .line 859
    :goto_36
    iget-object v5, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->model:Ljava/lang/String;

    if-eqz v5, :cond_6a

    iget-object v5, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->model:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_6a

    .line 860
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->model:Ljava/lang/String;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 862
    :cond_6a
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static formatTitle(Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)Ljava/lang/String;
    .registers 5

    .line 837
    iget-object v0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->title:Ljava/lang/String;

    if-eqz v0, :cond_48

    iget-object v0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->title:Ljava/lang/String;

    const/16 v1, 0x54

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_48

    .line 838
    iget-object p0, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->title:Ljava/lang/String;

    const/16 v0, 0x20

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 839
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 840
    const/16 v1, 0x13

    if-gez v0, :cond_29

    .line 841
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    goto :goto_2d

    .line 843
    :cond_29
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 845
    :goto_2d
    if-lez v0, :cond_34

    .line 846
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 848
    :cond_34
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " UTC"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 850
    :cond_48
    const/4 v0, 0x3

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {v2, v0, v1}, Ljava/text/DateFormat;->getDateTimeInstance(IILjava/util/Locale;)Ljava/text/DateFormat;

    move-result-object v0

    new-instance v1, Ljava/util/Date;

    iget-wide v2, p0, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->createdAtMs:J

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    .line 851
    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    .line 850
    return-object p0
.end method

.method private static getFileUri(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 786
    const-string v0, "androidx.core.content.FileProvider"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 787
    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/content/Context;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-class v3, Ljava/lang/String;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-class v3, Ljava/io/File;

    const/4 v6, 0x2

    aput-object v3, v2, v6

    const-string v3, "getUriForFile"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 788
    new-array v1, v1, [Ljava/lang/Object;

    aput-object p0, v1, v4

    const-string p0, "com.legacywearable.gearoplugin.fileprovider"

    aput-object p0, v1, v5

    aput-object p1, v1, v6

    const/4 p0, 0x0

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/Uri;

    return-object p0
.end method

.method private static humanBytes(J)Ljava/lang/String;
    .registers 8

    .line 928
    const-wide/16 v0, 0x400

    cmp-long v2, p0, v0

    if-gez v2, :cond_1a

    .line 929
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " B"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 931
    :cond_1a
    const-wide/32 v0, 0x100000

    const/4 v2, 0x0

    const/4 v3, 0x1

    cmp-long v4, p0, v0

    if-gez v4, :cond_38

    .line 932
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v4, 0x4090000000000000L    # 1024.0

    div-double/2addr p0, v4

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    new-array p1, v3, [Ljava/lang/Object;

    aput-object p0, p1, v2

    const-string p0, "%.1f KB"

    invoke-static {v0, p0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 934
    :cond_38
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v4, 0x4130000000000000L    # 1048576.0

    div-double/2addr p0, v4

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    new-array p1, v3, [Ljava/lang/Object;

    aput-object p0, p1, v2

    const-string p0, "%.2f MB"

    invoke-static {v0, p0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static id(Landroid/content/Context;Ljava/lang/String;)I
    .registers 4

    .line 613
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static makeActionButton(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;
    .registers 8

    .line 200
    new-instance v0, Landroid/widget/Button;

    const/4 v1, 0x0

    const v2, 0x101032b

    invoke-direct {v0, p0, v1, v2}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 201
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 202
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 203
    const v2, -0xb03c09

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextColor(I)V

    .line 204
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 206
    const/4 v3, 0x4

    invoke-static {p0, v3}, Lcom/legacywearable/bnr/LwArchiveListHelper;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v3}, Lcom/legacywearable/bnr/LwArchiveListHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v2, v4, v1, p0, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 207
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 209
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 210
    return-object v0
.end method

.method public static onBackupClicked(Landroid/content/Context;Landroid/view/View;)V
    .registers 2

    .line 81
    if-eqz p0, :cond_7

    if-eqz p1, :cond_7

    .line 82
    invoke-static {p0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->confirmAndBackup(Landroid/content/Context;Landroid/view/View;)V

    .line 84
    :cond_7
    return-void
.end method

.method public static onRestoreClicked(Landroid/content/Context;Landroid/view/View;)V
    .registers 2

    .line 87
    if-eqz p0, :cond_7

    if-eqz p1, :cond_7

    .line 88
    invoke-static {p0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->beginRestoreFromTop(Landroid/content/Context;Landroid/view/View;)V

    .line 90
    :cond_7
    return-void
.end method

.method private static onRestoreSignal(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;Ljava/lang/String;)V
    .registers 6

    .line 495
    sget-boolean v0, Lcom/legacywearable/bnr/LwArchiveListHelper;->sRestoreFinishShown:Z

    if-eqz v0, :cond_5

    .line 496
    return-void

    .line 498
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRestoreSignal: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "LwArchiveListHelper"

    invoke-static {v0, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 499
    iget-object p3, p2, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->dir:Ljava/io/File;

    invoke-static {p0, p3}, Lcom/legacywearable/bnr/LwArchivePacker;->reseedLayout(Landroid/content/Context;Ljava/io/File;)V

    .line 500
    invoke-static {p0}, Lcom/legacywearable/bnr/LwArchivePacker;->applyLayoutToWatch(Landroid/content/Context;)V

    .line 502
    new-instance p3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p3, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/legacywearable/bnr/LwArchiveListHelper$16;

    invoke-direct {v0, p0, p1, p2}, Lcom/legacywearable/bnr/LwArchiveListHelper$16;-><init>(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V

    const-wide/16 p0, 0x320

    invoke-virtual {p3, v0, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 507
    return-void
.end method

.method private static parseCreatedAtMs(Ljava/lang/String;)J
    .registers 8

    .line 905
    const-wide/16 v0, 0x0

    :try_start_2
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 906
    const-string v2, "Z"

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2c

    .line 907
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "+0000"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 910
    :cond_2c
    const/16 v2, 0x2e

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 911
    const/16 v4, 0x2b

    const/16 v5, 0xa

    invoke-virtual {p0, v4, v5}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    .line 912
    const/16 v6, 0x2d

    invoke-virtual {p0, v6, v5}, Ljava/lang/String;->indexOf(II)I

    move-result v5

    .line 913
    if-lez v4, :cond_43

    goto :goto_44

    :cond_43
    move v4, v5

    .line 914
    :goto_44
    if-lez v2, :cond_61

    if-le v4, v2, :cond_61

    .line 915
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 917
    :cond_61
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyy-MM-dd\'T\'HH:mm:ssZ"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 919
    const-string v3, "UTC"

    invoke-static {v3}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 920
    invoke-virtual {v2, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    .line 921
    if-eqz p0, :cond_7d

    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v0
    :try_end_7d
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_7d} :catch_7e

    :cond_7d
    return-wide v0

    .line 922
    :catch_7e
    move-exception p0

    .line 923
    return-wide v0
.end method

.method private static readArchive(Ljava/io/File;)Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;
    .registers 11

    .line 657
    const-string v0, "device"

    const-string v1, "totals"

    const-string v2, "packageCount"

    const/4 v3, 0x0

    if-eqz p0, :cond_c9

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_11

    goto/16 :goto_c9

    .line 660
    :cond_11
    new-instance v4, Ljava/io/File;

    const-string v5, "manifest.json"

    invoke-direct {v4, p0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 661
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-nez v5, :cond_1f

    .line 662
    return-object v3

    .line 664
    :cond_1f
    new-instance v5, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    invoke-direct {v5, v3}, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;-><init>(Lcom/legacywearable/bnr/LwArchiveListHelper$1;)V

    .line 665
    iput-object p0, v5, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->dir:Ljava/io/File;

    .line 666
    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    move-result-wide v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    iput-wide v6, v5, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->createdAtMs:J

    .line 667
    invoke-static {p0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->dirSize(Ljava/io/File;)J

    move-result-wide v6

    iput-wide v6, v5, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->bytes:J

    .line 668
    const/4 v3, 0x0

    iput-boolean v3, v5, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->requiredOk:Z

    .line 669
    iput v3, v5, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->packageCount:I

    .line 670
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v5, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->title:Ljava/lang/String;

    .line 671
    const-string p0, ""

    iput-object p0, v5, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->model:Ljava/lang/String;

    .line 673
    :try_start_49
    new-instance v6, Lorg/json/JSONObject;

    invoke-static {v4}, Lcom/legacywearable/bnr/LwArchiveListHelper;->readUtf8(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v6, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 674
    const-string v4, "requiredOk"

    invoke-virtual {v6, v4, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, v5, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->requiredOk:Z

    .line 675
    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    iput v4, v5, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->packageCount:I

    .line 676
    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7e

    .line 677
    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 678
    const-string v4, "bytes"

    iget-wide v7, v5, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->bytes:J

    invoke-virtual {v1, v4, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v7

    iput-wide v7, v5, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->bytes:J

    .line 679
    iget v4, v5, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->packageCount:I

    if-nez v4, :cond_7e

    .line 680
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v5, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->packageCount:I

    .line 683
    :cond_7e
    const-string v1, "createdAt"

    invoke-virtual {v6, v1, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 684
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_98

    .line 685
    iput-object v1, v5, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->title:Ljava/lang/String;

    .line 686
    invoke-static {v1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->parseCreatedAtMs(Ljava/lang/String;)J

    move-result-wide v1

    .line 687
    const-wide/16 v3, 0x0

    cmp-long v7, v1, v3

    if-lez v7, :cond_98

    .line 688
    iput-wide v1, v5, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->createdAtMs:J

    .line 691
    :cond_98
    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_aa

    .line 692
    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "model"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v5, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->model:Ljava/lang/String;
    :try_end_aa
    .catch Ljava/lang/Exception; {:try_start_49 .. :try_end_aa} :catch_ab

    .line 696
    :cond_aa
    goto :goto_c8

    .line 694
    :catch_ab
    move-exception p0

    .line 695
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "manifest parse failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "LwArchiveListHelper"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 697
    :goto_c8
    return-object v5

    .line 658
    :cond_c9
    :goto_c9
    return-object v3
.end method

.method private static readUtf8(Ljava/io/File;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 969
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 971
    :try_start_5
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    long-to-int p0, v1

    new-array v1, p0, [B

    .line 972
    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 973
    :goto_e
    if-ge v3, p0, :cond_1b

    .line 974
    sub-int v4, p0, v3

    invoke-virtual {v0, v1, v3, v4}, Ljava/io/FileInputStream;->read([BII)I

    move-result v4

    .line 975
    if-gez v4, :cond_19

    .line 976
    goto :goto_1b

    .line 978
    :cond_19
    add-int/2addr v3, v4

    .line 979
    goto :goto_e

    .line 980
    :cond_1b
    :goto_1b
    new-instance p0, Ljava/lang/String;

    const-string v4, "UTF-8"

    invoke-static {v4}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v4

    invoke-direct {p0, v1, v2, v3, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V
    :try_end_26
    .catchall {:try_start_5 .. :try_end_26} :catchall_2a

    .line 982
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 980
    return-object p0

    .line 982
    :catchall_2a
    move-exception p0

    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 983
    throw p0
.end method

.method private static refreshList(Landroid/content/Context;Landroid/view/View;)V
    .registers 10

    .line 124
    const-string v0, "lw_archive_list"

    invoke-static {p0, v0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 125
    const-string v1, "lw_archive_empty"

    invoke-static {p0, v1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 126
    invoke-static {p0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->ensureActionBar(Landroid/content/Context;Landroid/view/View;)Landroid/view/View;

    .line 127
    instance-of v2, v0, Landroid/widget/LinearLayout;

    const-string v3, "LwArchiveListHelper"

    if-nez v2, :cond_23

    .line 128
    const-string p0, "lw_archive_list missing"

    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    return-void

    .line 131
    :cond_23
    check-cast v0, Landroid/widget/LinearLayout;

    .line 132
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 134
    invoke-static {p0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->scan(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    .line 136
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 137
    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_33
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_4b

    .line 138
    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    iget-object v7, v7, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->dir:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 137
    add-int/lit8 v6, v6, 0x1

    goto :goto_33

    .line 140
    :cond_4b
    sget-object v6, Lcom/legacywearable/bnr/LwArchiveListHelper;->SELECTED:Ljava/util/Set;

    invoke-interface {v6, v4}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 142
    if-eqz v1, :cond_6a

    .line 143
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5a

    const/4 v4, 0x0

    goto :goto_5c

    :cond_5a
    const/16 v4, 0x8

    :goto_5c
    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    .line 144
    instance-of v4, v1, Landroid/widget/TextView;

    if-eqz v4, :cond_6a

    .line 145
    check-cast v1, Landroid/widget/TextView;

    const-string v4, "No backups on this phone yet. Tap Back up to this phone to create one."

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 149
    :cond_6a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "bound archives="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " selected="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v4, Lcom/legacywearable/bnr/LwArchiveListHelper;->SELECTED:Ljava/util/Set;

    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    nop

    :goto_95
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v5, v1, :cond_ab

    .line 151
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    invoke-static {p0, v1, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->buildRow(Landroid/content/Context;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;Landroid/view/View;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 150
    add-int/lit8 v5, v5, 0x1

    goto :goto_95

    .line 153
    :cond_ab
    invoke-static {p0, p1, v2}, Lcom/legacywearable/bnr/LwArchiveListHelper;->updateActionBar(Landroid/content/Context;Landroid/view/View;Ljava/util/List;)V

    .line 154
    return-void
.end method

.method private static relativeAge(J)Ljava/lang/String;
    .registers 9

    .line 867
    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gtz v2, :cond_9

    .line 868
    const-string p0, "unknown age"

    return-object p0

    .line 870
    :cond_9
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, p0

    .line 871
    cmp-long p0, v2, v0

    if-gez p0, :cond_13

    .line 872
    goto :goto_14

    .line 871
    :cond_13
    move-wide v0, v2

    .line 874
    :goto_14
    const-wide/16 p0, 0x3e8

    div-long/2addr v0, p0

    .line 875
    const-wide/16 p0, 0x2d

    cmp-long v2, v0, p0

    if-gez v2, :cond_20

    .line 876
    const-string p0, "just now"

    return-object p0

    .line 878
    :cond_20
    const-wide/16 p0, 0x3c

    div-long/2addr v0, p0

    .line 879
    const-wide/16 v2, 0x1

    cmp-long v4, v0, p0

    if-gez v4, :cond_44

    .line 880
    cmp-long p0, v0, v2

    if-gtz p0, :cond_30

    const-string p0, "1 min ago"

    goto :goto_43

    :cond_30
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " min ago"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_43
    return-object p0

    .line 882
    :cond_44
    div-long/2addr v0, p0

    .line 883
    const-wide/16 p0, 0x18

    cmp-long v4, v0, p0

    if-gez v4, :cond_66

    .line 884
    cmp-long p0, v0, v2

    if-nez p0, :cond_52

    const-string p0, "1 hr ago"

    goto :goto_65

    :cond_52
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " hrs ago"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_65
    return-object p0

    .line 886
    :cond_66
    div-long/2addr v0, p0

    .line 887
    const-wide/16 p0, 0x7

    cmp-long v4, v0, p0

    if-gez v4, :cond_88

    .line 888
    cmp-long p0, v0, v2

    if-nez p0, :cond_74

    const-string p0, "1 day ago"

    goto :goto_87

    :cond_74
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " days ago"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_87
    return-object p0

    .line 890
    :cond_88
    div-long p0, v0, p0

    .line 891
    const-wide/16 v4, 0x1f

    cmp-long v6, v0, v4

    if-gez v6, :cond_ab

    .line 892
    cmp-long v0, p0, v2

    if-nez v0, :cond_97

    const-string p0, "1 wk ago"

    goto :goto_aa

    :cond_97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " wks ago"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_aa
    return-object p0

    .line 894
    :cond_ab
    const-wide/16 p0, 0x1e

    div-long p0, v0, p0

    .line 895
    const-wide/16 v4, 0x16d

    cmp-long v6, v0, v4

    if-gez v6, :cond_d0

    .line 896
    cmp-long v0, p0, v2

    if-gtz v0, :cond_bc

    const-string p0, "1 mo ago"

    goto :goto_cf

    :cond_bc
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " mo ago"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_cf
    return-object p0

    .line 898
    :cond_d0
    div-long/2addr v0, v4

    .line 899
    cmp-long p0, v0, v2

    if-gtz p0, :cond_d8

    const-string p0, "1 yr ago"

    goto :goto_eb

    :cond_d8
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " yrs ago"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_eb
    return-object p0
.end method

.method private static runBackup(Landroid/content/Context;Landroid/view/View;)V
    .registers 6

    .line 279
    const/4 v0, 0x0

    const-string v1, "Backing up\u2026"

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {p0, v0, v1, v2, v3}, Landroid/app/ProgressDialog;->show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZZ)Landroid/app/ProgressDialog;

    move-result-object v0

    .line 280
    new-instance v1, Lcom/legacywearable/bnr/LwArchiveListHelper$7;

    invoke-direct {v1, p0, v0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper$7;-><init>(Landroid/content/Context;Landroid/app/ProgressDialog;Landroid/view/View;)V

    new-array p0, v3, [Ljava/lang/Void;

    .line 315
    invoke-virtual {v1, p0}, Lcom/legacywearable/bnr/LwArchiveListHelper$7;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 316
    return-void
.end method

.method private static runRestore(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V
    .registers 7

    .line 380
    const/4 v0, 0x0

    const-string v1, "Preparing restore\u2026"

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {p0, v0, v1, v2, v3}, Landroid/app/ProgressDialog;->show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZZ)Landroid/app/ProgressDialog;

    move-result-object v0

    .line 381
    new-instance v1, Lcom/legacywearable/bnr/LwArchiveListHelper$10;

    invoke-direct {v1, p0, p2, v0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper$10;-><init>(Landroid/content/Context;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;Landroid/app/ProgressDialog;Landroid/view/View;)V

    new-array p0, v3, [Ljava/lang/Void;

    .line 415
    invoke-virtual {v1, p0}, Lcom/legacywearable/bnr/LwArchiveListHelper$10;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 416
    return-void
.end method

.method private static scan(Landroid/content/Context;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;",
            ">;"
        }
    .end annotation

    .line 617
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "lw-backup"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 618
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-nez p0, :cond_16

    .line 619
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 621
    :cond_16
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 622
    if-nez p0, :cond_21

    .line 623
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 625
    :cond_21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 626
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_28
    array-length v3, p0

    if-ge v2, v3, :cond_58

    .line 627
    aget-object v3, p0, v2

    .line 628
    invoke-static {v3}, Lcom/legacywearable/bnr/LwArchiveListHelper;->readArchive(Ljava/io/File;)Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    move-result-object v4

    .line 629
    if-eqz v4, :cond_37

    .line 630
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 631
    goto :goto_55

    .line 633
    :cond_37
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_55

    .line 634
    invoke-virtual {v3}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    .line 635
    if-eqz v3, :cond_55

    .line 636
    const/4 v4, 0x0

    :goto_44
    array-length v5, v3

    if-ge v4, v5, :cond_55

    .line 637
    aget-object v5, v3, v4

    invoke-static {v5}, Lcom/legacywearable/bnr/LwArchiveListHelper;->readArchive(Ljava/io/File;)Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    move-result-object v5

    .line 638
    if-eqz v5, :cond_52

    .line 639
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 636
    :cond_52
    add-int/lit8 v4, v4, 0x1

    goto :goto_44

    .line 626
    :cond_55
    :goto_55
    add-int/lit8 v2, v2, 0x1

    goto :goto_28

    .line 645
    :cond_58
    new-instance p0, Lcom/legacywearable/bnr/LwArchiveListHelper$19;

    invoke-direct {p0}, Lcom/legacywearable/bnr/LwArchiveListHelper$19;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 653
    return-object v0
.end method

.method private static selectedArchives(Ljava/util/List;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;",
            ">;"
        }
    .end annotation

    .line 603
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 604
    const/4 v1, 0x0

    :goto_6
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2c

    .line 605
    sget-object v2, Lcom/legacywearable/bnr/LwArchiveListHelper;->SELECTED:Ljava/util/Set;

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    iget-object v3, v3, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->dir:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_29

    .line 606
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 604
    :cond_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 609
    :cond_2c
    return-object v0
.end method

.method private static shareArchive(Landroid/content/Context;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V
    .registers 7

    .line 770
    const/4 v0, 0x1

    :try_start_1
    invoke-static {p0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->zipArchive(Landroid/content/Context;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)Ljava/io/File;

    move-result-object v1

    .line 771
    invoke-static {p0, v1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->getFileUri(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    .line 772
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.SEND"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 773
    const-string v3, "application/zip"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 774
    const-string v3, "android.intent.extra.STREAM"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 775
    const-string v1, "android.intent.extra.SUBJECT"

    const-string v3, "Watch backup"

    invoke-virtual {v2, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 776
    const-string v1, "android.intent.extra.TEXT"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Watch backup from Legacy Wearable. Created: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {p1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->formatTitle(Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 777
    invoke-virtual {v2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 778
    const-string p1, "Share backup"

    invoke-static {v2, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_49} :catch_4a

    .line 782
    goto :goto_70

    .line 779
    :catch_4a
    move-exception p1

    .line 780
    const-string v1, "LwArchiveListHelper"

    const-string v2, "share failed"

    invoke-static {v1, v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 781
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Couldn\'t share backup: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 783
    :goto_70
    return-void
.end method

.method private static shareSelected(Landroid/content/Context;Landroid/view/View;)V
    .registers 5

    .line 557
    invoke-static {p0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->scan(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->selectedArchives(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 558
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 559
    return-void

    .line 561
    :cond_f
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 562
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1e

    const-string v1, "Share backup?"

    goto :goto_20

    :cond_1e
    const-string v1, "Share backups?"

    :goto_20
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 563
    const-string v1, "This may include personal watch settings and SOS/emergency preferences. Only share with yourself or someone you trust."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/legacywearable/bnr/LwArchiveListHelper$17;

    invoke-direct {v1, p1, p0}, Lcom/legacywearable/bnr/LwArchiveListHelper$17;-><init>(Ljava/util/List;Landroid/content/Context;)V

    .line 564
    const-string p0, "Share"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 571
    const/high16 p1, 0x1040000

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 572
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 573
    return-void
.end method

.method private static showArchivePicker(Landroid/content/Context;Landroid/view/View;Ljava/util/List;Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 349
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    .line 350
    const/4 v1, 0x0

    :goto_7
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_3d

    .line 351
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    invoke-static {v3}, Lcom/legacywearable/bnr/LwArchiveListHelper;->formatTitle(Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;

    invoke-static {v3}, Lcom/legacywearable/bnr/LwArchiveListHelper;->formatSubtitle(Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 350
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 353
    :cond_3d
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 354
    invoke-virtual {v1, p3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    new-instance v1, Lcom/legacywearable/bnr/LwArchiveListHelper$8;

    invoke-direct {v1, p0, p1, p2}, Lcom/legacywearable/bnr/LwArchiveListHelper$8;-><init>(Landroid/content/Context;Landroid/view/View;Ljava/util/List;)V

    .line 355
    invoke-virtual {p3, v0, v1}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 360
    const/high16 p1, 0x1040000

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 361
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 362
    return-void
.end method

.method private static unregisterRestoreReceiver(Landroid/content/Context;)V
    .registers 2

    .line 536
    sget-object v0, Lcom/legacywearable/bnr/LwArchiveListHelper;->sRestoreReceiver:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_5

    .line 537
    return-void

    .line 540
    :cond_5
    :try_start_5
    sget-object v0, Lcom/legacywearable/bnr/LwArchiveListHelper;->sRestoreReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_a} :catch_b

    .line 542
    goto :goto_c

    .line 541
    :catch_b
    move-exception p0

    .line 543
    :goto_c
    const/4 p0, 0x0

    sput-object p0, Lcom/legacywearable/bnr/LwArchiveListHelper;->sRestoreReceiver:Landroid/content/BroadcastReceiver;

    .line 544
    return-void
.end method

.method private static updateActionBar(Landroid/content/Context;Landroid/view/View;Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;",
            ">;)V"
        }
    .end annotation

    .line 214
    invoke-static {p1}, Lcom/legacywearable/bnr/LwArchiveListHelper;->findActionBar(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    .line 215
    instance-of p1, p0, Landroid/widget/LinearLayout;

    if-nez p1, :cond_9

    .line 216
    return-void

    .line 218
    :cond_9
    check-cast p0, Landroid/widget/LinearLayout;

    .line 219
    sget-object p1, Lcom/legacywearable/bnr/LwArchiveListHelper;->SELECTED:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result p1

    .line 220
    const/16 v0, 0x8

    if-eqz p1, :cond_57

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_1c

    goto :goto_57

    .line 224
    :cond_1c
    const/4 p2, 0x0

    invoke-virtual {p0, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 225
    const/4 v1, 0x0

    :goto_21
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_56

    .line 226
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 227
    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    .line 228
    const-string v4, "Restore"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_49

    .line 229
    if-ne p1, v4, :cond_3c

    const/4 v3, 0x0

    goto :goto_3e

    :cond_3c
    const/16 v3, 0x8

    :goto_3e
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 230
    if-ne p1, v4, :cond_44

    goto :goto_45

    :cond_44
    const/4 v4, 0x0

    :goto_45
    invoke-virtual {v2, v4}, Landroid/view/View;->setEnabled(Z)V

    goto :goto_53

    .line 232
    :cond_49
    invoke-virtual {v2, p2}, Landroid/view/View;->setVisibility(I)V

    .line 233
    if-lt p1, v4, :cond_4f

    goto :goto_50

    :cond_4f
    const/4 v4, 0x0

    :goto_50
    invoke-virtual {v2, v4}, Landroid/view/View;->setEnabled(Z)V

    .line 225
    :goto_53
    add-int/lit8 v1, v1, 0x1

    goto :goto_21

    .line 236
    :cond_56
    return-void

    .line 221
    :cond_57
    :goto_57
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 222
    return-void
.end method

.method private static watchRestoreFinish(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V
    .registers 14

    .line 425
    const-string v0, "android.intent.watchmanager.action.RESTORE"

    const-string v1, "com.samsung.android.hostmanager.SYSTEM_RESTORE_COMPLETE"

    const-string v2, "LwArchiveListHelper"

    const/4 v3, 0x0

    sput-boolean v3, Lcom/legacywearable/bnr/LwArchiveListHelper;->sRestoreFinishShown:Z

    .line 426
    invoke-static {p0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->unregisterRestoreReceiver(Landroid/content/Context;)V

    .line 427
    invoke-static {}, Lcom/legacywearable/bnr/LwArchiveListHelper;->clearRestoreListener()V

    .line 429
    new-instance v4, Lcom/legacywearable/bnr/LwArchiveListHelper$11;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v4, v5, p0, p1, p2}, Lcom/legacywearable/bnr/LwArchiveListHelper$11;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V

    .line 437
    sput-object v4, Lcom/legacywearable/bnr/LwArchiveListHelper;->sRestoreListenerHandler:Landroid/os/Handler;

    .line 439
    :try_start_1a
    const-string v5, "com.samsung.android.gearoplugin.HostManagerInterface"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 440
    const-string v6, "getInstance"

    new-array v7, v3, [Ljava/lang/Class;

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v7, v3, [Ljava/lang/Object;

    const/4 v8, 0x0

    invoke-virtual {v6, v8, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 441
    const-string v7, "setRestoreListener"

    const/4 v8, 0x1

    new-array v9, v8, [Ljava/lang/Class;

    const-class v10, Landroid/os/Handler;

    aput-object v10, v9, v3

    invoke-virtual {v5, v7, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v7, v8, [Ljava/lang/Object;

    aput-object v4, v7, v3

    invoke-virtual {v5, v6, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 442
    const-string v3, "setRestoreListener registered"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_48} :catch_49

    .line 445
    goto :goto_64

    .line 443
    :catch_49
    move-exception v3

    .line 444
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "setRestoreListener failed: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 448
    :goto_64
    new-instance v3, Lcom/legacywearable/bnr/LwArchiveListHelper$12;

    invoke-direct {v3, p0, p2}, Lcom/legacywearable/bnr/LwArchiveListHelper$12;-><init>(Landroid/content/Context;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V

    const-wide/16 v5, 0x9c4

    invoke-virtual {v4, v3, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 454
    new-instance v3, Lcom/legacywearable/bnr/LwArchiveListHelper$13;

    invoke-direct {v3, p0, p2}, Lcom/legacywearable/bnr/LwArchiveListHelper$13;-><init>(Landroid/content/Context;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V

    const-wide/16 v5, 0x1770

    invoke-virtual {v4, v3, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 461
    new-instance v3, Lcom/legacywearable/bnr/LwArchiveListHelper$14;

    invoke-direct {v3, p0, p1, p2}, Lcom/legacywearable/bnr/LwArchiveListHelper$14;-><init>(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V

    sput-object v3, Lcom/legacywearable/bnr/LwArchiveListHelper;->sRestoreReceiver:Landroid/content/BroadcastReceiver;

    .line 469
    :try_start_7f
    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3}, Landroid/content/IntentFilter;-><init>()V

    .line 470
    invoke-virtual {v3, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 471
    invoke-virtual {v3, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 472
    sget-object v5, Lcom/legacywearable/bnr/LwArchiveListHelper;->sRestoreReceiver:Landroid/content/BroadcastReceiver;

    const-string v6, "com.legacywearable.android.hostmanager.permission.ACCESS_UNIFIED_HOST_MANAGER"

    invoke-virtual {p0, v5, v3, v6, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;
    :try_end_91
    .catch Ljava/lang/Exception; {:try_start_7f .. :try_end_91} :catch_92

    .line 483
    goto :goto_d9

    .line 473
    :catch_92
    move-exception v3

    .line 474
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "register restore receiver: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 476
    :try_start_ad
    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3}, Landroid/content/IntentFilter;-><init>()V

    .line 477
    invoke-virtual {v3, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 478
    invoke-virtual {v3, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 479
    sget-object v0, Lcom/legacywearable/bnr/LwArchiveListHelper;->sRestoreReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_bd
    .catch Ljava/lang/Exception; {:try_start_ad .. :try_end_bd} :catch_be

    .line 482
    goto :goto_d9

    .line 480
    :catch_be
    move-exception v0

    .line 481
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "register restore receiver (no perm): "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 486
    :goto_d9
    new-instance v0, Lcom/legacywearable/bnr/LwArchiveListHelper$15;

    invoke-direct {v0, p0, p1, p2}, Lcom/legacywearable/bnr/LwArchiveListHelper$15;-><init>(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)V

    const-wide/16 p0, 0x2ee0

    invoke-virtual {v4, v0, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 491
    return-void
.end method

.method private static wireTopActions(Landroid/content/Context;Landroid/view/View;)V
    .registers 6

    .line 93
    const-string v0, "BackupRestoreBackupNowLayout"

    invoke-static {p0, v0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 94
    const/4 v1, 0x1

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v0, :cond_1d

    .line 95
    new-instance v3, Lcom/legacywearable/bnr/LwArchiveListHelper$1;

    invoke-direct {v3, p0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper$1;-><init>(Landroid/content/Context;Landroid/view/View;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 101
    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 103
    :cond_1d
    const-string v0, "BackupRestoreRestoreNowLayout"

    invoke-static {p0, v0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 104
    if-eqz v0, :cond_37

    .line 105
    new-instance v3, Lcom/legacywearable/bnr/LwArchiveListHelper$2;

    invoke-direct {v3, p0, p1}, Lcom/legacywearable/bnr/LwArchiveListHelper$2;-><init>(Landroid/content/Context;Landroid/view/View;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 110
    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 111
    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 113
    :cond_37
    const-string v0, "tv_backup"

    invoke-static {p0, v0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 114
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_4a

    .line 115
    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 117
    :cond_4a
    const-string v0, "tv_restore"

    invoke-static {p0, v0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 118
    instance-of p1, p0, Landroid/widget/TextView;

    if-eqz p1, :cond_5d

    .line 119
    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 121
    :cond_5d
    return-void
.end method

.method private static zipArchive(Landroid/content/Context;Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;)Ljava/io/File;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 792
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "lw-share"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 793
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_20

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result p0

    if-eqz p0, :cond_18

    goto :goto_20

    .line 794
    :cond_18
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "cache mkdir failed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 796
    :cond_20
    :goto_20
    new-instance p0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p1, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->dir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".zip"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 797
    new-instance v0, Ljava/util/zip/ZipOutputStream;

    new-instance v1, Ljava/io/BufferedOutputStream;

    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v0, v1}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 799
    :try_start_4d
    iget-object v1, p1, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->dir:Ljava/io/File;

    iget-object p1, p1, Lcom/legacywearable/bnr/LwArchiveListHelper$Archive;->dir:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, v0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->zipDir(Ljava/io/File;Ljava/lang/String;Ljava/util/zip/ZipOutputStream;)V
    :try_end_58
    .catchall {:try_start_4d .. :try_end_58} :catchall_5d

    .line 801
    invoke-virtual {v0}, Ljava/util/zip/ZipOutputStream;->close()V

    .line 802
    nop

    .line 803
    return-object p0

    .line 801
    :catchall_5d
    move-exception p0

    invoke-virtual {v0}, Ljava/util/zip/ZipOutputStream;->close()V

    .line 802
    throw p0
.end method

.method private static zipDir(Ljava/io/File;Ljava/lang/String;Ljava/util/zip/ZipOutputStream;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 807
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_40

    .line 808
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 809
    if-nez p0, :cond_e

    .line 810
    return-void

    .line 812
    :cond_e
    new-instance v0, Lcom/legacywearable/bnr/LwArchiveListHelper$22;

    invoke-direct {v0}, Lcom/legacywearable/bnr/LwArchiveListHelper$22;-><init>()V

    invoke-static {p0, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 817
    nop

    :goto_17
    array-length v0, p0

    if-ge v1, v0, :cond_3f

    .line 818
    aget-object v0, p0, v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-object v3, p0, v1

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, p2}, Lcom/legacywearable/bnr/LwArchiveListHelper;->zipDir(Ljava/io/File;Ljava/lang/String;Ljava/util/zip/ZipOutputStream;)V

    .line 817
    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    .line 820
    :cond_3f
    return-void

    .line 822
    :cond_40
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 823
    new-instance p1, Ljava/io/BufferedInputStream;

    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {p1, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 825
    const/16 p0, 0x2000

    :try_start_54
    new-array p0, p0, [B

    .line 827
    :goto_56
    invoke-virtual {p1, p0}, Ljava/io/BufferedInputStream;->read([B)I

    move-result v0

    if-lez v0, :cond_60

    .line 828
    invoke-virtual {p2, p0, v1, v0}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_5f
    .catchall {:try_start_54 .. :try_end_5f} :catchall_68

    goto :goto_56

    .line 831
    :cond_60
    invoke-virtual {p1}, Ljava/io/BufferedInputStream;->close()V

    .line 832
    nop

    .line 833
    invoke-virtual {p2}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    .line 834
    return-void

    .line 831
    :catchall_68
    move-exception p0

    invoke-virtual {p1}, Ljava/io/BufferedInputStream;->close()V

    .line 832
    throw p0
.end method
