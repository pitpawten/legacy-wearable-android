.class public Lcom/legacywearable/perm/LwPermsActivity;
.super Landroid/app/Activity;
.source "LwPermsActivity.java"


# static fields
.field public static final EXTRA_CHAIN_ACTIVITY:Ljava/lang/String; = "lw_chain_activity"

.field public static final EXTRA_CHAIN_PACKAGE:Ljava/lang/String; = "lw_chain_package"

.field public static final EXTRA_NEXT_ACTIVITY:Ljava/lang/String; = "lw_next_activity"

.field public static final EXTRA_NEXT_PACKAGE:Ljava/lang/String; = "lw_next_package"

.field public static final EXTRA_OPEN_WATCHMANAGER:Ljava/lang/String; = "lw_open_watchmanager"

.field public static final EXTRA_RETURN_TO_CALLER:Ljava/lang/String; = "lw_return_to_caller"

.field public static final EXTRA_STEP_INDEX:Ljava/lang/String; = "lw_step_index"

.field public static final EXTRA_STEP_TOTAL:Ljava/lang/String; = "lw_step_total"

.field private static final REQ:I = 0x4c57

.field private static final REQ_SMS:I = 0x4c53


# instance fields
.field private awaitingResult:Z

.field private finishingFlow:Z

.field private statusLine:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/legacywearable/perm/LwPermsActivity;)V
    .registers 1

    .line 27
    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->ask()V

    return-void
.end method

.method static synthetic access$100(Lcom/legacywearable/perm/LwPermsActivity;)V
    .registers 1

    .line 27
    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->openAppSettings()V

    return-void
.end method

.method static synthetic access$200(Lcom/legacywearable/perm/LwPermsActivity;)Z
    .registers 1

    .line 27
    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->returnToCaller()Z

    move-result p0

    return p0
.end method

