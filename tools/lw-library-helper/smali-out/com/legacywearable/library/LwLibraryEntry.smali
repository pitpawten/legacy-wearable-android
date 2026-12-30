.class public final Lcom/legacywearable/library/LwLibraryEntry;
.super Ljava/lang/Object;
.source "LwLibraryEntry.java"


# static fields
.field private static final C_CARD:I = -0xe8e8e9

.field private static final C_SUB:I = -0x6f6f70

.field private static final C_TEXT:I = -0x50506

.field private static final FRAGMENT:Ljava/lang/String; = "com.legacywearable.library.LwLibraryFragment"

.field private static final TAG:Ljava/lang/String; = "LwLibraryEntry"

.field private static final TAG_APPS:I = 0x4c574150


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attachAppsRow(Landroid/content/Context;Landroid/view/View;)V
    .registers 4

    .line 78
    if-eqz p0, :cond_53

    if-nez p1, :cond_5

    goto :goto_53

    .line 81
    :cond_5
    const v0, 0x4c574150    # 5.642784E7f

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 82
    return-void

    .line 84
    :cond_13
    const-string v0, "view_container"

    invoke-static {p0, p1, v0}, Lcom/legacywearable/library/LwLibraryEntry;->findByName(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 85
    if-nez v0, :cond_21

    .line 86
    const-string v0, "reorder_layout"

    invoke-static {p0, p1, v0}, Lcom/legacywearable/library/LwLibraryEntry;->findByName(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 88
    :cond_21
    nop

    .line 89
    nop

    .line 90
    if-eqz v0, :cond_3a

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    instance-of p1, p1, Landroid/view/ViewGroup;

    if-eqz p1, :cond_3a

    .line 91
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 92
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_3c

    .line 94
    :cond_3a
    const/4 p1, 0x0

    const/4 v0, -0x1

    :goto_3c
    const-string v1, "LwLibraryEntry"

    if-nez p1, :cond_46

    .line 95
    const-string p0, "Apps Library row: no anchor"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    return-void

    .line 98
    :cond_46
    invoke-static {p0}, Lcom/legacywearable/library/LwLibraryEntry;->makeEntryRow(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    .line 99
    invoke-virtual {p1, p0, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 100
    const-string p0, "Apps Library row attached"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    return-void

    .line 79
    :cond_53
    :goto_53
    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .registers 3

    .line 166
    int-to-float p1, p1

    .line 167
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 166
    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static findByName(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .registers 5

    .line 153
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p2, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 154
    if-eqz p0, :cond_17

    .line 155
    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_14} :catch_18

    .line 156
    if-eqz p0, :cond_17

    .line 157
    return-object p0

    .line 161
    :cond_17
    goto :goto_19

    .line 160
    :catch_18
    move-exception p0

    .line 162
    :goto_19
    const/4 p0, 0x0

    return-object p0
.end method

.method private static makeEntryRow(Landroid/content/Context;)Landroid/view/View;
    .registers 8

    .line 104
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 105
    const v1, 0x4c574150    # 5.642784E7f

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 106
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 107
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 108
    const/16 v3, 0x40

    invoke-static {p0, v3}, Lcom/legacywearable/library/LwLibraryEntry;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 109
    const/16 v3, 0x14

    invoke-static {p0, v3}, Lcom/legacywearable/library/LwLibraryEntry;->dp(Landroid/content/Context;I)I

    move-result v3

    const/16 v4, 0xa

    invoke-static {p0, v4}, Lcom/legacywearable/library/LwLibraryEntry;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {p0, v2}, Lcom/legacywearable/library/LwLibraryEntry;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {p0, v4}, Lcom/legacywearable/library/LwLibraryEntry;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 110
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 111
    const v3, -0xe8e8e9

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 112
    const/16 v3, 0x1a

    invoke-static {p0, v3}, Lcom/legacywearable/library/LwLibraryEntry;->dp(Landroid/content/Context;I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 113
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 114
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 116
    const/16 v3, 0xc

    invoke-static {p0, v3}, Lcom/legacywearable/library/LwLibraryEntry;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {p0, v3}, Lcom/legacywearable/library/LwLibraryEntry;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, v3}, Lcom/legacywearable/library/LwLibraryEntry;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v2, v5, v6, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 117
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 119
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 120
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 121
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v5, v1, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 123
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 124
    const-string v4, "Library"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 125
    const/high16 v4, 0x41880000    # 17.0f

    const/4 v5, 0x2

    invoke-virtual {v1, v5, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 126
    const v4, -0x50506

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 127
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 129
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 130
    const-string v4, "Import, install and manage watch faces & apps"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 131
    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v1, v5, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 132
    const v4, -0x6f6f70

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 133
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 135
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 136
    const-string v2, "\u203a"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 137
    const/high16 v2, 0x41d00000    # 26.0f

    invoke-virtual {v1, v5, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 138
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 139
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 140
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 142
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 143
    new-instance v1, Lcom/legacywearable/library/LwLibraryEntry$2;

    invoke-direct {v1, p0}, Lcom/legacywearable/library/LwLibraryEntry$2;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 148
    return-object v0
.end method

.method public static open(Landroid/content/Context;Ljava/lang/String;)V
    .registers 18

    .line 32
    const-string v1, "startSecondLvlFragment"

    const-string v2, "com.legacywearable.library.LwLibraryFragment"

    const-string v3, "com.samsung.android.gearoplugin.activity.Navigator"

    const-string v4, "LwLibraryEntry"

    if-nez p0, :cond_b

    .line 33
    return-void

    .line 35
    :cond_b
    if-nez p1, :cond_10

    const-string v0, "all"

    goto :goto_12

    :cond_10
    move-object/from16 v0, p1

    .line 37
    :goto_12
    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v8, 0x1

    :try_start_16
    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    .line 38
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v10

    .line 39
    const-string v11, "com.samsung.android.gearoplugin.activity.Navigator$IntentHandler"

    invoke-static {v11}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v11

    .line 41
    nop

    .line 42
    invoke-virtual {v11}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v12

    new-array v13, v8, [Ljava/lang/Class;

    aput-object v11, v13, v7

    new-instance v14, Lcom/legacywearable/library/LwLibraryEntry$1;

    invoke-direct {v14, v0}, Lcom/legacywearable/library/LwLibraryEntry$1;-><init>(Ljava/lang/String;)V

    .line 41
    invoke-static {v12, v13, v14}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v12

    .line 54
    const/4 v13, 0x3

    new-array v14, v13, [Ljava/lang/Class;

    const-class v15, Landroid/content/Context;

    aput-object v15, v14, v7

    const-class v15, Ljava/lang/Class;

    aput-object v15, v14, v8

    aput-object v11, v14, v6

    invoke-virtual {v9, v1, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    .line 57
    new-array v11, v13, [Ljava/lang/Object;

    aput-object p0, v11, v7

    aput-object v10, v11, v8

    aput-object v12, v11, v6

    invoke-virtual {v9, v5, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "open Library type="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_68
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_68} :catch_69

    .line 70
    goto :goto_95

    .line 59
    :catch_69
    move-exception v0

    .line 60
    const-string v9, "open Library failed"

    invoke-static {v4, v9, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 62
    :try_start_6f
    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 63
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 64
    new-array v3, v6, [Ljava/lang/Class;

    const-class v9, Landroid/content/Context;

    aput-object v9, v3, v7

    const-class v9, Ljava/lang/Class;

    aput-object v9, v3, v8

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 66
    new-array v1, v6, [Ljava/lang/Object;

    aput-object p0, v1, v7

    aput-object v2, v1, v8

    invoke-virtual {v0, v5, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_8e
    .catch Ljava/lang/Exception; {:try_start_6f .. :try_end_8e} :catch_8f

    .line 69
    goto :goto_95

    .line 67
    :catch_8f
    move-exception v0

    .line 68
    const-string v1, "open Library fallback failed"

    invoke-static {v4, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 71
    :goto_95
    return-void
.end method
