.class public final Lcom/legacywearable/library/LwLibraryUi;
.super Ljava/lang/Object;
.source "LwLibraryUi.java"


# static fields
.field private static final ACTION_MASTER_UNINSTALLED:Ljava/lang/String; = "com.legacywearable.gearoplugin.ACTION_MASTER_APP_UNINSTALLED_NOTI"

.field private static final ACTION_WAPP_INSTALLED:Ljava/lang/String; = "com.legacywearable.gearoplugin.ACTION_WAPP_IS_INSTALLED"

.field private static final ACTION_WATCH_INSTALLED:Ljava/lang/String; = "com.legacywearable.gearoplugin.ACTION_WATCH_INSTALLED"

.field private static final C_ACCENT:I = -0xd6ae3

.field private static final C_BANNER_BG:I = -0xb5c5f0

.field private static final C_BANNER_FG:I = -0x2d86

.field private static final C_BG:I = -0x1000000

.field private static final C_CARD:I = -0xe8e8e9

.field private static final C_DANGER:I = -0x94a2

.field private static final C_DIM:I = -0x757576

.field private static final C_DIVIDER:I = 0x26d4d4d4

.field private static final C_PILL_BOTH_BG:I = -0xde85bd

.field private static final C_PILL_PHONE_BG:I = -0xc5c5c2

.field private static final C_PILL_PHONE_FG:I = -0x292926

.field private static final C_PILL_WATCH_BG:I = -0xe0b04a

.field private static final C_POPUP:I = -0xd4d4d1

.field private static final C_PRESSED:I = -0xd5d5d3

.field private static final C_SUB:I = -0x6f6f70

.field private static final C_TEXT:I = -0x50506

.field private static final C_WARN:I = -0x48b3

.field private static final ID_BANNER:I = 0x4c570003

.field private static final ID_EMPTY:I = 0x4c570004

.field private static final ID_LIST:I = 0x4c570002

.field private static final ID_ROOT:I = 0x4c570001

.field private static final MENU_IMPORT:I = 0x4c570030

.field private static final TAB_ALL:I = 0x4c570010

.field private static final TAB_ALL_LINE:I = 0x4c570020

.field private static final TAB_APP:I = 0x4c570012

.field private static final TAB_APP_LINE:I = 0x4c570022

.field private static final TAB_FACE:I = 0x4c570011

.field private static final TAB_FACE_LINE:I = 0x4c570021

.field private static final TAG:Ljava/lang/String; = "LwLibraryUi"

.field private static sBoundRoot:Landroid/view/View;

.field private static sFilter:Ljava/lang/String;

.field private static final sHandler:Landroid/os/Handler;

.field private static sInstallReceiver:Landroid/content/BroadcastReceiver;

.field private static sPendingInstallId:Ljava/lang/String;

.field private static sPendingUninstallId:Ljava/lang/String;

.field private static sPendingUninstallName:Ljava/lang/String;

