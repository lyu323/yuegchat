.class public Lcom/yuegchat/app/SplashActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "SplashActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yuegchat/app/SplashActivity$ParticleView;
    }
.end annotation


# instance fields
.field private rootLayout:Landroid/widget/FrameLayout;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/yuegchat/app/SplashActivity;I)I
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lcom/yuegchat/app/SplashActivity;->dp(I)I

    move-result p0

    return p0
.end method

.method private dp(I)I
    .locals 1

    int-to-float p1, p1

    .line 173
    invoke-virtual {p0}, Lcom/yuegchat/app/SplashActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    float-to-int p1, p1

    return p1
.end method


# virtual methods
.method public synthetic lambda$onCreate$0$com-yuegchat-app-SplashActivity()V
    .locals 2

    .line 162
    invoke-static {p0}, Lcom/yuegchat/app/utils/SessionManager;->getInstance(Landroid/content/Context;)Lcom/yuegchat/app/utils/SessionManager;

    move-result-object v0

    .line 163
    invoke-virtual {v0}, Lcom/yuegchat/app/utils/SessionManager;->isLoggedIn()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 164
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/yuegchat/app/activities/HomeActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_0

    .line 165
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/yuegchat/app/activities/LoginActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 166
    :goto_0
    invoke-virtual {p0, v0}, Lcom/yuegchat/app/SplashActivity;->startActivity(Landroid/content/Intent;)V

    .line 167
    invoke-virtual {p0}, Lcom/yuegchat/app/SplashActivity;->finish()V

    const/high16 v0, 0x10a0000

    const v1, 0x10a0001

    .line 168
    invoke-virtual {p0, v0, v1}, Lcom/yuegchat/app/SplashActivity;->overridePendingTransition(II)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 17

    move-object/from16 v0, p0

    .line 23
    invoke-super/range {p0 .. p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 24
    invoke-virtual/range {p0 .. p0}, Lcom/yuegchat/app/SplashActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x400

    invoke-virtual {v1, v2, v2}, Landroid/view/Window;->setFlags(II)V

    .line 26
    invoke-virtual/range {p0 .. p0}, Lcom/yuegchat/app/SplashActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x404

    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 29
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/yuegchat/app/SplashActivity;->rootLayout:Landroid/widget/FrameLayout;

    const-string v2, "#0A0E17"

    .line 30
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 33
    new-instance v1, Lcom/yuegchat/app/SplashActivity$ParticleView;

    invoke-direct {v1, v0, v0}, Lcom/yuegchat/app/SplashActivity$ParticleView;-><init>(Lcom/yuegchat/app/SplashActivity;Landroid/content/Context;)V

    .line 34
    iget-object v2, v0, Lcom/yuegchat/app/SplashActivity;->rootLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 37
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 38
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x11

    .line 39
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 42
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v5, 0x64

    .line 43
    invoke-direct {v0, v5}, Lcom/yuegchat/app/SplashActivity;->dp(I)I

    move-result v5

    .line 44
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 45
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v6, 0x2

    new-array v7, v6, [I

    const-string v8, "#00E5FF"

    .line 46
    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    const/4 v10, 0x0

    aput v9, v7, v10

    const-string v9, "#7C4DFF"

    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v11

    aput v11, v7, v2

    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    .line 47
    invoke-virtual {v5, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 48
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 49
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 52
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v7, "\ud83d\udd12"

    .line 53
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x42280000    # 42.0f

    .line 54
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 55
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 56
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 57
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 60
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v7, 0x78

    .line 61
    invoke-direct {v0, v7}, Lcom/yuegchat/app/SplashActivity;->dp(I)I

    move-result v7

    .line 62
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 63
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 64
    invoke-direct {v0, v6}, Lcom/yuegchat/app/SplashActivity;->dp(I)I

    move-result v11

    const-string v12, "#4400E5FF"

    invoke-static {v12}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v13

    invoke-virtual {v7, v11, v13}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 65
    invoke-virtual {v7, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 66
    invoke-virtual {v7, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 67
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v7, 0x0

    .line 70
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setScaleX(F)V

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setScaleY(F)V

    .line 71
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 72
    invoke-virtual {v4}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-virtual {v4, v11}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    invoke-virtual {v4, v11}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    invoke-virtual {v4, v11}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    const-wide/16 v13, 0x320

    .line 73
    invoke-virtual {v4, v13, v14}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    new-instance v13, Landroid/view/animation/OvershootInterpolator;

    const/high16 v14, 0x3f000000    # 0.5f

    invoke-direct {v13, v14}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    invoke-virtual {v4, v13}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 76
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setScaleX(F)V

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setScaleY(F)V

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setAlpha(F)V

    const/16 v4, 0xa

    .line 77
    invoke-direct {v0, v4}, Lcom/yuegchat/app/SplashActivity;->dp(I)I

    move-result v13

    neg-int v13, v13

    int-to-float v13, v13

    invoke-virtual {v5, v13}, Landroid/widget/LinearLayout;->setX(F)V

    invoke-direct {v0, v4}, Lcom/yuegchat/app/SplashActivity;->dp(I)I

    move-result v4

    neg-int v4, v4

    int-to-float v4, v4

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setY(F)V

    .line 78
    invoke-virtual {v5}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    invoke-virtual {v4, v11}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    invoke-virtual {v4, v11}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    const v5, 0x3f19999a    # 0.6f

    invoke-virtual {v4, v5}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    const-wide/16 v13, 0x3e8

    .line 79
    invoke-virtual {v4, v13, v14}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    const-wide/16 v13, 0xc8

    invoke-virtual {v4, v13, v14}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 83
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 84
    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 85
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 86
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v5, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v14, 0x10

    .line 87
    invoke-direct {v0, v14}, Lcom/yuegchat/app/SplashActivity;->dp(I)I

    move-result v14

    iput v14, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 88
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v5, 0x0

    :goto_0
    move-object v15, v4

    const-wide/16 v3, 0x1f4

    const/16 v13, 0x8

    if-ge v5, v13, :cond_0

    .line 91
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v10, "YUegChat"

    .line 92
    invoke-virtual {v10, v5}, Ljava/lang/String;->charAt(I)C

    move-result v10

    invoke-static {v10}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v13, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v10, 0x42100000    # 36.0f

    .line 93
    invoke-virtual {v13, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 94
    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v13, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 95
    sget-object v10, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v10, v2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v13, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v10, 0x41a00000    # 20.0f

    .line 96
    invoke-static {v12}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v13, v10, v7, v7, v2}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 97
    invoke-virtual {v13, v7}, Landroid/widget/TextView;->setAlpha(F)V

    .line 98
    invoke-virtual {v13, v7}, Landroid/widget/TextView;->setScaleX(F)V

    .line 99
    invoke-virtual {v13, v7}, Landroid/widget/TextView;->setScaleY(F)V

    const/16 v2, 0x28

    .line 100
    invoke-direct {v0, v2}, Lcom/yuegchat/app/SplashActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setTranslationY(F)V

    mul-int/lit8 v2, v5, 0x50

    add-int/lit16 v2, v2, 0x1f4

    move-object/from16 v16, v15

    int-to-long v14, v2

    .line 102
    invoke-virtual {v13}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v11}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v11}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v11}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v7}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 103
    invoke-virtual {v2, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v14, v15}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    new-instance v3, Landroid/view/animation/OvershootInterpolator;

    const v4, 0x3f4ccccd    # 0.8f

    invoke-direct {v3, v4}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    .line 104
    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    move-object/from16 v2, v16

    .line 105
    invoke-virtual {v2, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v5, v5, 0x1

    move-object v4, v2

    const/4 v2, 0x1

    const/16 v3, 0x11

    const/4 v10, 0x0

    const/4 v13, -0x2

    goto/16 :goto_0

    :cond_0
    move-object v2, v15

    .line 107
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 110
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "\u52a0\u5bc6\u804a\u5929 \u00b7 \u5b89\u5168\u901a\u4fe1 \u00b7 \u79d1\u6280\u8fde\u63a5"

    .line 111
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41500000    # 13.0f

    .line 112
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 113
    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const v5, 0x3dcccccd    # 0.1f

    .line 114
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 115
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setAlpha(F)V

    const/16 v5, 0x14

    .line 116
    invoke-direct {v0, v5}, Lcom/yuegchat/app/SplashActivity;->dp(I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 117
    invoke-virtual {v2}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v11}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v7}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 118
    invoke-virtual {v2, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const-wide/16 v3, 0x4b0

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 121
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 v3, 0xc8

    .line 122
    invoke-direct {v0, v3}, Lcom/yuegchat/app/SplashActivity;->dp(I)I

    move-result v3

    .line 123
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v6}, Lcom/yuegchat/app/SplashActivity;->dp(I)I

    move-result v5

    invoke-direct {v4, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 124
    invoke-direct {v0, v13}, Lcom/yuegchat/app/SplashActivity;->dp(I)I

    move-result v3

    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 125
    invoke-virtual {v2, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v4, 0x4

    new-array v4, v4, [I

    const/4 v5, 0x0

    aput v5, v4, v5

    .line 127
    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v12

    const/4 v14, 0x1

    aput v12, v4, v14

    .line 128
    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    aput v9, v4, v6

    const/4 v6, 0x3

    aput v5, v4, v6

    .line 127
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    .line 129
    sget-object v4, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setOrientation(Landroid/graphics/drawable/GradientDrawable$Orientation;)V

    .line 130
    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 131
    invoke-virtual {v2, v7}, Landroid/view/View;->setAlpha(F)V

    .line 132
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const v3, 0x3f4ccccd    # 0.8f

    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const-wide/16 v3, 0x190

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const-wide/16 v3, 0x578

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 135
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 136
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x11

    .line 137
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 138
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0x18

    .line 139
    invoke-direct {v0, v4}, Lcom/yuegchat/app/SplashActivity;->dp(I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 140
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v6, :cond_2

    .line 142
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 143
    invoke-direct {v0, v13}, Lcom/yuegchat/app/SplashActivity;->dp(I)I

    move-result v4

    .line 144
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v4, 0x6

    .line 145
    invoke-direct {v0, v4}, Lcom/yuegchat/app/SplashActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v4}, Lcom/yuegchat/app/SplashActivity;->dp(I)I

    move-result v4

    const/4 v12, 0x0

    invoke-virtual {v9, v10, v12, v4, v12}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 146
    invoke-virtual {v3, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 147
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    if-nez v5, :cond_1

    .line 148
    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    goto :goto_2

    :cond_1
    const-string v9, "#44FFFFFF"

    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    :goto_2
    invoke-virtual {v4, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 v9, 0x1

    .line 149
    invoke-virtual {v4, v9}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 150
    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 151
    invoke-virtual {v3, v7}, Landroid/view/View;->setAlpha(F)V

    .line 152
    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    invoke-virtual {v4, v11}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    const-wide/16 v14, 0x12c

    invoke-virtual {v4, v14, v15}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    mul-int/lit16 v10, v5, 0xc8

    add-int/lit16 v10, v10, 0x5dc

    int-to-long v14, v10

    invoke-virtual {v4, v14, v15}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 153
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 155
    :cond_2
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 157
    iget-object v2, v0, Lcom/yuegchat/app/SplashActivity;->rootLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 158
    iget-object v1, v0, Lcom/yuegchat/app/SplashActivity;->rootLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Lcom/yuegchat/app/SplashActivity;->setContentView(Landroid/view/View;)V

    .line 161
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    new-instance v2, Lcom/yuegchat/app/SplashActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lcom/yuegchat/app/SplashActivity$$ExternalSyntheticLambda0;-><init>(Lcom/yuegchat/app/SplashActivity;)V

    const-wide/16 v3, 0xbb8

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