.method private ask()V
    .registers 8

    .line 234
    iget-boolean v0, p0, Lcom/legacywearable/perm/LwPermsActivity;->awaitingResult:Z

    if-eqz v0, :cond_5

    return-void

    .line 236
    :cond_5
    invoke-static {p0}, Lcom/legacywearable/perm/LwRuntimePerms;->missingAsk(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 237
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 238
    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->askSmsIfNeeded()Z

    move-result v0

    if-eqz v0, :cond_16

    return-void

    .line 239
    :cond_16
    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->continueFlow()V

    .line 240
    return-void

    .line 242
    :cond_1a
    nop

    .line 243
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, "lw_asked_once"

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_4d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 244
    invoke-virtual {p0, v2}, Lcom/legacywearable/perm/LwPermsActivity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_4c

    .line 245
    invoke-virtual {p0, v2}, Lcom/legacywearable/perm/LwPermsActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_4c

    .line 246
    iget-boolean v2, p0, Lcom/legacywearable/perm/LwPermsActivity;->awaitingResult:Z

    if-nez v2, :cond_49

    invoke-virtual {p0, v5}, Lcom/legacywearable/perm/LwPermsActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_4c

    .line 247
    :cond_49
    nop

    .line 248
    move v1, v4

    goto :goto_4e

    .line 251
    :cond_4c
    goto :goto_1f

    .line 243
    :cond_4d
    move v1, v5

    .line 252
    :goto_4e
    invoke-virtual {p0, v5}, Lcom/legacywearable/perm/LwPermsActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 253
    if-eqz v1, :cond_6c

    .line 254
    const-string v0, "Enable the listed permissions in App info, then return here."

    invoke-static {p0, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 256
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 257
    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->openAppSettings()V

    .line 258
    return-void

    .line 260
    :cond_6c
    iput-boolean v4, p0, Lcom/legacywearable/perm/LwPermsActivity;->awaitingResult:Z

    .line 261
    new-array v1, v5, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const/16 v1, 0x4c57

    invoke-virtual {p0, v0, v1}, Lcom/legacywearable/perm/LwPermsActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 262
    return-void
.end method

.method private askSmsIfNeeded()Z
    .registers 6

    .line 266
    const-string v0, "com.legacywearable.gearoplugin"

    invoke-virtual {p0}, Lcom/legacywearable/perm/LwPermsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_e

    return v1

    .line 267
    :cond_e
    invoke-static {p0}, Lcom/legacywearable/perm/LwRuntimePerms;->missingSms(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 268
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_19

    return v1

    .line 269
    :cond_19
    invoke-virtual {p0, v1}, Lcom/legacywearable/perm/LwPermsActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "lw_sms_asked_once"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_26

    .line 271
    return v1

    .line 273
    :cond_26
    invoke-virtual {p0, v1}, Lcom/legacywearable/perm/LwPermsActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 274
    iput-boolean v4, p0, Lcom/legacywearable/perm/LwPermsActivity;->awaitingResult:Z

    .line 275
    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const/16 v1, 0x4c53

    invoke-virtual {p0, v0, v1}, Lcom/legacywearable/perm/LwPermsActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 276
    return v4
.end method

.method private bodyCopy()Ljava/lang/String;
    .registers 7

    .line 164
    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->isAccessory()Z

    move-result v0

    const-string v1, "com.legacywearable.gearoplugin"

    if-eqz v0, :cond_b

    .line 165
    const-string v0, "Nearby devices / Bluetooth, Location, and Notifications"

    goto :goto_1a

    .line 166
    :cond_b
    invoke-virtual {p0}, Lcom/legacywearable/perm/LwPermsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 167
    const-string v0, "Nearby devices / Bluetooth, Location (While using the app), Phone, Notifications, contacts, call logs, calendar, microphone, photos and media, and reading SMS (asked after the other prompts)"

    goto :goto_1a

    .line 169
    :cond_18
    const-string v0, "Nearby devices / Bluetooth, Location (While using the app), Phone, and Notifications"

    .line 171
    :goto_1a
    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->returnToCaller()Z

    move-result v2

    const-string v3, ".\n\nTap Continue and choose Allow on every system prompt."

    const/4 v4, 0x1

    if-eqz v2, :cond_63

    .line 172
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Grant permissions for this component, then you will return to Manager"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 173
    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->stepTotal()I

    move-result v5

    if-le v5, v4, :cond_37

    const-string v4, " for the next install step."

    goto :goto_39

    :cond_37
    const-string v4, "."

    :goto_39
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\n\nNeeds: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 175
    invoke-virtual {p0}, Lcom/legacywearable/perm/LwPermsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_58

    .line 176
    const-string v1, "\n\nFor background weather and Find my phone, later set Location to \u201cAllow all the time\u201d in this component\u2019s app settings."

    goto :goto_5a

    .line 177
    :cond_58
    const-string v1, ""

    :goto_5a
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 172
    return-object v0

    .line 179
    :cond_63
    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->stepTotal()I

    move-result v1

    const-string v2, "Needs: "

    if-le v1, v4, :cond_9f

    .line 180
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".\n\nThis is step "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->stepIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " of "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->stepTotal()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u2014 one screen per suite component.\n\nTap Continue and choose Allow on every system prompt."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 183
    :cond_9f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private buildUi()Landroid/view/View;
    .registers 10

    .line 72
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 73
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 74
    const/high16 v2, -0x1000000

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 75
    const/16 v2, 0x1c

    invoke-direct {p0, v2}, Lcom/legacywearable/perm/LwPermsActivity;->dp(I)I

    move-result v3

    .line 76
    invoke-virtual {v0, v3, v3, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 77
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 79
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 80
    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->componentTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 81
    const/4 v3, -0x1

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 82
    const/high16 v4, 0x41c00000    # 24.0f

    const/4 v5, 0x2

    invoke-virtual {v1, v5, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 83
    const/16 v4, 0x24

    invoke-direct {p0, v4}, Lcom/legacywearable/perm/LwPermsActivity;->dp(I)I

    move-result v4

    const/16 v6, 0x8

    invoke-direct {p0, v6}, Lcom/legacywearable/perm/LwPermsActivity;->dp(I)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v1, v7, v4, v7, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 84
    invoke-static {}, Lcom/legacywearable/perm/LwPermsActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 87
    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->stepSubtitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 88
    const v4, -0x1f1f20

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 89
    const/high16 v4, 0x41700000    # 15.0f

    invoke-virtual {v1, v5, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 90
    const/16 v6, 0x10

    invoke-direct {p0, v6}, Lcom/legacywearable/perm/LwPermsActivity;->dp(I)I

    move-result v8

    invoke-virtual {v1, v7, v7, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 91
    invoke-static {}, Lcom/legacywearable/perm/LwPermsActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v0, v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 94
    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->bodyCopy()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 95
    const v8, -0x4f4f50

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 96
    invoke-virtual {v1, v5, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 97
    const/4 v4, 0x3

    invoke-direct {p0, v4}, Lcom/legacywearable/perm/LwPermsActivity;->dp(I)I

    move-result v4

    int-to-float v4, v4

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-virtual {v1, v4, v8}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 98
    invoke-static {}, Lcom/legacywearable/perm/LwPermsActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 100
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/legacywearable/perm/LwPermsActivity;->statusLine:Landroid/widget/TextView;

    .line 101
    iget-object v1, p0, Lcom/legacywearable/perm/LwPermsActivity;->statusLine:Landroid/widget/TextView;

    const/16 v4, -0x48b3

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 102
    iget-object v1, p0, Lcom/legacywearable/perm/LwPermsActivity;->statusLine:Landroid/widget/TextView;

    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v1, v5, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 103
    iget-object v1, p0, Lcom/legacywearable/perm/LwPermsActivity;->statusLine:Landroid/widget/TextView;

    invoke-direct {p0, v6}, Lcom/legacywearable/perm/LwPermsActivity;->dp(I)I

    move-result v4

    invoke-virtual {v1, v7, v4, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 104
    iget-object v1, p0, Lcom/legacywearable/perm/LwPermsActivity;->statusLine:Landroid/widget/TextView;

    invoke-direct {p0, v5}, Lcom/legacywearable/perm/LwPermsActivity;->dp(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v1, v4, v8}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 105
    iget-object v1, p0, Lcom/legacywearable/perm/LwPermsActivity;->statusLine:Landroid/widget/TextView;

    invoke-static {}, Lcom/legacywearable/perm/LwPermsActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 108
    const-string v4, "Continue"

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 109
    invoke-virtual {v1, v7}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 110
    invoke-virtual {v1, v3}, Landroid/widget/Button;->setTextColor(I)V

    .line 111
    const v4, -0x4fe3d2

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setBackgroundColor(I)V

    .line 112
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    .line 113
    const/16 v5, 0x34

    invoke-direct {p0, v5}, Lcom/legacywearable/perm/LwPermsActivity;->dp(I)I

    move-result v6

    invoke-direct {v4, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 114
    invoke-direct {p0, v2}, Lcom/legacywearable/perm/LwPermsActivity;->dp(I)I

    move-result v2

    iput v2, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 115
    invoke-virtual {v1, v4}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 116
    new-instance v2, Lcom/legacywearable/perm/LwPermsActivity$1;

    invoke-direct {v2, p0}, Lcom/legacywearable/perm/LwPermsActivity$1;-><init>(Lcom/legacywearable/perm/LwPermsActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 119
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 121
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 122
    const-string v2, "Open app settings"

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 123
    invoke-virtual {v1, v7}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 124
    invoke-virtual {v1, v3}, Landroid/widget/Button;->setTextColor(I)V

    .line 125
    const v2, -0xcccccd

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setBackgroundColor(I)V

    .line 126
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 127
    invoke-direct {p0, v5}, Lcom/legacywearable/perm/LwPermsActivity;->dp(I)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 128
    const/16 v4, 0xc

    invoke-direct {p0, v4}, Lcom/legacywearable/perm/LwPermsActivity;->dp(I)I

    move-result v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 129
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    new-instance v2, Lcom/legacywearable/perm/LwPermsActivity$2;

    invoke-direct {v2, p0}, Lcom/legacywearable/perm/LwPermsActivity$2;-><init>(Lcom/legacywearable/perm/LwPermsActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 133
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 135
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 136
    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->returnToCaller()Z

    move-result v2

    if-eqz v2, :cond_13e

    const-string v2, "Skip for now"

    goto :goto_140

    :cond_13e
    const-string v2, "Exit"

    :goto_140
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 137
    invoke-virtual {v1, v7}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 138
    invoke-virtual {v1, v3}, Landroid/widget/Button;->setTextColor(I)V

    .line 139
    const v2, -0xddddde

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setBackgroundColor(I)V

    .line 140
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 141
    invoke-direct {p0, v5}, Lcom/legacywearable/perm/LwPermsActivity;->dp(I)I

    move-result v5

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 142
    invoke-direct {p0, v4}, Lcom/legacywearable/perm/LwPermsActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 143
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 144
    new-instance v2, Lcom/legacywearable/perm/LwPermsActivity$3;

    invoke-direct {v2, p0}, Lcom/legacywearable/perm/LwPermsActivity$3;-><init>(Lcom/legacywearable/perm/LwPermsActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 159
    return-object v0
.end method

.method private componentTitle()Ljava/lang/String;
    .registers 3

    .line 441
    invoke-virtual {p0}, Lcom/legacywearable/perm/LwPermsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 442
    const-string v1, "com.legacywearable.accessory"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    const-string v0, "Legacy Accessory"

    return-object v0

    .line 443
    :cond_f
    const-string v1, "com.legacywearable.watchmanager"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    const-string v0, "Legacy Wearable App"

    return-object v0

    .line 444
    :cond_1a
    const-string v1, "com.legacywearable.gearoplugin"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_25

    const-string v0, "Legacy Plugin"

    return-object v0

    .line 445
    :cond_25
    return-object v0
.end method

.method private continueFlow()V
    .registers 18

    .line 316
    move-object/from16 v1, p0

    iget-boolean v0, v1, Lcom/legacywearable/perm/LwPermsActivity;->finishingFlow:Z

    if-eqz v0, :cond_7

    return-void

    .line 317
    :cond_7
    invoke-static {v1}, Lcom/legacywearable/perm/LwRuntimePerms;->hasCritical(Landroid/content/Context;)Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_49

    .line 318
    iget-object v0, v1, Lcom/legacywearable/perm/LwPermsActivity;->statusLine:Landroid/widget/TextView;

    if-nez v0, :cond_19

    .line 319
    invoke-direct {v1}, Lcom/legacywearable/perm/LwPermsActivity;->buildUi()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/legacywearable/perm/LwPermsActivity;->setContentView(Landroid/view/View;)V

    .line 321
    :cond_19
    invoke-direct {v1}, Lcom/legacywearable/perm/LwPermsActivity;->refreshStatus()V

    .line 322
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Still need: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Lcom/legacywearable/perm/LwRuntimePerms;->GATE:[Ljava/lang/String;

    .line 323
    invoke-static {v1, v3}, Lcom/legacywearable/perm/LwRuntimePerms;->missing(Landroid/content/Context;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lcom/legacywearable/perm/LwPermsActivity;->humanize(Ljava/util/List;)Ljava/lang/String;

    move-result-object v3

    .line 324
    const-string v4, "\n\u2022 "

    const-string v5, ", "

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 322
    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 325
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 326
    return-void

    .line 329
    :cond_49
    invoke-virtual {v1}, Lcom/legacywearable/perm/LwPermsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 330
    invoke-direct {v1}, Lcom/legacywearable/perm/LwPermsActivity;->returnToCaller()Z

    move-result v3

    if-eqz v3, :cond_5d

    .line 331
    iput-boolean v2, v1, Lcom/legacywearable/perm/LwPermsActivity;->finishingFlow:Z

    .line 332
    const/4 v0, -0x1

    invoke-virtual {v1, v0}, Lcom/legacywearable/perm/LwPermsActivity;->setResult(I)V

    .line 333
    invoke-virtual {v1}, Lcom/legacywearable/perm/LwPermsActivity;->finish()V

    .line 334
    return-void

    .line 337
    :cond_5d
    const-string v3, "lw_next_package"

    const/4 v4, 0x0

    if-eqz v0, :cond_67

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_68

    :cond_67
    move-object v5, v4

    .line 338
    :goto_68
    const-string v6, "lw_next_activity"

    if-eqz v0, :cond_71

    invoke-virtual {v0, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_72

    :cond_71
    move-object v7, v4

    .line 339
    :goto_72
    if-eqz v0, :cond_7b

    const-string v8, "lw_chain_package"

    invoke-virtual {v0, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    goto :goto_7c

    :cond_7b
    move-object v8, v4

    .line 340
    :goto_7c
    if-eqz v0, :cond_85

    const-string v9, "lw_chain_activity"

    invoke-virtual {v0, v9}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    goto :goto_86

    :cond_85
    move-object v9, v4

    .line 341
    :goto_86
    const-string v11, "lw_open_watchmanager"

    if-eqz v0, :cond_93

    invoke-virtual {v0, v11, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_91

    goto :goto_93

    :cond_91
    const/4 v0, 0x0

    goto :goto_94

    :cond_93
    :goto_93
    move v0, v2

    .line 342
    :goto_94
    invoke-direct {v1}, Lcom/legacywearable/perm/LwPermsActivity;->stepIndex()I

    move-result v12

    .line 343
    invoke-direct {v1}, Lcom/legacywearable/perm/LwPermsActivity;->stepTotal()I

    move-result v13

    .line 345
    invoke-static {v8, v9}, Lcom/legacywearable/perm/LwPermsActivity;->isAllowedTarget(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_a5

    .line 346
    nop

    .line 347
    move-object v9, v4

    goto :goto_a6

    .line 345
    :cond_a5
    move-object v4, v8

    .line 349
    :goto_a6
    invoke-static {v5, v7}, Lcom/legacywearable/perm/LwPermsActivity;->isAllowedTarget(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    const-string v14, "lw_step_total"

    const-string v15, "lw_step_index"

    const/high16 v10, 0x10000000

    if-eqz v8, :cond_f6

    .line 350
    new-instance v8, Landroid/content/Intent;

    invoke-direct {v8}, Landroid/content/Intent;-><init>()V

    .line 351
    move/from16 v16, v2

    new-instance v2, Landroid/content/ComponentName;

    invoke-direct {v2, v5, v7}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 352
    invoke-virtual {v8, v10}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 353
    invoke-virtual {v8, v11, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 354
    if-eqz v4, :cond_d1

    if-eqz v9, :cond_d1

    .line 355
    invoke-virtual {v8, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 356
    invoke-virtual {v8, v6, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 358
    :cond_d1
    if-lez v12, :cond_dd

    if-lez v13, :cond_dd

    .line 359
    add-int/lit8 v12, v12, 0x1

    invoke-virtual {v8, v15, v12}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 360
    invoke-virtual {v8, v14, v13}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 363
    :cond_dd
    move/from16 v2, v16

    :try_start_df
    iput-boolean v2, v1, Lcom/legacywearable/perm/LwPermsActivity;->finishingFlow:Z

    .line 364
    invoke-virtual {v1, v8}, Lcom/legacywearable/perm/LwPermsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_e4
    .catch Ljava/lang/Exception; {:try_start_df .. :try_end_e4} :catch_e7

    .line 369
    nop

    .line 370
    const/4 v2, 0x1

    goto :goto_15a

    .line 365
    :catch_e7
    move-exception v0

    .line 366
    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/legacywearable/perm/LwPermsActivity;->finishingFlow:Z

    .line 367
    const-string v0, "Could not continue. Open Legacy Wearable Manager and try again."

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 368
    return-void

    .line 370
    :cond_f6
    if-eqz v0, :cond_159

    .line 371
    const-string v0, "com.legacywearable.accessory"

    invoke-static {v1, v0}, Lcom/legacywearable/perm/LwRuntimePerms;->packageHasCritical(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_141

    .line 372
    invoke-virtual {v1}, Lcom/legacywearable/perm/LwPermsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_141

    .line 373
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 374
    new-instance v3, Landroid/content/ComponentName;

    const-string v4, "com.legacywearable.perm.LwPermsActivity"

    invoke-direct {v3, v0, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 377
    invoke-virtual {v2, v10}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 378
    const/4 v3, 0x1

    invoke-virtual {v2, v11, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 379
    if-lez v13, :cond_128

    .line 380
    invoke-virtual {v2, v15, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 381
    invoke-virtual {v2, v14, v13}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 384
    :cond_128
    :try_start_128
    iput-boolean v3, v1, Lcom/legacywearable/perm/LwPermsActivity;->finishingFlow:Z

    .line 385
    invoke-virtual {v1, v2}, Lcom/legacywearable/perm/LwPermsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_12d
    .catch Ljava/lang/Exception; {:try_start_128 .. :try_end_12d} :catch_132

    .line 392
    nop

    .line 393
    invoke-virtual {v1}, Lcom/legacywearable/perm/LwPermsActivity;->finish()V

    .line 394
    return-void

    .line 386
    :catch_132
    move-exception v0

    .line 387
    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/legacywearable/perm/LwPermsActivity;->finishingFlow:Z

    .line 388
    const-string v0, "Allow Bluetooth for Legacy Accessory, then open Legacy Wearable again."

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 390
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 391
    return-void

    .line 396
    :cond_141
    invoke-virtual {v1}, Lcom/legacywearable/perm/LwPermsActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 397
    const-string v2, "com.legacywearable.watchmanager"

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 398
    if-eqz v0, :cond_157

    .line 399
    invoke-virtual {v0, v10}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 400
    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/legacywearable/perm/LwPermsActivity;->finishingFlow:Z

    .line 401
    invoke-virtual {v1, v0}, Lcom/legacywearable/perm/LwPermsActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_15a

    .line 398
    :cond_157
    const/4 v2, 0x1

    goto :goto_15a

    .line 370
    :cond_159
    const/4 v2, 0x1

    .line 404
    :goto_15a
    iput-boolean v2, v1, Lcom/legacywearable/perm/LwPermsActivity;->finishingFlow:Z

    .line 405
    invoke-virtual {v1}, Lcom/legacywearable/perm/LwPermsActivity;->finish()V

    .line 406
    return-void
.end method

.method private dp(I)I
    .registers 3

    .line 458
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/legacywearable/perm/LwPermsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private static humanize(Ljava/util/List;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 205
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 206
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 207
    if-nez v1, :cond_18

    goto :goto_9

    .line 208
    :cond_18
    const-string v2, "BLUETOOTH"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_27

    const-string v1, "Nearby devices / Bluetooth"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_d0

    .line 209
    :cond_27
    const-string v2, "LOCATION"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_36

    const-string v1, "Location"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_d0

    .line 210
    :cond_36
    const-string v2, "CALL_LOG"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_cb

    const-string v2, "OUTGOING_CALLS"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_48

    goto/16 :goto_cb

    .line 211
    :cond_48
    const-string v2, "PHONE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_57

    const-string v1, "Phone"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_d0

    .line 212
    :cond_57
    const-string v2, "SMS"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_64

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_d0

    .line 213
    :cond_64
    const-string v2, "CONTACTS"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v3, "Contacts"

    if-eqz v2, :cond_72

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d0

    .line 214
    :cond_72
    const-string v2, "NOTIFICATION"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_80

    const-string v1, "Notifications"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d0

    .line 215
    :cond_80
    const-string v2, "CALENDAR"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_8e

    const-string v1, "Calendar"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d0

    .line 216
    :cond_8e
    const-string v2, "GET_ACCOUNTS"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_9a

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d0

    .line 217
    :cond_9a
    const-string v2, "RECORD_AUDIO"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_a8

    const-string v1, "Microphone"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d0

    .line 218
    :cond_a8
    const-string v2, "READ_MEDIA"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_c5

    const-string v2, "STORAGE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_b9

    goto :goto_c5

    .line 219
    :cond_b9
    const-string v2, "android.permission."

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d0

    .line 218
    :cond_c5
    :goto_c5
    const-string v1, "Photos and media"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d0

    .line 210
    :cond_cb
    :goto_cb
    const-string v1, "Call logs"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 220
    :goto_d0
    goto/16 :goto_9

    .line 221
    :cond_d2
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 222
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_db
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_f1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 223
    invoke-interface {p0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_f0

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 224
    :cond_f0
    goto :goto_db

    .line 225
    :cond_f1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 226
    const/4 v1, 0x0

    :goto_f7
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_110

    .line 227
    if-lez v1, :cond_104

    const-string v2, "\n\u2022 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 228
    :cond_104
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 226
    add-int/lit8 v1, v1, 0x1

    goto :goto_f7

    .line 230
    :cond_110
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private isAccessory()Z
    .registers 3

    .line 437
    const-string v0, "com.legacywearable.accessory"

    invoke-virtual {p0}, Lcom/legacywearable/perm/LwPermsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static isAllowedTarget(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 410
    const/4 v0, 0x0

    if-eqz p0, :cond_43

    if-nez p1, :cond_6

    goto :goto_43

    .line 411
    :cond_6
    const-string v1, "com.legacywearable.gearoplugin"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 412
    if-nez v1, :cond_1f

    const-string v2, "com.legacywearable.accessory"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1f

    .line 413
    const-string v2, "com.legacywearable.watchmanager"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1f

    .line 414
    return v0

    .line 416
    :cond_1f
    const-class p0, Lcom/legacywearable/perm/LwPermsActivity;

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v2, 0x1

    if-eqz p0, :cond_2d

    return v2

    .line 417
    :cond_2d
    if-eqz v1, :cond_41

    const-string p0, "com.samsung.android.gearoplugin.activity.HMRootActivity"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3f

    .line 418
    const-string p0, "com.samsung.android.gearoplugin.activity.HMLaunchActivity"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_41

    :cond_3f
    move v0, v2

    goto :goto_42

    :cond_41
    nop

    .line 417
    :goto_42
    return v0

    .line 410
    :cond_43
    :goto_43
    return v0
.end method

.method private static matchWrap()Landroid/widget/LinearLayout$LayoutParams;
    .registers 3

    .line 462
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private openAppSettings()V
    .registers 4

    .line 304
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 305
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/legacywearable/perm/LwPermsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 306
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 308
    :try_start_2a
    invoke-virtual {p0, v0}, Lcom/legacywearable/perm/LwPermsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_2d} :catch_2e

    .line 312
    goto :goto_54

    .line 309
    :catch_2e
    move-exception v0

    .line 310
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Open Settings \u2192 Apps \u2192 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->componentTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u2192 Permissions"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 311
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 313
    :goto_54
    return-void
.end method

.method private refreshStatus()V
    .registers 5

    .line 188
    sget-object v0, Lcom/legacywearable/perm/LwRuntimePerms;->GATE:[Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/legacywearable/perm/LwRuntimePerms;->missing(Landroid/content/Context;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 189
    invoke-static {p0}, Lcom/legacywearable/perm/LwRuntimePerms;->missingAsk(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 190
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const v3, -0x7e387c

    if-eqz v2, :cond_26

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_26

    .line 191
    iget-object v0, p0, Lcom/legacywearable/perm/LwPermsActivity;->statusLine:Landroid/widget/TextView;

    const-string v1, "All required permissions granted."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 192
    iget-object v0, p0, Lcom/legacywearable/perm/LwPermsActivity;->statusLine:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 193
    return-void

    .line 195
    :cond_26
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4e

    .line 196
    iget-object v0, p0, Lcom/legacywearable/perm/LwPermsActivity;->statusLine:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 197
    iget-object v0, p0, Lcom/legacywearable/perm/LwPermsActivity;->statusLine:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Pairing-ready. Optional still useful:\n\u2022 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v1}, Lcom/legacywearable/perm/LwPermsActivity;->humanize(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 198
    return-void

    .line 200
    :cond_4e
    iget-object v1, p0, Lcom/legacywearable/perm/LwPermsActivity;->statusLine:Landroid/widget/TextView;

    const/16 v2, -0x48b3

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 201
    iget-object v1, p0, Lcom/legacywearable/perm/LwPermsActivity;->statusLine:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Still needed:\n\u2022 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Lcom/legacywearable/perm/LwPermsActivity;->humanize(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 202
    return-void
.end method

.method private returnToCaller()Z
    .registers 4

    .line 422
    invoke-virtual {p0}, Lcom/legacywearable/perm/LwPermsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 423
    const/4 v1, 0x0

    if-eqz v0, :cond_10

    const-string v2, "lw_return_to_caller"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v1, 0x1

    :cond_10
    return v1
.end method

.method private stepIndex()I
    .registers 4

    .line 427
    invoke-virtual {p0}, Lcom/legacywearable/perm/LwPermsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 428
    const/4 v1, 0x0

    if-eqz v0, :cond_d

    const-string v2, "lw_step_index"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    :cond_d
    return v1
.end method

.method private stepSubtitle()Ljava/lang/String;
    .registers 5

    .line 449
    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->stepIndex()I

    move-result v0

    .line 450
    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->stepTotal()I

    move-result v1

    .line 451
    if-lez v0, :cond_2a

    if-lez v1, :cond_2a

    .line 452
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Permissions \u00b7 Step "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " of "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 454
    :cond_2a
    const-string v0, "Permissions for this component"

    return-object v0
.end method

.method private stepTotal()I
    .registers 4

    .line 432
    invoke-virtual {p0}, Lcom/legacywearable/perm/LwPermsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 433
    const/4 v1, 0x0

    if-eqz v0, :cond_d

    const-string v2, "lw_step_total"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    :cond_d
    return v1
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 49
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 50
    invoke-static {p0}, Lcom/legacywearable/perm/LwRuntimePerms;->hasCritical(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_d

    .line 51
    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->continueFlow()V

    .line 52
    return-void

    .line 54
    :cond_d
    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->buildUi()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/legacywearable/perm/LwPermsActivity;->setContentView(Landroid/view/View;)V

    .line 55
    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->refreshStatus()V

    .line 56
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 5

    .line 281
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 282
    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/legacywearable/perm/LwPermsActivity;->awaitingResult:Z

    .line 283
    const/16 p2, 0x4c53

    if-ne p1, p2, :cond_11

    .line 284
    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->refreshStatus()V

    .line 286
    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->continueFlow()V

    .line 287
    return-void

    .line 289
    :cond_11
    const/16 p2, 0x4c57

    if-eq p1, p2, :cond_16

    return-void

    .line 290
    :cond_16
    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->refreshStatus()V

    .line 291
    invoke-static {p0}, Lcom/legacywearable/perm/LwRuntimePerms;->hasCritical(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_2a

    .line 293
    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->askSmsIfNeeded()Z

    move-result p1

    if-eqz p1, :cond_26

    return-void

    .line 294
    :cond_26
    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->continueFlow()V

    .line 295
    return-void

    .line 297
    :cond_2a
    sget-object p1, Lcom/legacywearable/perm/LwRuntimePerms;->GATE:[Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/legacywearable/perm/LwRuntimePerms;->missing(Landroid/content/Context;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 298
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Still need: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 299
    invoke-static {p1}, Lcom/legacywearable/perm/LwPermsActivity;->humanize(Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    const-string p3, "\n\u2022 "

    const-string v0, ", "

    invoke-virtual {p1, p3, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 298
    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 300
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 301
    return-void
.end method

.method protected onResume()V
    .registers 2

    .line 60
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 61
    iget-boolean v0, p0, Lcom/legacywearable/perm/LwPermsActivity;->finishingFlow:Z

    if-eqz v0, :cond_8

    return-void

    .line 62
    :cond_8
    invoke-static {p0}, Lcom/legacywearable/perm/LwRuntimePerms;->hasCritical(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 63
    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->continueFlow()V

    .line 64
    return-void

    .line 66
    :cond_12
    iget-object v0, p0, Lcom/legacywearable/perm/LwPermsActivity;->statusLine:Landroid/widget/TextView;

    if-eqz v0, :cond_19

    .line 67
    invoke-direct {p0}, Lcom/legacywearable/perm/LwPermsActivity;->refreshStatus()V

    .line 69
    :cond_19
    return-void
.end method