.field private static sPopup:Landroid/widget/PopupWindow;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 93
    const-string v0, "all"

    sput-object v0, Lcom/legacywearable/library/LwLibraryUi;->sFilter:Ljava/lang/String;

    .line 96
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/legacywearable/library/LwLibraryUi;->sHandler:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;Landroid/content/Context;)Landroid/app/Activity;
    .registers 2

    .line 53
    invoke-static {p0, p1}, Lcom/legacywearable/library/LwLibraryUi;->resolveActivity(Ljava/lang/Object;Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1000(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V
    .registers 3

    .line 53
    invoke-static {p0, p1, p2}, Lcom/legacywearable/library/LwLibraryUi;->runUninstall(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V

    return-void
.end method

.method static synthetic access$102(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 53
    sput-object p0, Lcom/legacywearable/library/LwLibraryUi;->sFilter:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1100(Landroid/content/Context;)V
    .registers 1

    .line 53
    invoke-static {p0}, Lcom/legacywearable/library/LwLibraryUi;->checkPendingOps(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$1200()Ljava/lang/String;
    .registers 1

    .line 53
    sget-object v0, Lcom/legacywearable/library/LwLibraryUi;->sPendingInstallId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1202(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 53
    sput-object p0, Lcom/legacywearable/library/LwLibraryUi;->sPendingInstallId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1300()Ljava/lang/String;
    .registers 1

    .line 53
    sget-object v0, Lcom/legacywearable/library/LwLibraryUi;->sPendingUninstallId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1302(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 53
    sput-object p0, Lcom/legacywearable/library/LwLibraryUi;->sPendingUninstallId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1402(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 53
    sput-object p0, Lcom/legacywearable/library/LwLibraryUi;->sPendingUninstallName:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1500()Landroid/view/View;
    .registers 1

    .line 53
    sget-object v0, Lcom/legacywearable/library/LwLibraryUi;->sBoundRoot:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$200(Landroid/view/View;)Landroid/view/View;
    .registers 1

    .line 53
    invoke-static {p0}, Lcom/legacywearable/library/LwLibraryUi;->findRoot(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Landroid/content/Context;Landroid/view/View;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V
    .registers 4

    .line 53
    invoke-static {p0, p1, p2, p3}, Lcom/legacywearable/library/LwLibraryUi;->showPopup(Landroid/content/Context;Landroid/view/View;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V

    return-void
.end method

.method static synthetic access$400(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V
    .registers 3

    .line 53
    invoke-static {p0, p1, p2}, Lcom/legacywearable/library/LwLibraryUi;->doInstall(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V

    return-void
.end method

.method static synthetic access$500(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V
    .registers 3

    .line 53
    invoke-static {p0, p1, p2}, Lcom/legacywearable/library/LwLibraryUi;->beginUninstall(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V

    return-void
.end method

.method static synthetic access$600(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V
    .registers 3

    .line 53
    invoke-static {p0, p1, p2}, Lcom/legacywearable/library/LwLibraryUi;->confirmRemove(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V

    return-void
.end method

.method static synthetic access$700(Landroid/content/Context;Lcom/legacywearable/library/LwLibraryRow;)V
    .registers 2

    .line 53
    invoke-static {p0, p1}, Lcom/legacywearable/library/LwLibraryUi;->showDetails(Landroid/content/Context;Lcom/legacywearable/library/LwLibraryRow;)V

    return-void
.end method

.method static synthetic access$800()Landroid/widget/PopupWindow;
    .registers 1

    .line 53
    sget-object v0, Lcom/legacywearable/library/LwLibraryUi;->sPopup:Landroid/widget/PopupWindow;

    return-object v0
.end method

.method static synthetic access$802(Landroid/widget/PopupWindow;)Landroid/widget/PopupWindow;
    .registers 1

    .line 53
    sput-object p0, Lcom/legacywearable/library/LwLibraryUi;->sPopup:Landroid/widget/PopupWindow;

    return-object p0
.end method

.method static synthetic access$900()V
    .registers 0

    .line 53
    invoke-static {}, Lcom/legacywearable/library/LwLibraryUi;->dismissPopup()V

    return-void
.end method

.method private static addMenuItem(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;IZLjava/lang/Runnable;)V
    .registers 8

    .line 688
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 689
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 690
    const/4 p2, 0x2

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v0, p2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 691
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 692
    if-eqz p4, :cond_17

    const p2, 0x3ee66666    # 0.45f

    goto :goto_19

    :cond_17
    const/high16 p2, 0x3f800000    # 1.0f

    :goto_19
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 693
    const/16 p2, 0x10

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 694
    const/16 p2, 0x14

    invoke-static {p0, p2}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result p3

    invoke-static {p0, p2}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result p2

    const/4 p4, 0x0

    invoke-virtual {v0, p3, p4, p2, p4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 695
    const/16 p2, 0x30

    invoke-static {p0, p2}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 696
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setClickable(Z)V

    .line 697
    new-instance p0, Lcom/legacywearable/library/LwLibraryUi$11;

    invoke-direct {p0, p5}, Lcom/legacywearable/library/LwLibraryUi$11;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 703
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    const/4 p3, -0x2

    invoke-direct {p0, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 705
    return-void
.end method

.method private static beginUninstall(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V
    .registers 5

    .line 725
    invoke-virtual {p2}, Lcom/legacywearable/library/LwLibraryRow;->uninstallNeedsFileWarning()Z

    move-result v0

    if-eqz v0, :cond_52

    .line 726
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p2, Lcom/legacywearable/library/LwLibraryRow;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " is only on the watch (no Library file). After uninstall, Galaxy Store cannot restock it."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 728
    iget-boolean v1, p2, Lcom/legacywearable/library/LwLibraryRow;->preload:Z

    if-eqz v1, :cond_32

    .line 729
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " This looks like a built-in / pre-installed package."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 731
    :cond_32
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Import a .wgt/.tpk first if you may want it again."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 732
    new-instance v1, Lcom/legacywearable/library/LwLibraryUi$12;

    invoke-direct {v1, p0, p1, p2}, Lcom/legacywearable/library/LwLibraryUi$12;-><init>(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V

    const-string p1, "Uninstall without a Library file?"

    const-string p2, "Uninstall anyway"

    invoke-static {p0, p1, v0, p2, v1}, Lcom/legacywearable/library/LwLibraryUi;->confirm(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 738
    return-void

    .line 740
    :cond_52
    iget-object v0, p2, Lcom/legacywearable/library/LwLibraryRow;->name:Ljava/lang/String;

    new-instance v1, Lcom/legacywearable/library/LwLibraryUi$13;

    invoke-direct {v1, p0, p1, p2}, Lcom/legacywearable/library/LwLibraryUi$13;-><init>(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V

    const-string p1, "Uninstall from watch?"

    const-string p2, "Uninstall"

    invoke-static {p0, p1, v0, p2, v1}, Lcom/legacywearable/library/LwLibraryUi;->confirm(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 745
    return-void
.end method

.method private static bindInstallReceiver(Landroid/content/Context;Landroid/view/View;)V
    .registers 4

    .line 865
    const-string v0, "LwLibraryUi"

    if-eqz p0, :cond_42

    if-nez p1, :cond_7

    goto :goto_42

    .line 868
    :cond_7
    sput-object p1, Lcom/legacywearable/library/LwLibraryUi;->sBoundRoot:Landroid/view/View;

    .line 869
    sget-object p1, Lcom/legacywearable/library/LwLibraryUi;->sInstallReceiver:Landroid/content/BroadcastReceiver;

    if-eqz p1, :cond_e

    .line 870
    return-void

    .line 872
    :cond_e
    new-instance p1, Lcom/legacywearable/library/LwLibraryUi$16;

    invoke-direct {p1}, Lcom/legacywearable/library/LwLibraryUi$16;-><init>()V

    sput-object p1, Lcom/legacywearable/library/LwLibraryUi;->sInstallReceiver:Landroid/content/BroadcastReceiver;

    .line 883
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    .line 884
    const-string v1, "com.legacywearable.gearoplugin.ACTION_WATCH_INSTALLED"

    invoke-virtual {p1, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 885
    const-string v1, "com.legacywearable.gearoplugin.ACTION_WAPP_IS_INSTALLED"

    invoke-virtual {p1, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 886
    const-string v1, "com.legacywearable.gearoplugin.ACTION_MASTER_APP_UNINSTALLED_NOTI"

    invoke-virtual {p1, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 888
    :try_start_29
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sget-object v1, Lcom/legacywearable/library/LwLibraryUi;->sInstallReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, p1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 889
    const-string p0, "registered install/uninstall broadcast receiver"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_37} :catch_38

    .line 893
    goto :goto_41

    .line 890
    :catch_38
    move-exception p0

    .line 891
    const-string p1, "registerReceiver failed"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 892
    const/4 p0, 0x0

    sput-object p0, Lcom/legacywearable/library/LwLibraryUi;->sInstallReceiver:Landroid/content/BroadcastReceiver;

    .line 894
    :goto_41
    return-void

    .line 866
    :cond_42
    :goto_42
    return-void
.end method

.method private static buildEmpty(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;Z)V
    .registers 8

    .line 301
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 302
    if-eqz p3, :cond_a

    const-string p3, "Nothing in your Library yet"

    goto :goto_c

    :cond_a
    const-string p3, "Nothing here"

    :goto_c
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 303
    const/high16 p3, 0x41900000    # 18.0f

    const/4 v0, 0x2

    invoke-virtual {p1, v0, p3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 304
    const p3, -0x50506

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 305
    const/16 p3, 0x11

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setGravity(I)V

    .line 306
    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 307
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 308
    const-string v1, "Import a .wgt or .tpk to get started"

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 309
    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 310
    const v1, -0x6f6f70

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 311
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setGravity(I)V

    .line 312
    const/4 v1, 0x6

    invoke-static {p0, v1}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v1

    const/16 v2, 0x12

    invoke-static {p0, v2}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p1, v3, v1, v3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 313
    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 314
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 315
    const-string v1, "Import"

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 316
    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 317
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 318
    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 319
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setGravity(I)V

    .line 320
    const/16 p3, 0x18

    invoke-static {p0, p3}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result p3

    const v0, -0xd6ae3

    invoke-static {v0, p3}, Lcom/legacywearable/library/LwLibraryUi;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 321
    const/16 p3, 0x28

    invoke-static {p0, p3}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v0

    const/16 v1, 0xc

    invoke-static {p0, v1}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {p0, p3}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result p3

    invoke-static {p0, v1}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {p1, v0, v2, p3, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 322
    new-instance p3, Lcom/legacywearable/library/LwLibraryUi$1;

    invoke-direct {p3, p0}, Lcom/legacywearable/library/LwLibraryUi$1;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 328
    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 329
    return-void
.end method

.method private static buildIcon(Landroid/content/Context;Lcom/legacywearable/library/LwLibraryRow;)Landroid/view/View;
    .registers 12

    .line 535
    const/16 v0, 0x28

    invoke-static {p0, v0}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v0

    .line 536
    invoke-static {p0, p1}, Lcom/legacywearable/library/LwLibraryUi;->loadPreview(Landroid/content/Context;Lcom/legacywearable/library/LwLibraryRow;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 537
    const/4 v2, 0x1

    if-eqz v1, :cond_2e

    .line 538
    new-instance p1, Landroid/widget/ImageView;

    invoke-direct {p1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 539
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 540
    sget-object p0, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 541
    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 542
    new-instance p0, Lcom/legacywearable/library/LwLibraryUi$4;

    invoke-direct {p0}, Lcom/legacywearable/library/LwLibraryUi$4;-><init>()V

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 547
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 548
    return-object p1

    .line 550
    :cond_2e
    iget-object v1, p1, Lcom/legacywearable/library/LwLibraryRow;->id:Ljava/lang/String;

    if-nez v1, :cond_35

    iget-object v1, p1, Lcom/legacywearable/library/LwLibraryRow;->name:Ljava/lang/String;

    goto :goto_37

    :cond_35
    iget-object v1, p1, Lcom/legacywearable/library/LwLibraryRow;->id:Ljava/lang/String;

    :goto_37
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    rem-int/lit16 v1, v1, 0x168

    .line 551
    int-to-float v1, v1

    const/4 v3, 0x3

    new-array v4, v3, [F

    const/4 v5, 0x0

    aput v1, v4, v5

    const v1, 0x3f0ccccd    # 0.55f

    aput v1, v4, v2

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v6, 0x2

    aput v1, v4, v6

    invoke-static {v4}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    .line 552
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 553
    iget-object v7, p1, Lcom/legacywearable/library/LwLibraryRow;->name:Ljava/lang/String;

    const-string v8, "?"

    if-nez v7, :cond_63

    move-object v7, v8

    goto :goto_69

    :cond_63
    iget-object v7, p1, Lcom/legacywearable/library/LwLibraryRow;->name:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 554
    :goto_69
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_70

    goto :goto_7a

    :cond_70
    invoke-virtual {v7, v5, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v5, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    :goto_7a
    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 555
    const/high16 v5, 0x41880000    # 17.0f

    invoke-virtual {v4, v6, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 556
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 557
    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 558
    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 559
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 560
    invoke-virtual {v5, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 561
    invoke-virtual {p1}, Lcom/legacywearable/library/LwLibraryRow;->isFace()Z

    move-result p1

    if-eqz p1, :cond_ac

    .line 563
    const p1, -0xefeff0

    invoke-virtual {v5, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 564
    invoke-static {p0, v3}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v5, p0, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    goto :goto_af

    .line 566
    :cond_ac
    invoke-virtual {v5, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 568
    :goto_af
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 569
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, p0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 570
    return-object v4
.end method

.method private static buildRow(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)Landroid/view/View;
    .registers 11

    .line 411
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 412
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 413
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 414
    const/16 v3, 0x3a

    invoke-static {p0, v3}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 415
    const/16 v3, 0xe

    invoke-static {p0, v3}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v4

    const/4 v5, 0x6

    invoke-static {p0, v5}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, v2}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {p0, v5}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v0, v4, v6, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 416
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 418
    invoke-static {p0, p2}, Lcom/legacywearable/library/LwLibraryUi;->buildIcon(Landroid/content/Context;Lcom/legacywearable/library/LwLibraryRow;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 420
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 421
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 422
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 424
    invoke-static {p0, v3}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v3

    const/16 v6, 0x8

    invoke-static {p0, v6}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v5, v3, v1, v6, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 425
    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 427
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 428
    iget-object v3, p2, Lcom/legacywearable/library/LwLibraryRow;->name:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 429
    const/high16 v3, 0x41880000    # 17.0f

    const/4 v5, 0x2

    invoke-virtual {v1, v5, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 430
    const v3, -0x50506

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 431
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 432
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 433
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 435
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 436
    invoke-static {p2}, Lcom/legacywearable/library/LwLibraryUi;->subtitle(Lcom/legacywearable/library/LwLibraryRow;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 437
    const/high16 v3, 0x41480000    # 12.5f

    invoke-virtual {v1, v5, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 438
    const v3, -0x6f6f70

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 439
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 440
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 441
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 443
    invoke-static {p0, p2}, Lcom/legacywearable/library/LwLibraryUi;->buildStatus(Landroid/content/Context;Lcom/legacywearable/library/LwLibraryRow;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 445
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 446
    new-instance v1, Lcom/legacywearable/library/LwLibraryUi$3;

    invoke-direct {v1, p0, p1, v0, p2}, Lcom/legacywearable/library/LwLibraryUi$3;-><init>(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;Lcom/legacywearable/library/LwLibraryRow;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 451
    return-object v0
.end method

.method private static buildStatus(Landroid/content/Context;Lcom/legacywearable/library/LwLibraryRow;)Landroid/view/View;
    .registers 10

    .line 487
    iget-object v0, p1, Lcom/legacywearable/library/LwLibraryRow;->id:Ljava/lang/String;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_12

    iget-object v0, p1, Lcom/legacywearable/library/LwLibraryRow;->id:Ljava/lang/String;

    sget-object v3, Lcom/legacywearable/library/LwLibraryUi;->sPendingInstallId:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    .line 488
    :goto_13
    iget-object v3, p1, Lcom/legacywearable/library/LwLibraryRow;->id:Ljava/lang/String;

    if-eqz v3, :cond_23

    iget-object v3, p1, Lcom/legacywearable/library/LwLibraryRow;->id:Ljava/lang/String;

    sget-object v4, Lcom/legacywearable/library/LwLibraryUi;->sPendingUninstallId:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_23

    const/4 v3, 0x1

    goto :goto_24

    :cond_23
    const/4 v3, 0x0

    .line 489
    :goto_24
    const/4 v4, 0x2

    if-nez v0, :cond_94

    if-eqz v3, :cond_2a

    goto :goto_94

    .line 509
    :cond_2a
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 511
    nop

    .line 513
    const-string v1, "phone"

    iget-object v2, p1, Lcom/legacywearable/library/LwLibraryRow;->state:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45

    .line 514
    nop

    .line 515
    nop

    .line 516
    const p1, -0xc5c5c2

    const v1, -0x292926

    const-string v2, "Phone only"

    goto :goto_5d

    .line 517
    :cond_45
    const-string v1, "both"

    iget-object p1, p1, Lcom/legacywearable/library/LwLibraryRow;->state:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v1, -0x1

    if-eqz p1, :cond_57

    .line 518
    nop

    .line 519
    const p1, -0xde85bd

    const-string v2, "Both"

    goto :goto_5d

    .line 521
    :cond_57
    nop

    .line 522
    const p1, -0xe0b04a

    const-string v2, "On watch"

    .line 524
    :goto_5d
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 525
    const/high16 v2, 0x41480000    # 12.5f

    invoke-virtual {v0, v4, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 526
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 527
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 528
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 529
    const/16 v1, 0xc

    invoke-static {p0, v1}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {p1, v2}, Lcom/legacywearable/library/LwLibraryUi;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 530
    invoke-static {p0, v1}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result p1

    const/4 v2, 0x3

    invoke-static {p0, v2}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v1}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {p0, v2}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v0, p1, v3, v1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 531
    return-object v0

    .line 490
    :cond_94
    :goto_94
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 491
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 492
    const/16 v3, 0x10

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 493
    new-instance v3, Landroid/widget/ProgressBar;

    invoke-direct {v3, p0}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    .line 494
    invoke-virtual {v3, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 496
    const v1, -0xd6ae3

    :try_start_ac
    invoke-virtual {v3}, Landroid/widget/ProgressBar;->getIndeterminateDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v5, v1, v6}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
    :try_end_b5
    .catch Ljava/lang/Exception; {:try_start_ac .. :try_end_b5} :catch_b6

    .line 499
    goto :goto_b7

    .line 498
    :catch_b6
    move-exception v5

    .line 500
    :goto_b7
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x12

    invoke-static {p0, v6}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {p0, v6}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-direct {v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 501
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 502
    if-eqz v0, :cond_d3

    const-string v0, "Installing\u2026"

    goto :goto_d5

    :cond_d3
    const-string v0, "Uninstalling\u2026"

    :goto_d5
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 503
    const/high16 v0, 0x41500000    # 13.0f

    invoke-virtual {v3, v4, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 504
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 505
    const/16 v0, 0x8

    invoke-static {p0, v0}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v3, p0, v2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 506
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 507
    return-object p1
.end method

.method private static buildTabs(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/view/View;
    .registers 6

    .line 332
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 333
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 334
    const-string v0, "All"

    const-string v1, "all"

    const v2, 0x4c570010    # 5.6361024E7f

    const v3, 0x4c570020    # 5.6361088E7f

    invoke-static {p0, v2, v3, v0, v1}, Lcom/legacywearable/library/LwLibraryUi;->tab(Landroid/content/Context;IILjava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 335
    const-string v0, "Faces"

    const-string v1, "face"

    const v2, 0x4c570011    # 5.6361028E7f

    const v3, 0x4c570021    # 5.6361092E7f

    invoke-static {p0, v2, v3, v0, v1}, Lcom/legacywearable/library/LwLibraryUi;->tab(Landroid/content/Context;IILjava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 336
    const-string v0, "Apps"

    const-string v1, "app"

    const v2, 0x4c570012    # 5.6361032E7f

    const v3, 0x4c570022    # 5.6361096E7f

    invoke-static {p0, v2, v3, v0, v1}, Lcom/legacywearable/library/LwLibraryUi;->tab(Landroid/content/Context;IILjava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 337
    return-object p1
.end method

.method private static checkPendingOps(Landroid/content/Context;)V
    .registers 6

    .line 840
    if-nez p0, :cond_3

    .line 841
    return-void

    .line 843
    :cond_3
    sget-object v0, Lcom/legacywearable/library/LwLibraryUi;->sPendingUninstallId:Ljava/lang/String;

    const-string v1, "LwLibraryUi"

    const/4 v2, 0x0

    if-eqz v0, :cond_59

    .line 844
    invoke-static {p0}, Lcom/legacywearable/library/LwWatchInventory;->load(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v0

    .line 845
    sget-object v3, Lcom/legacywearable/library/LwLibraryUi;->sPendingUninstallId:Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_59

    .line 846
    sget-object v0, Lcom/legacywearable/library/LwLibraryUi;->sPendingUninstallName:Ljava/lang/String;

    if-eqz v0, :cond_25

    sget-object v0, Lcom/legacywearable/library/LwLibraryUi;->sPendingUninstallName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_25

    .line 847
    sget-object v0, Lcom/legacywearable/library/LwLibraryUi;->sPendingUninstallName:Ljava/lang/String;

    goto :goto_27

    :cond_25
    sget-object v0, Lcom/legacywearable/library/LwLibraryUi;->sPendingUninstallId:Ljava/lang/String;

    .line 848
    :goto_27
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Uninstalled "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/legacywearable/library/LwLibraryActions;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 849
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "uninstall confirmed gone: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Lcom/legacywearable/library/LwLibraryUi;->sPendingUninstallId:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 850
    sput-object v2, Lcom/legacywearable/library/LwLibraryUi;->sPendingUninstallId:Ljava/lang/String;

    .line 851
    sput-object v2, Lcom/legacywearable/library/LwLibraryUi;->sPendingUninstallName:Ljava/lang/String;

    .line 854
    :cond_59
    sget-object v0, Lcom/legacywearable/library/LwLibraryUi;->sPendingInstallId:Ljava/lang/String;

    if-eqz v0, :cond_88

    .line 855
    invoke-static {p0}, Lcom/legacywearable/library/LwWatchInventory;->load(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v0

    .line 856
    sget-object v3, Lcom/legacywearable/library/LwLibraryUi;->sPendingInstallId:Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_88

    .line 857
    const-string v0, "Install complete"

    invoke-static {p0, v0}, Lcom/legacywearable/library/LwLibraryActions;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 858
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "install confirmed present: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v0, Lcom/legacywearable/library/LwLibraryUi;->sPendingInstallId:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 859
    sput-object v2, Lcom/legacywearable/library/LwLibraryUi;->sPendingInstallId:Ljava/lang/String;

    .line 862
    :cond_88
    return-void
.end method

.method private static confirm(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 8

    .line 915
    :try_start_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 916
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 917
    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 918
    const/4 v1, 0x0

    const v2, 0x104000a

    if-eqz p4, :cond_28

    .line 919
    if-eqz p3, :cond_16

    goto :goto_1a

    :cond_16
    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    :goto_1a
    new-instance v2, Lcom/legacywearable/library/LwLibraryUi$17;

    invoke-direct {v2, p4}, Lcom/legacywearable/library/LwLibraryUi$17;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 925
    const/high16 p3, 0x1040000

    invoke-virtual {v0, p3, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_2b

    .line 927
    :cond_28
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 929
    :goto_2b
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2e} :catch_2f

    .line 936
    goto :goto_50

    .line 930
    :catch_2f
    move-exception p3

    .line 931
    if-eqz p4, :cond_36

    .line 932
    invoke-interface {p4}, Ljava/lang/Runnable;->run()V

    goto :goto_50

    .line 934
    :cond_36
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, ": "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/legacywearable/library/LwLibraryActions;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 937
    :goto_50
    return-void
.end method

.method private static confirmRemove(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V
    .registers 5

    .line 763
    const-string v0, "both"

    iget-object v1, p2, Lcom/legacywearable/library/LwLibraryRow;->state:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 764
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p2, Lcom/legacywearable/library/LwLibraryRow;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " stays installed on the watch; only the Library copy is deleted."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_35

    .line 765
    :cond_20
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p2, Lcom/legacywearable/library/LwLibraryRow;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " will be deleted from your Library."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 766
    :goto_35
    new-instance v1, Lcom/legacywearable/library/LwLibraryUi$14;

    invoke-direct {v1, p0, p2, p1}, Lcom/legacywearable/library/LwLibraryUi$14;-><init>(Landroid/content/Context;Lcom/legacywearable/library/LwLibraryRow;Landroid/view/View;)V

    const-string p1, "Remove from Library?"

    const-string p2, "Remove"

    invoke-static {p0, p1, v0, p2, v1}, Lcom/legacywearable/library/LwLibraryUi;->confirm(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 773
    return-void
.end method

.method private static dismissPopup()V
    .registers 2

    .line 593
    sget-object v0, Lcom/legacywearable/library/LwLibraryUi;->sPopup:Landroid/widget/PopupWindow;

    .line 594
    const/4 v1, 0x0

    sput-object v1, Lcom/legacywearable/library/LwLibraryUi;->sPopup:Landroid/widget/PopupWindow;

    .line 595
    if-eqz v0, :cond_c

    .line 597
    :try_start_7
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_a} :catch_b

    .line 599
    goto :goto_c

    .line 598
    :catch_b
    move-exception v0

    .line 601
    :cond_c
    :goto_c
    return-void
.end method

.method private static divider(Landroid/content/Context;)Landroid/view/View;
    .registers 5

    .line 401
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 402
    const v1, 0x26d4d4d4

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 403
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 405
    const/16 v2, 0x46

    invoke-static {p0, v2}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v3, 0x10

    invoke-static {p0, v3}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result p0

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, p0, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 406
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 407
    return-object v0
.end method

.method private static doInstall(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V
    .registers 4

    .line 710
    invoke-static {p0, p2}, Lcom/legacywearable/library/LwLibraryActions;->install(Landroid/content/Context;Lcom/legacywearable/library/LwLibraryRow;)Ljava/lang/String;

    move-result-object v0

    .line 711
    if-eqz v0, :cond_d

    .line 712
    invoke-static {p0, v0}, Lcom/legacywearable/library/LwLibraryActions;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 713
    invoke-static {p1, p0}, Lcom/legacywearable/library/LwLibraryUi;->refresh(Landroid/view/View;Landroid/content/Context;)V

    .line 714
    return-void

    .line 716
    :cond_d
    const-string v0, "Install started"

    invoke-static {p0, v0}, Lcom/legacywearable/library/LwLibraryActions;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 717
    iget-object p2, p2, Lcom/legacywearable/library/LwLibraryRow;->id:Ljava/lang/String;

    sput-object p2, Lcom/legacywearable/library/LwLibraryUi;->sPendingInstallId:Ljava/lang/String;

    .line 718
    const/4 p2, 0x0

    sput-object p2, Lcom/legacywearable/library/LwLibraryUi;->sPendingUninstallId:Ljava/lang/String;

    .line 719
    invoke-static {p1, p0}, Lcom/legacywearable/library/LwLibraryUi;->refresh(Landroid/view/View;Landroid/content/Context;)V

    .line 720
    invoke-static {p1, p0}, Lcom/legacywearable/library/LwLibraryUi;->scheduleRefreshPasses(Landroid/view/View;Landroid/content/Context;)V

    .line 721
    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .registers 3

    .line 1000
    int-to-float p1, p1

    .line 1001
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 1000
    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static findRoot(Landroid/view/View;)Landroid/view/View;
    .registers 3

    .line 947
    nop

    .line 948
    :goto_1
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_1b

    .line 949
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    .line 950
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x4c570001    # 5.6360964E7f

    if-ne v0, v1, :cond_19

    .line 951
    return-object p0

    .line 953
    :cond_19
    nop

    .line 954
    goto :goto_1

    .line 955
    :cond_1b
    return-object p0
.end method

.method private static formatSize(J)Ljava/lang/String;
    .registers 5

    .line 807
    const-wide/32 v0, 0x100000

    cmp-long v2, p0, v0

    if-ltz v2, :cond_1e

    .line 808
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v1, 0x4130000000000000L    # 1048576.0

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, p1, v1

    const-string p0, "%.1f MB"

    invoke-static {v0, p0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 810
    :cond_1e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/16 v1, 0x400

    div-long/2addr p0, v1

    const-wide/16 v1, 0x1

    invoke-static {v1, v2, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " KB"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static loadPreview(Landroid/content/Context;Lcom/legacywearable/library/LwLibraryRow;)Landroid/graphics/Bitmap;
    .registers 7

    .line 575
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p1, Lcom/legacywearable/library/LwLibraryRow;->record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    if-eqz v1, :cond_3e

    iget-object v1, p1, Lcom/legacywearable/library/LwLibraryRow;->previewFile:Ljava/lang/String;

    if-eqz v1, :cond_3e

    iget-object v1, p1, Lcom/legacywearable/library/LwLibraryRow;->previewFile:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_12

    goto :goto_3e

    .line 578
    :cond_12
    iget-object p1, p1, Lcom/legacywearable/library/LwLibraryRow;->id:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/samsung/android/gearoplugin/localstore/LocalStore;->previewFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 579
    if-eqz p0, :cond_3d

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_3d

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/32 v3, 0x200000

    cmp-long p1, v1, v3

    if-lez p1, :cond_2c

    goto :goto_3d

    .line 582
    :cond_2c
    new-instance p1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 583
    const/4 v1, 0x2

    iput v1, p1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 584
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_3c
    .catchall {:try_start_1 .. :try_end_3c} :catchall_3f

    return-object p0

    .line 580
    :cond_3d
    :goto_3d
    return-object v0

    .line 576
    :cond_3e
    :goto_3e
    return-object v0

    .line 585
    :catchall_3f
    move-exception p0

    .line 586
    return-object v0
.end method

.method private static normalizeFilter(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 959
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 960
    const-string v0, "face"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_f

    .line 961
    return-object v0

    .line 963
    :cond_f
    const-string v0, "app"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_18

    .line 964
    return-object v0

    .line 966
    :cond_18
    const-string p0, "all"

    return-object p0
.end method

.method public static onActivityResult(Ljava/lang/Object;Landroid/view/View;IILandroid/content/Intent;)V
    .registers 8

    .line 217
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onActivityResult req="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " result="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " data="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p4, :cond_25

    const/4 v2, 0x1

    goto :goto_26

    :cond_25
    const/4 v2, 0x0

    :goto_26
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " root="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-eqz p1, :cond_33

    goto :goto_34

    :cond_33
    const/4 v0, 0x0

    :goto_34
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "LwLibraryUi"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    const/16 p0, 0x4c57

    if-eq p2, p0, :cond_46

    .line 220
    return-void

    .line 222
    :cond_46
    if-nez p1, :cond_4e

    .line 223
    const-string p0, "onActivityResult: rootView null"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    return-void

    .line 226
    :cond_4e
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 227
    const/4 p2, -0x1

    if-eq p3, p2, :cond_5b

    .line 228
    const-string p1, "Import cancelled"

    invoke-static {p0, p1}, Lcom/legacywearable/library/LwLibraryActions;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 229
    return-void

    .line 231
    :cond_5b
    if-nez p4, :cond_63

    .line 232
    const-string p1, "Import failed: no file"

    invoke-static {p0, p1}, Lcom/legacywearable/library/LwLibraryActions;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 233
    return-void

    .line 235
    :cond_63
    const-string p2, "all"

    sput-object p2, Lcom/legacywearable/library/LwLibraryUi;->sFilter:Ljava/lang/String;

    .line 236
    invoke-static {p0, p4}, Lcom/legacywearable/library/LwLibraryActions;->handleImportResult(Landroid/content/Context;Landroid/content/Intent;)Lcom/legacywearable/library/LwLibraryActions$ImportSummary;

    move-result-object p2

    .line 238
    iget p3, p2, Lcom/legacywearable/library/LwLibraryActions$ImportSummary;->ok:I

    const-string p4, "Imported "

    if-lez p3, :cond_89

    iget p3, p2, Lcom/legacywearable/library/LwLibraryActions$ImportSummary;->fail:I

    if-nez p3, :cond_89

    .line 239
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget p2, p2, Lcom/legacywearable/library/LwLibraryActions$ImportSummary;->ok:I

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_fe

    .line 240
    :cond_89
    iget p3, p2, Lcom/legacywearable/library/LwLibraryActions$ImportSummary;->ok:I

    const-string v1, ": "

    const-string v2, ""

    if-lez p3, :cond_d0

    .line 241
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget p4, p2, Lcom/legacywearable/library/LwLibraryActions$ImportSummary;->ok:I

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, ", failed "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget p4, p2, Lcom/legacywearable/library/LwLibraryActions$ImportSummary;->fail:I

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 242
    iget-object p4, p2, Lcom/legacywearable/library/LwLibraryActions$ImportSummary;->lastError:Ljava/lang/String;

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p4

    if-lez p4, :cond_c7

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    iget-object p2, p2, Lcom/legacywearable/library/LwLibraryActions$ImportSummary;->lastError:Ljava/lang/String;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_c7
    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_fe

    .line 244
    :cond_d0
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "Import failed"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 245
    iget-object p4, p2, Lcom/legacywearable/library/LwLibraryActions$ImportSummary;->lastError:Ljava/lang/String;

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p4

    if-lez p4, :cond_f6

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    iget-object p2, p2, Lcom/legacywearable/library/LwLibraryActions$ImportSummary;->lastError:Ljava/lang/String;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_f6
    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 247
    :goto_fe
    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    invoke-static {p0, p2}, Lcom/legacywearable/library/LwLibraryActions;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 249
    invoke-static {p1, p0}, Lcom/legacywearable/library/LwLibraryUi;->refresh(Landroid/view/View;Landroid/content/Context;)V

    .line 250
    return-void
.end method

.method public static onCreateOptionsMenu(Landroid/view/Menu;)V
    .registers 4

    .line 197
    if-nez p0, :cond_3

    .line 198
    return-void

    .line 200
    :cond_3
    const v0, 0x4c570030    # 5.6361152E7f

    const-string v1, "Import"

    const/4 v2, 0x0

    invoke-interface {p0, v2, v0, v2, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object p0

    .line 201
    const/4 v0, 0x2

    invoke-interface {p0, v0}, Landroid/view/MenuItem;->setShowAsAction(I)V

    .line 202
    return-void
.end method

.method public static onCreateView(Ljava/lang/Object;Landroid/content/Context;Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;
    .registers 12

    .line 108
    if-nez p1, :cond_4

    .line 109
    const/4 p0, 0x0

    return-object p0

    .line 111
    :cond_4
    if-eqz p3, :cond_12

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_12

    .line 112
    invoke-static {p3}, Lcom/legacywearable/library/LwLibraryUi;->normalizeFilter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/legacywearable/library/LwLibraryUi;->sFilter:Ljava/lang/String;

    .line 115
    :cond_12
    :try_start_12
    invoke-static {p0, p1}, Lcom/legacywearable/library/LwLibraryUi;->resolveActivity(Ljava/lang/Object;Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    .line 116
    if-eqz p0, :cond_36

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p2

    if-eqz p2, :cond_36

    .line 117
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p0

    const-string p2, "lw_library_type"

    invoke-virtual {p0, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 118
    if-eqz p0, :cond_36

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_36

    .line 119
    invoke-static {p0}, Lcom/legacywearable/library/LwLibraryUi;->normalizeFilter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/legacywearable/library/LwLibraryUi;->sFilter:Ljava/lang/String;
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_36} :catch_37

    .line 123
    :cond_36
    goto :goto_38

    .line 122
    :catch_37
    move-exception p0

    .line 125
    :goto_38
    new-instance p0, Landroid/widget/LinearLayout;

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 126
    const p2, 0x4c570001    # 5.6360964E7f

    invoke-virtual {p0, p2}, Landroid/widget/LinearLayout;->setId(I)V

    .line 127
    const/4 p2, 0x1

    invoke-virtual {p0, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 128
    new-instance p3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p3, v0, v0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    const/high16 p3, -0x1000000

    invoke-virtual {p0, p3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 131
    const/16 p3, 0xc

    invoke-static {p1, p3}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {p1, p3}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 133
    invoke-static {p1, p0}, Lcom/legacywearable/library/LwLibraryUi;->buildTabs(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 135
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 136
    const v2, 0x4c570003    # 5.6360972E7f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setId(I)V

    .line 137
    const/4 v2, 0x2

    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v1, v2, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 138
    const/16 v2, -0x2d86

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 139
    const v2, -0xb5c5f0

    invoke-static {p1, p3}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result p3

    invoke-static {v2, p3}, Lcom/legacywearable/library/LwLibraryUi;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p3

    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 140
    const/16 p3, 0xe

    invoke-static {p1, p3}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v4, 0xa

    invoke-static {p1, v4}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {p1, p3}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result p3

    invoke-static {p1, v4}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v1, v2, v5, p3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 141
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {p3, v0, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 143
    const/16 v4, 0x8

    invoke-static {p1, v4}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v5

    const/4 v6, 0x4

    invoke-static {p1, v6}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {p3, v3, v5, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 144
    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 146
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 148
    new-instance p3, Landroid/widget/ScrollView;

    invoke-direct {p3, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 149
    invoke-virtual {p3, v3}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 150
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v1, v0, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p3, v1}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 152
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 153
    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 154
    invoke-static {p1, v4}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v5

    const/16 v6, 0x18

    invoke-static {p1, v6}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v1, v3, v5, v3, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 156
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 157
    const v6, 0x4c570002    # 5.6360968E7f

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setId(I)V

    .line 158
    invoke-virtual {v5, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 159
    const/16 v6, 0x1a

    invoke-static {p1, v6}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v6

    const v7, -0xe8e8e9

    invoke-static {v7, v6}, Lcom/legacywearable/library/LwLibraryUi;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 160
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v0, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 163
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 164
    const v6, 0x4c570004    # 5.6360976E7f

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setId(I)V

    .line 165
    invoke-virtual {v5, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 166
    invoke-virtual {v5, p2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 167
    const/16 p2, 0x38

    invoke-static {p1, p2}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result p2

    invoke-virtual {v5, v3, p2, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 168
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 169
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v0, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v5, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 172
    invoke-virtual {p3, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 173
    invoke-virtual {p0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 175
    invoke-static {p0, p1}, Lcom/legacywearable/library/LwLibraryUi;->refresh(Landroid/view/View;Landroid/content/Context;)V

    .line 176
    invoke-static {p1, p0}, Lcom/legacywearable/library/LwLibraryUi;->bindInstallReceiver(Landroid/content/Context;Landroid/view/View;)V

    .line 177
    return-object p0
.end method

.method public static onDestroyView(Ljava/lang/Object;Landroid/view/View;)V
    .registers 2

    .line 190
    invoke-static {}, Lcom/legacywearable/library/LwLibraryUi;->dismissPopup()V

    .line 191
    const/4 p0, 0x0

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    goto :goto_c

    :cond_b
    move-object p1, p0

    :goto_c
    invoke-static {p1}, Lcom/legacywearable/library/LwLibraryUi;->unbindInstallReceiver(Landroid/content/Context;)V

    .line 192
    sput-object p0, Lcom/legacywearable/library/LwLibraryUi;->sBoundRoot:Landroid/view/View;

    .line 193
    return-void
.end method

.method public static onOptionsItemSelected(Ljava/lang/Object;Landroid/view/View;Landroid/view/MenuItem;)Z
    .registers 6

    .line 206
    const/4 v0, 0x0

    if-eqz p2, :cond_48

    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result p2

    const v1, 0x4c570030    # 5.6361152E7f

    if-eq p2, v1, :cond_d

    goto :goto_48

    .line 209
    :cond_d
    if-eqz p1, :cond_14

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    goto :goto_15

    :cond_14
    const/4 p1, 0x0

    .line 210
    :goto_15
    invoke-static {p0, p1}, Lcom/legacywearable/library/LwLibraryUi;->resolveActivity(Ljava/lang/Object;Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p1

    .line 211
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Import tapped fragment="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const/4 v1, 0x1

    if-eqz p0, :cond_29

    const/4 v2, 0x1

    goto :goto_2a

    :cond_29
    const/4 v2, 0x0

    :goto_2a
    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, " activity="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    if-eqz p1, :cond_37

    const/4 v0, 0x1

    :cond_37
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "LwLibraryUi"

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    invoke-static {p0, p1}, Lcom/legacywearable/library/LwLibraryActions;->startImport(Ljava/lang/Object;Landroid/app/Activity;)V

    .line 213
    return v1

    .line 207
    :cond_48
    :goto_48
    return v0
.end method

.method public static onResume(Ljava/lang/Object;Landroid/view/View;)V
    .registers 2

    .line 181
    if-nez p1, :cond_3

    .line 182
    return-void

    .line 184
    :cond_3
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 185
    invoke-static {p0, p1}, Lcom/legacywearable/library/LwLibraryUi;->bindInstallReceiver(Landroid/content/Context;Landroid/view/View;)V

    .line 186
    invoke-static {p1, p0}, Lcom/legacywearable/library/LwLibraryUi;->refresh(Landroid/view/View;Landroid/content/Context;)V

    .line 187
    return-void
.end method

.method public static refresh(Landroid/view/View;Landroid/content/Context;)V
    .registers 10

    .line 255
    if-eqz p0, :cond_9d

    if-nez p1, :cond_6

    goto/16 :goto_9d

    .line 258
    :cond_6
    invoke-static {}, Lcom/legacywearable/library/LwLibraryUi;->dismissPopup()V

    .line 259
    const v0, 0x4c570003    # 5.6360972E7f

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 260
    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_29

    .line 261
    invoke-static {p1}, Lcom/legacywearable/library/LwWatchInventory;->isConnected(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_26

    .line 262
    const-string v3, "Watch not connected \u2014 Install and Uninstall need a connection."

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 263
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_29

    .line 265
    :cond_26
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 268
    :cond_29
    :goto_29
    const v0, 0x4c570002    # 5.6360968E7f

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 269
    const v3, 0x4c570004    # 5.6360976E7f

    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 270
    if-nez v0, :cond_3e

    .line 271
    return-void

    .line 273
    :cond_3e
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 276
    :try_start_41
    invoke-static {p1}, Lcom/legacywearable/library/LwLibraryCatalog;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v4
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_41 .. :try_end_45} :catch_46

    .line 280
    goto :goto_52

    .line 277
    :catch_46
    move-exception v4

    .line 278
    const-string v5, "LwLibraryUi"

    const-string v6, "catalog load failed"

    invoke-static {v5, v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 279
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v4

    .line 281
    :goto_52
    invoke-static {p0, v4}, Lcom/legacywearable/library/LwLibraryUi;->updateTabs(Landroid/view/View;Ljava/util/List;)V

    .line 282
    sget-object v5, Lcom/legacywearable/library/LwLibraryUi;->sFilter:Ljava/lang/String;

    invoke-static {v4, v5}, Lcom/legacywearable/library/LwLibraryCatalog;->filter(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object v5

    .line 283
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v6

    .line 284
    if-eqz v6, :cond_64

    const/16 v7, 0x8

    goto :goto_65

    :cond_64
    const/4 v7, 0x0

    :goto_65
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 285
    if-eqz v3, :cond_7c

    .line 286
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 287
    if-eqz v6, :cond_76

    .line 288
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    invoke-static {p1, p0, v3, v4}, Lcom/legacywearable/library/LwLibraryUi;->buildEmpty(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;Z)V

    .line 290
    :cond_76
    if-eqz v6, :cond_79

    const/4 v1, 0x0

    :cond_79
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 292
    :cond_7c
    nop

    :goto_7d
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_9c

    .line 293
    if-lez v2, :cond_8c

    .line 294
    invoke-static {p1}, Lcom/legacywearable/library/LwLibraryUi;->divider(Landroid/content/Context;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 296
    :cond_8c
    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/legacywearable/library/LwLibraryRow;

    invoke-static {p1, p0, v1}, Lcom/legacywearable/library/LwLibraryUi;->buildRow(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 292
    add-int/lit8 v2, v2, 0x1

    goto :goto_7d

    .line 298
    :cond_9c
    return-void

    .line 256
    :cond_9d
    :goto_9d
    return-void
.end method

.method private static resolveActivity(Ljava/lang/Object;Landroid/content/Context;)Landroid/app/Activity;
    .registers 6

    .line 970
    if-eqz p0, :cond_1e

    .line 972
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getActivity"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 973
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_1c

    .line 974
    check-cast p0, Landroid/app/Activity;
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_1b} :catch_1d

    return-object p0

    .line 977
    :cond_1c
    goto :goto_1e

    .line 976
    :catch_1d
    move-exception p0

    .line 979
    :cond_1e
    :goto_1e
    invoke-static {p1}, Lcom/legacywearable/library/LwLibraryUi;->tryActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    return-object p0
.end method

.method private static round(II)Landroid/graphics/drawable/GradientDrawable;
    .registers 3

    .line 940
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 941
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 942
    int-to-float p0, p1

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 943
    return-object v0
.end method

.method private static runUninstall(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V
    .registers 4

    .line 748
    invoke-static {p0, p2}, Lcom/legacywearable/library/LwLibraryActions;->uninstall(Landroid/content/Context;Lcom/legacywearable/library/LwLibraryRow;)Ljava/lang/String;

    move-result-object v0

    .line 749
    if-eqz v0, :cond_d

    .line 750
    invoke-static {p0, v0}, Lcom/legacywearable/library/LwLibraryActions;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 751
    invoke-static {p1, p0}, Lcom/legacywearable/library/LwLibraryUi;->refresh(Landroid/view/View;Landroid/content/Context;)V

    .line 752
    return-void

    .line 754
    :cond_d
    const-string v0, "Uninstall started"

    invoke-static {p0, v0}, Lcom/legacywearable/library/LwLibraryActions;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 755
    iget-object v0, p2, Lcom/legacywearable/library/LwLibraryRow;->id:Ljava/lang/String;

    sput-object v0, Lcom/legacywearable/library/LwLibraryUi;->sPendingUninstallId:Ljava/lang/String;

    .line 756
    iget-object p2, p2, Lcom/legacywearable/library/LwLibraryRow;->name:Ljava/lang/String;

    sput-object p2, Lcom/legacywearable/library/LwLibraryUi;->sPendingUninstallName:Ljava/lang/String;

    .line 757
    const/4 p2, 0x0

    sput-object p2, Lcom/legacywearable/library/LwLibraryUi;->sPendingInstallId:Ljava/lang/String;

    .line 758
    invoke-static {p1, p0}, Lcom/legacywearable/library/LwLibraryUi;->refresh(Landroid/view/View;Landroid/content/Context;)V

    .line 759
    invoke-static {p1, p0}, Lcom/legacywearable/library/LwLibraryUi;->scheduleRefreshPasses(Landroid/view/View;Landroid/content/Context;)V

    .line 760
    return-void
.end method

.method private static scheduleRefreshPasses(Landroid/view/View;Landroid/content/Context;)V
    .registers 11

    .line 816
    const/16 v0, 0x4650

    const/16 v1, 0x7530

    const/16 v2, 0x7d0

    const/16 v3, 0x1388

    const/16 v4, 0x2710

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    .line 817
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_10
    const/4 v3, 0x5

    if-ge v2, v3, :cond_2a

    .line 818
    add-int/lit8 v3, v2, 0x1

    .line 819
    const/4 v4, 0x4

    if-ne v2, v4, :cond_1a

    const/4 v4, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v4, 0x0

    .line 820
    :goto_1b
    sget-object v5, Lcom/legacywearable/library/LwLibraryUi;->sHandler:Landroid/os/Handler;

    new-instance v6, Lcom/legacywearable/library/LwLibraryUi$15;

    invoke-direct {v6, v3, p1, v4, p0}, Lcom/legacywearable/library/LwLibraryUi$15;-><init>(ILandroid/content/Context;ZLandroid/view/View;)V

    aget v2, v0, v2

    int-to-long v7, v2

    invoke-virtual {v5, v6, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 817
    move v2, v3

    goto :goto_10

    .line 836
    :cond_2a
    return-void
.end method

.method private static showDetails(Landroid/content/Context;Lcom/legacywearable/library/LwLibraryRow;)V
    .registers 9

    .line 776
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 777
    const-string v1, "Package: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/legacywearable/library/LwLibraryRow;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 778
    const-string v1, "Status: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/legacywearable/library/LwLibraryRow;->stateLabel()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 779
    iget-object v1, p1, Lcom/legacywearable/library/LwLibraryRow;->version:Ljava/lang/String;

    if-eqz v1, :cond_42

    iget-object v1, p1, Lcom/legacywearable/library/LwLibraryRow;->version:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_42

    .line 780
    const-string v1, "Version: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p1, Lcom/legacywearable/library/LwLibraryRow;->version:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 782
    :cond_42
    iget-object v1, p1, Lcom/legacywearable/library/LwLibraryRow;->record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    if-eqz v1, :cond_c4

    .line 783
    iget-object v1, p1, Lcom/legacywearable/library/LwLibraryRow;->record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    iget-wide v3, v1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->sizeBytes:J

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-lez v1, :cond_65

    .line 784
    const-string v1, "Size: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p1, Lcom/legacywearable/library/LwLibraryRow;->record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    iget-wide v3, v3, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->sizeBytes:J

    invoke-static {v3, v4}, Lcom/legacywearable/library/LwLibraryUi;->formatSize(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 786
    :cond_65
    iget-object v1, p1, Lcom/legacywearable/library/LwLibraryRow;->record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    iget-object v1, v1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->fileName:Ljava/lang/String;

    if-eqz v1, :cond_86

    iget-object v1, p1, Lcom/legacywearable/library/LwLibraryRow;->record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    iget-object v1, v1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->fileName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_86

    .line 787
    const-string v1, "File: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p1, Lcom/legacywearable/library/LwLibraryRow;->record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    iget-object v3, v3, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->fileName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 789
    :cond_86
    iget-object v1, p1, Lcom/legacywearable/library/LwLibraryRow;->record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    iget-object v1, v1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->lastInstallStatus:Ljava/lang/String;

    .line 790
    if-eqz v1, :cond_c3

    const-string v3, "none"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c3

    .line 791
    const-string v3, "Last install: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 792
    iget-object v1, p1, Lcom/legacywearable/library/LwLibraryRow;->record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    iget-object v1, v1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->lastInstallError:Ljava/lang/String;

    if-eqz v1, :cond_c0

    iget-object v1, p1, Lcom/legacywearable/library/LwLibraryRow;->record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    iget-object v1, v1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->lastInstallError:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_c0

    .line 793
    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p1, Lcom/legacywearable/library/LwLibraryRow;->record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    iget-object v3, v3, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->lastInstallError:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v3, 0x29

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 795
    :cond_c0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 797
    :cond_c3
    goto :goto_c9

    .line 798
    :cond_c4
    const-string v1, "No Library file (installed on the watch only)\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 800
    :goto_c9
    iget-object v1, p1, Lcom/legacywearable/library/LwLibraryRow;->compatWarning:Ljava/lang/String;

    if-eqz v1, :cond_e4

    iget-object v1, p1, Lcom/legacywearable/library/LwLibraryRow;->compatWarning:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_e4

    .line 801
    const-string v1, "Note: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p1, Lcom/legacywearable/library/LwLibraryRow;->compatWarning:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 803
    :cond_e4
    iget-object p1, p1, Lcom/legacywearable/library/LwLibraryRow;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, p1, v0, v1, v1}, Lcom/legacywearable/library/LwLibraryUi;->confirm(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 804
    return-void
.end method

.method private static showPopup(Landroid/content/Context;Landroid/view/View;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V
    .registers 20

    .line 604
    move-object/from16 v0, p0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move-object/from16 v8, p3

    invoke-static {}, Lcom/legacywearable/library/LwLibraryUi;->dismissPopup()V

    .line 605
    iget-object v1, v8, Lcom/legacywearable/library/LwLibraryRow;->id:Ljava/lang/String;

    if-eqz v1, :cond_42

    iget-object v1, v8, Lcom/legacywearable/library/LwLibraryRow;->id:Ljava/lang/String;

    sget-object v2, Lcom/legacywearable/library/LwLibraryUi;->sPendingInstallId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_23

    iget-object v1, v8, Lcom/legacywearable/library/LwLibraryRow;->id:Ljava/lang/String;

    sget-object v2, Lcom/legacywearable/library/LwLibraryUi;->sPendingUninstallId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_42

    .line 606
    :cond_23
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Working on "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v8, Lcom/legacywearable/library/LwLibraryRow;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/legacywearable/library/LwLibraryActions;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 607
    return-void

    .line 609
    :cond_42
    invoke-static {v0}, Lcom/legacywearable/library/LwWatchInventory;->isConnected(Landroid/content/Context;)Z

    move-result v9

    .line 610
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 611
    const/4 v10, 0x1

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 612
    const v2, -0xd4d4d1

    const/16 v11, 0x10

    invoke-static {v0, v11}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {v2, v3}, Lcom/legacywearable/library/LwLibraryUi;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 613
    const/4 v12, 0x6

    invoke-static {v0, v12}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {v0, v12}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v3

    const/4 v13, 0x0

    invoke-virtual {v1, v13, v2, v13, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 615
    const-string v2, "phone"

    iget-object v3, v8, Lcom/legacywearable/library/LwLibraryRow;->state:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 616
    const-string v3, "watch"

    iget-object v4, v8, Lcom/legacywearable/library/LwLibraryRow;->state:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8b

    iget-object v3, v8, Lcom/legacywearable/library/LwLibraryRow;->state:Ljava/lang/String;

    .line 617
    const-string v4, "both"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_89

    goto :goto_8b

    :cond_89
    const/4 v14, 0x0

    goto :goto_8c

    :cond_8b
    :goto_8b
    const/4 v14, 0x1

    .line 618
    :goto_8c
    invoke-virtual {v8}, Lcom/legacywearable/library/LwLibraryRow;->hasLocalFile()Z

    move-result v15

    .line 620
    if-eqz v2, :cond_a1

    .line 621
    xor-int/lit8 v4, v9, 0x1

    new-instance v5, Lcom/legacywearable/library/LwLibraryUi$5;

    invoke-direct {v5, v0, v6, v8}, Lcom/legacywearable/library/LwLibraryUi$5;-><init>(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V

    const-string v2, "Install"

    const v3, -0x50506

    invoke-static/range {v0 .. v5}, Lcom/legacywearable/library/LwLibraryUi;->addMenuItem(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;IZLjava/lang/Runnable;)V

    .line 627
    :cond_a1
    if-eqz v14, :cond_b2

    .line 628
    xor-int/lit8 v4, v9, 0x1

    new-instance v5, Lcom/legacywearable/library/LwLibraryUi$6;

    invoke-direct {v5, v0, v6, v8}, Lcom/legacywearable/library/LwLibraryUi$6;-><init>(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V

    const-string v2, "Uninstall from watch"

    const v3, -0x50506

    invoke-static/range {v0 .. v5}, Lcom/legacywearable/library/LwLibraryUi;->addMenuItem(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;IZLjava/lang/Runnable;)V

    .line 634
    :cond_b2
    if-eqz v15, :cond_cf

    .line 635
    new-instance v5, Lcom/legacywearable/library/LwLibraryUi$7;

    invoke-direct {v5, v0, v8}, Lcom/legacywearable/library/LwLibraryUi$7;-><init>(Landroid/content/Context;Lcom/legacywearable/library/LwLibraryRow;)V

    const-string v2, "Export file"

    const v3, -0x50506

    const/4 v4, 0x0

    invoke-static/range {v0 .. v5}, Lcom/legacywearable/library/LwLibraryUi;->addMenuItem(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;IZLjava/lang/Runnable;)V

    .line 643
    new-instance v5, Lcom/legacywearable/library/LwLibraryUi$8;

    invoke-direct {v5, v0, v6, v8}, Lcom/legacywearable/library/LwLibraryUi$8;-><init>(Landroid/content/Context;Landroid/view/View;Lcom/legacywearable/library/LwLibraryRow;)V

    const-string v2, "Remove from Library"

    const v3, -0x94a2

    invoke-static/range {v0 .. v5}, Lcom/legacywearable/library/LwLibraryUi;->addMenuItem(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;IZLjava/lang/Runnable;)V

    .line 649
    :cond_cf
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 650
    const v3, 0x26d4d4d4

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 651
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 653
    const/16 v6, 0xc

    invoke-static {v0, v6}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v4

    const/4 v5, 0x4

    invoke-static {v0, v5}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {v0, v6}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-static {v0, v5}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v3, v4, v9, v14, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 654
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 655
    new-instance v5, Lcom/legacywearable/library/LwLibraryUi$9;

    invoke-direct {v5, v0, v8}, Lcom/legacywearable/library/LwLibraryUi$9;-><init>(Landroid/content/Context;Lcom/legacywearable/library/LwLibraryRow;)V

    const-string v2, "Details"

    const v3, -0x757576

    const/4 v4, 0x0

    invoke-static/range {v0 .. v5}, Lcom/legacywearable/library/LwLibraryUi;->addMenuItem(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;IZLjava/lang/Runnable;)V

    .line 661
    const/16 v2, 0x104

    invoke-static {v0, v2}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v2

    .line 662
    new-instance v3, Landroid/widget/PopupWindow;

    const/4 v4, -0x2

    invoke-direct {v3, v1, v2, v4, v10}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    .line 663
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v13}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v3, v1}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 664
    invoke-virtual {v3, v10}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 665
    invoke-static {v0, v6}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v3, v1}, Landroid/widget/PopupWindow;->setElevation(F)V

    .line 666
    const v1, -0xd5d5d3

    invoke-virtual {v7, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 667
    new-instance v1, Lcom/legacywearable/library/LwLibraryUi$10;

    invoke-direct {v1, v7, v3}, Lcom/legacywearable/library/LwLibraryUi$10;-><init>(Landroid/view/View;Landroid/widget/PopupWindow;)V

    invoke-virtual {v3, v1}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    .line 675
    sput-object v3, Lcom/legacywearable/library/LwLibraryUi;->sPopup:Landroid/widget/PopupWindow;

    .line 677
    :try_start_136
    invoke-virtual {v7}, Landroid/view/View;->getWidth()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-static {v0, v11}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v2

    sub-int/2addr v1, v2

    invoke-static {v13, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 679
    invoke-static {v0, v12}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v0

    neg-int v0, v0

    invoke-virtual {v3, v7, v1, v0}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;II)V
    :try_end_14c
    .catch Ljava/lang/Exception; {:try_start_136 .. :try_end_14c} :catch_14d

    .line 683
    goto :goto_158

    .line 680
    :catch_14d
    move-exception v0

    .line 681
    const-string v1, "LwLibraryUi"

    const-string v2, "popup failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 682
    const/4 v0, 0x0

    sput-object v0, Lcom/legacywearable/library/LwLibraryUi;->sPopup:Landroid/widget/PopupWindow;

    .line 684
    :goto_158
    return-void
.end method

.method private static styleTab(Landroid/view/View;IILjava/lang/String;IZ)V
    .registers 6

    .line 388
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 389
    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 390
    if-eqz p1, :cond_36

    .line 391
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "  "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 392
    if-eqz p5, :cond_2c

    const p2, -0x50506

    goto :goto_2f

    :cond_2c
    const p2, -0x757576

    :goto_2f
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 393
    const/4 p2, 0x0

    invoke-virtual {p1, p2, p5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 395
    :cond_36
    if-eqz p0, :cond_42

    .line 396
    if-eqz p5, :cond_3e

    const p1, -0xd6ae3

    goto :goto_3f

    :cond_3e
    const/4 p1, 0x0

    :goto_3f
    invoke-virtual {p0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 398
    :cond_42
    return-void
.end method

.method private static subtitle(Lcom/legacywearable/library/LwLibraryRow;)Ljava/lang/CharSequence;
    .registers 6

    .line 455
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 456
    invoke-virtual {p0}, Lcom/legacywearable/library/LwLibraryRow;->isFace()Z

    move-result v1

    if-eqz v1, :cond_11

    .line 457
    const-string v1, "Face"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_26

    .line 458
    :cond_11
    const-string v1, "ime"

    iget-object v2, p0, Lcom/legacywearable/library/LwLibraryRow;->watchKind:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    .line 459
    const-string v1, "Keyboard"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_26

    .line 461
    :cond_21
    const-string v1, "App"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 463
    :goto_26
    iget-object v1, p0, Lcom/legacywearable/library/LwLibraryRow;->version:Ljava/lang/String;

    if-eqz v1, :cond_3d

    iget-object v1, p0, Lcom/legacywearable/library/LwLibraryRow;->version:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3d

    .line 464
    const-string v1, " \u00b7 v"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/legacywearable/library/LwLibraryRow;->version:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 466
    :cond_3d
    iget-boolean v1, p0, Lcom/legacywearable/library/LwLibraryRow;->preload:Z

    if-eqz v1, :cond_46

    .line 467
    const-string v1, " \u00b7 built-in"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 469
    :cond_46
    nop

    .line 470
    iget-object v1, p0, Lcom/legacywearable/library/LwLibraryRow;->record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    if-eqz v1, :cond_59

    iget-object v1, p0, Lcom/legacywearable/library/LwLibraryRow;->record:Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;

    iget-object v1, v1, Lcom/samsung/android/gearoplugin/localstore/LocalPackageRecord;->lastInstallStatus:Ljava/lang/String;

    .line 471
    const-string v2, "failed"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_59

    const/4 v1, 0x1

    goto :goto_5a

    :cond_59
    const/4 v1, 0x0

    .line 472
    :goto_5a
    if-eqz v1, :cond_5f

    .line 473
    const-string p0, " \u00b7 Install failed"

    goto :goto_83

    .line 474
    :cond_5f
    iget-object v2, p0, Lcom/legacywearable/library/LwLibraryRow;->compatWarning:Ljava/lang/String;

    if-eqz v2, :cond_81

    iget-object v2, p0, Lcom/legacywearable/library/LwLibraryRow;->compatWarning:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_81

    .line 475
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object p0, p0, Lcom/legacywearable/library/LwLibraryRow;->compatWarning:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_83

    .line 477
    :cond_81
    const-string p0, ""

    :goto_83
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_8e

    .line 478
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 480
    :cond_8e
    new-instance v2, Landroid/text/SpannableString;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 481
    new-instance p0, Landroid/text/style/ForegroundColorSpan;

    if-eqz v1, :cond_b0

    const v1, -0x94a2

    goto :goto_b2

    :cond_b0
    const/16 v1, -0x48b3

    :goto_b2
    invoke-direct {p0, v1}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    .line 482
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    invoke-virtual {v2}, Landroid/text/SpannableString;->length()I

    move-result v1

    .line 481
    const/16 v3, 0x21

    invoke-virtual {v2, p0, v0, v1, v3}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 483
    return-object v2
.end method

.method private static tab(Landroid/content/Context;IILjava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .registers 10

    .line 341
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 342
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 343
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    const/4 v4, -0x2

    invoke-direct {v1, v3, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 344
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 345
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setId(I)V

    .line 346
    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 347
    const/4 p1, 0x2

    const/high16 p3, 0x41800000    # 16.0f

    invoke-virtual {v1, p1, p3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 348
    const/16 p1, 0x11

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 349
    const/16 p1, 0xe

    invoke-static {p0, p1}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result p1

    const/16 p3, 0xa

    invoke-static {p0, p3}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result p3

    invoke-virtual {v1, v3, p1, v3, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 350
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    invoke-direct {p1, p3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 352
    new-instance p1, Landroid/view/View;

    invoke-direct {p1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 353
    invoke-virtual {p1, p2}, Landroid/view/View;->setId(I)V

    .line 354
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    .line 355
    const/4 v1, 0x3

    invoke-static {p0, v1}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-direct {p2, p3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 356
    const/16 p3, 0x12

    invoke-static {p0, p3}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {p0, p3}, Lcom/legacywearable/library/LwLibraryUi;->dp(Landroid/content/Context;I)I

    move-result p3

    invoke-virtual {p2, v1, v3, p3, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 357
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 358
    new-instance p1, Lcom/legacywearable/library/LwLibraryUi$2;

    invoke-direct {p1, p4, p0}, Lcom/legacywearable/library/LwLibraryUi$2;-><init>(Ljava/lang/String;Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 365
    return-object v0
.end method

.method private static tryActivity(Landroid/content/Context;)Landroid/app/Activity;
    .registers 5

    .line 983
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_7

    .line 984
    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 986
    :cond_7
    if-eqz p0, :cond_2b

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eq v0, p0, :cond_2b

    .line 988
    :try_start_f
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getBaseContext"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 989
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 990
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_29

    .line 991
    check-cast p0, Landroid/app/Activity;
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_28} :catch_2a

    return-object p0

    .line 994
    :cond_29
    goto :goto_2b

    .line 993
    :catch_2a
    move-exception p0

    .line 996
    :cond_2b
    :goto_2b
    const/4 p0, 0x0

    return-object p0
.end method

.method private static unbindInstallReceiver(Landroid/content/Context;)V
    .registers 3

    .line 897
    sget-object v0, Lcom/legacywearable/library/LwLibraryUi;->sInstallReceiver:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_5

    .line 898
    return-void

    .line 901
    :cond_5
    const/4 v0, 0x0

    if-eqz p0, :cond_f

    :try_start_8
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_10

    .line 905
    :catch_d
    move-exception p0

    goto :goto_18

    .line 901
    :cond_f
    move-object p0, v0

    .line 902
    :goto_10
    if-eqz p0, :cond_17

    .line 903
    sget-object v1, Lcom/legacywearable/library/LwLibraryUi;->sInstallReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_17} :catch_d

    .line 906
    :cond_17
    nop

    .line 907
    :goto_18
    sput-object v0, Lcom/legacywearable/library/LwLibraryUi;->sInstallReceiver:Landroid/content/BroadcastReceiver;

    .line 908
    return-void
.end method

.method private static updateTabs(Landroid/view/View;Ljava/util/List;)V
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Lcom/legacywearable/library/LwLibraryRow;",
            ">;)V"
        }
    .end annotation

    .line 369
    nop

    .line 370
    nop

    .line 371
    const/4 v0, 0x0

    const/4 v5, 0x0

    const/4 v10, 0x0

    :goto_5
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v1

    const-string v7, "app"

    const-string v2, "face"

    if-ge v0, v1, :cond_3a

    .line 372
    move-object/from16 v1, p1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/legacywearable/library/LwLibraryRow;

    .line 373
    if-eqz v3, :cond_37

    iget-object v4, v3, Lcom/legacywearable/library/LwLibraryRow;->name:Ljava/lang/String;

    if-eqz v4, :cond_37

    iget-object v4, v3, Lcom/legacywearable/library/LwLibraryRow;->name:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_26

    .line 374
    goto :goto_37

    .line 376
    :cond_26
    invoke-virtual {v3, v2}, Lcom/legacywearable/library/LwLibraryRow;->matchesFilter(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2f

    .line 377
    add-int/lit8 v5, v5, 0x1

    goto :goto_37

    .line 378
    :cond_2f
    invoke-virtual {v3, v7}, Lcom/legacywearable/library/LwLibraryRow;->matchesFilter(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_37

    .line 379
    add-int/lit8 v10, v10, 0x1

    .line 371
    :cond_37
    :goto_37
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 382
    :cond_3a
    add-int v15, v5, v10

    const-string v0, "all"

    sget-object v1, Lcom/legacywearable/library/LwLibraryUi;->sFilter:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    const v12, 0x4c570010    # 5.6361024E7f

    const v13, 0x4c570020    # 5.6361088E7f

    const-string v14, "All"

    move-object/from16 v11, p0

    invoke-static/range {v11 .. v16}, Lcom/legacywearable/library/LwLibraryUi;->styleTab(Landroid/view/View;IILjava/lang/String;IZ)V

    .line 383
    sget-object v0, Lcom/legacywearable/library/LwLibraryUi;->sFilter:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const v2, 0x4c570011    # 5.6361028E7f

    const v3, 0x4c570021    # 5.6361092E7f

    const-string v4, "Faces"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v6}, Lcom/legacywearable/library/LwLibraryUi;->styleTab(Landroid/view/View;IILjava/lang/String;IZ)V

    .line 384
    sget-object v0, Lcom/legacywearable/library/LwLibraryUi;->sFilter:Ljava/lang/String;

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    const v7, 0x4c570012    # 5.6361032E7f

    const v8, 0x4c570022    # 5.6361096E7f

    const-string v9, "Apps"

    move-object/from16 v6, p0

    invoke-static/range {v6 .. v11}, Lcom/legacywearable/library/LwLibraryUi;->styleTab(Landroid/view/View;IILjava/lang/String;IZ)V

    .line 385
    return-void
.end method
