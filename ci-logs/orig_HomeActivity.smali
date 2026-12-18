.class public Lcom/yuegchat/app/activities/HomeActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "HomeActivity.java"


# static fields
.field private static final BG_CARD:Ljava/lang/String; = "#131729"

.field private static final BG_DARK:Ljava/lang/String; = "#080A14"

.field private static final CYAN:Ljava/lang/String; = "#00D8C6"

.field private static final CYAN_BLUE:Ljava/lang/String; = "#297BFF"

.field private static final DANGER:Ljava/lang/String; = "#FF3C4D"

.field private static final DIVIDER:Ljava/lang/String; = "#1E243F"

.field private static final GRAY_SUB:Ljava/lang/String; = "#868FB8"

.field private static final WHITE:Ljava/lang/String; = "#F8FBFF"


# instance fields
.field private chatListLayout:Landroid/widget/LinearLayout;

.field private communityLayout:Landroid/widget/LinearLayout;

.field private contactLayout:Landroid/widget/LinearLayout;

.field private contentViews:[Landroid/widget/LinearLayout;

.field private currentAccount:Ljava/lang/String;

.field private drawerAccount:Landroid/widget/TextView;

.field private drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

.field private drawerName:Landroid/widget/TextView;

.field private drawerSig:Landroid/widget/TextView;

.field private momentLayout:Landroid/widget/LinearLayout;

.field private profileLayout:Landroid/widget/LinearLayout;

.field private tabViews:[Landroid/view/View;

.field private terminalLayout:Landroid/widget/LinearLayout;

.field private tvName:Landroid/widget/TextView;

.field private tvStatus:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method private addDrawerItem(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 1

    const/4 v0, 0x0

    .line 242
    invoke-direct {p0, p1, p2, v0, p3}, Lcom/yuegchat/app/activities/HomeActivity;->addDrawerItem(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private addDrawerItem(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 4

    if-nez p4, :cond_0

    .line 251
    new-instance p4, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda9;

    invoke-direct {p4, p0, p2}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda9;-><init>(Lcom/yuegchat/app/activities/HomeActivity;Ljava/lang/String;)V

    .line 253
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 254
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 255
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0xe

    .line 256
    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v3, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 257
    invoke-virtual {v0, p4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 258
    new-instance p4, Landroid/widget/TextView;

    invoke-direct {p4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string p2, "#E4EDF8"

    .line 259
    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41700000    # 15.0f

    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 260
    invoke-virtual {v0, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 261
    new-instance p2, Landroid/view/View;

    invoke-direct {p2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 262
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p4, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p2, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p3, :cond_1

    .line 264
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string p3, "#7887A3"

    .line 265
    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p3, 0x41400000    # 12.0f

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 p3, 0x8

    .line 266
    invoke-direct {p0, p3}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result p3

    invoke-virtual {p2, v1, v1, p3, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 268
    :cond_1
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string p3, ">"

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string p3, "#445566"

    .line 269
    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p3, 0x41600000    # 14.0f

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 270
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 271
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private addDrawerItemSub(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 246
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/yuegchat/app/activities/HomeActivity;->addDrawerItem(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private addProfileRow(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 4

    .line 450
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string p2, "#F8FBFF"

    .line 451
    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41700000    # 15.0f

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 p2, 0x1c

    .line 452
    invoke-direct {p0, p2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v1

    const/16 v2, 0x12

    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, p2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result p2

    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v3, p2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    const-string p2, "#131729"

    .line 453
    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 454
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 v1, -0x2

    invoke-direct {p2, p3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 p3, 0x10

    .line 455
    invoke-direct {p0, p3}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v1

    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, p3}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result p3

    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v2

    invoke-virtual {p2, v1, v3, p3, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private addTerminalCard(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 9

    if-nez p3, :cond_0

    .line 403
    new-instance p3, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda10;

    invoke-direct {p3, p0, p1}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda10;-><init>(Lcom/yuegchat/app/activities/HomeActivity;Ljava/lang/String;)V

    .line 404
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 405
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v3, 0x14

    .line 406
    invoke-direct {p0, v3}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x12

    invoke-direct {p0, v5}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v5}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v5

    invoke-virtual {v0, v4, v6, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 407
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const-string v4, "#131729"

    .line 408
    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v3, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const-string v2, "#1A00D8C6"

    .line 409
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    const/4 v4, 0x1

    invoke-virtual {v3, v4, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 410
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v5, -0x2

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0xe

    .line 411
    invoke-direct {p0, v3}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v6

    const/4 v7, 0x6

    invoke-direct {p0, v7}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v3}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v7}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v7

    invoke-virtual {v2, v6, v8, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 412
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 413
    new-instance p3, Landroid/widget/LinearLayout;

    invoke-direct {p3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {p3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 414
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string p1, "#00D8C6"

    .line 415
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 416
    invoke-virtual {p3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 417
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string p2, "#868FB8"

    .line 418
    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41400000    # 12.0f

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p2, 0x4

    .line 419
    invoke-direct {p0, p2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result p2

    invoke-virtual {v2, v1, p2, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {p3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 420
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p2, v1, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 421
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string p3, ">"

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 422
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41a00000    # 20.0f

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 423
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 424
    iget-object p1, p0, Lcom/yuegchat/app/activities/HomeActivity;->terminalLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private buildChatsPage()Landroid/widget/LinearLayout;
    .locals 4

    .line 364
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 365
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 366
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/yuegchat/app/activities/HomeActivity;->chatListLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 367
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lcom/yuegchat/app/activities/HomeActivity;->chatListLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 368
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private buildCommunityPage()Landroid/widget/LinearLayout;
    .locals 4

    .line 468
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 469
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 470
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/yuegchat/app/activities/HomeActivity;->communityLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 471
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lcom/yuegchat/app/activities/HomeActivity;->communityLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 472
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private buildContactsPage()Landroid/widget/LinearLayout;
    .locals 4

    .line 459
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 460
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 461
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/yuegchat/app/activities/HomeActivity;->contactLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 462
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lcom/yuegchat/app/activities/HomeActivity;->contactLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 463
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private buildCyberBottomNav()Landroid/widget/LinearLayout;
    .locals 5

    .line 306
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 307
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v2, "#131729"

    .line 308
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/4 v2, 0x6

    .line 309
    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x16

    invoke-direct {p0, v4}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/16 v3, 0x11

    .line 310
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-array v2, v2, [Landroid/view/View;

    const-string v3, "\ud83d\udcac"

    const-string v4, "\u6d88\u606f"

    .line 312
    invoke-direct {p0, v3, v4, v1, v0}, Lcom/yuegchat/app/activities/HomeActivity;->makeCyberTab(Ljava/lang/String;Ljava/lang/String;ILandroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v3

    aput-object v3, v2, v1

    const-string v1, "\ud83d\udc65"

    const-string v3, "\u8054\u7cfb\u4eba"

    const/4 v4, 0x1

    .line 313
    invoke-direct {p0, v1, v3, v4, v0}, Lcom/yuegchat/app/activities/HomeActivity;->makeCyberTab(Ljava/lang/String;Ljava/lang/String;ILandroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    aput-object v1, v2, v4

    const-string v1, "\ud83c\udf10"

    const-string v3, "\u793e\u533a"

    const/4 v4, 0x2

    .line 314
    invoke-direct {p0, v1, v3, v4, v0}, Lcom/yuegchat/app/activities/HomeActivity;->makeCyberTab(Ljava/lang/String;Ljava/lang/String;ILandroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    aput-object v1, v2, v4

    const-string v1, "\u2728"

    const-string v3, "\u52a8\u6001"

    const/4 v4, 0x3

    .line 315
    invoke-direct {p0, v1, v3, v4, v0}, Lcom/yuegchat/app/activities/HomeActivity;->makeCyberTab(Ljava/lang/String;Ljava/lang/String;ILandroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    aput-object v1, v2, v4

    const-string v1, "\ud83d\udda5"

    const-string v3, "\u7ec8\u7aef"

    const/4 v4, 0x4

    .line 316
    invoke-direct {p0, v1, v3, v4, v0}, Lcom/yuegchat/app/activities/HomeActivity;->makeCyberTab(Ljava/lang/String;Ljava/lang/String;ILandroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    aput-object v1, v2, v4

    const-string v1, "\ud83d\udc64"

    const-string v3, "\u6211\u7684"

    const/4 v4, 0x5

    .line 317
    invoke-direct {p0, v1, v3, v4, v0}, Lcom/yuegchat/app/activities/HomeActivity;->makeCyberTab(Ljava/lang/String;Ljava/lang/String;ILandroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    aput-object v1, v2, v4

    iput-object v2, p0, Lcom/yuegchat/app/activities/HomeActivity;->tabViews:[Landroid/view/View;

    return-object v0
.end method

.method private buildCyberTopBar()Landroid/widget/LinearLayout;
    .locals 11

    .line 104
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 105
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x8

    .line 106
    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x28

    invoke-direct {p0, v4}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/16 v3, 0x10

    .line 107
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const-string v3, "#080A14"

    .line 108
    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 111
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v4, "\u2630"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v4, "#F8FBFF"

    .line 112
    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v5, 0xa

    .line 113
    invoke-direct {p0, v5}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v6

    const/4 v7, 0x4

    invoke-direct {p0, v7}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v8

    const/16 v9, 0xc

    invoke-direct {p0, v9}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v9

    invoke-direct {p0, v7}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v10

    invoke-virtual {v3, v6, v8, v9, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 114
    new-instance v6, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda11;

    invoke-direct {v6, p0}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda11;-><init>(Lcom/yuegchat/app/activities/HomeActivity;)V

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 115
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 117
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v6, "YUegChat"

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 118
    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v6, 0x0

    const/4 v8, 0x1

    .line 119
    invoke-virtual {v3, v6, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 120
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v6, v1, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 122
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "\ud83d\udd0d"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 123
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-direct {p0, v5}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v7}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v5}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v7}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v6

    invoke-virtual {v1, v3, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 124
    new-instance v3, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda15;

    invoke-direct {v3, p0}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda15;-><init>(Lcom/yuegchat/app/activities/HomeActivity;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 125
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 127
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "\uff0b"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v3, "#00D8C6"

    .line 128
    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 129
    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v7}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v7}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 130
    new-instance v2, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, v1}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda7;-><init>(Lcom/yuegchat/app/activities/HomeActivity;Landroid/widget/TextView;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 131
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private buildDrawer()Landroid/widget/LinearLayout;
    .locals 17

    move-object/from16 v0, p0

    .line 153
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const-string v2, "#0F1A2B"

    .line 154
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 156
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 157
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x12

    .line 158
    invoke-direct {v0, v4}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v5

    const/16 v6, 0x2c

    invoke-direct {v0, v6}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v6

    invoke-direct {v0, v4}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v7

    const/16 v8, 0x18

    invoke-direct {v0, v8}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v8

    invoke-virtual {v2, v5, v6, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 161
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v6, "\u2190 \u8fd4\u56de"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v6, "#00F0FF"

    .line 162
    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41700000    # 15.0f

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 163
    invoke-direct {v0, v4}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v4

    const/4 v8, 0x0

    invoke-virtual {v5, v8, v8, v8, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 164
    new-instance v4, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda16;

    invoke-direct {v4, v0}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda16;-><init>(Lcom/yuegchat/app/activities/HomeActivity;)V

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 165
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 168
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 169
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v5, 0x4

    .line 170
    invoke-direct {v0, v5}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v9

    const/16 v10, 0xc

    invoke-direct {v0, v10}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v11

    invoke-virtual {v4, v8, v9, v8, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 171
    new-instance v9, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda17;

    invoke-direct {v9, v0}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda17;-><init>(Lcom/yuegchat/app/activities/HomeActivity;)V

    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 v9, 0x50

    .line 174
    invoke-direct {v0, v9}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v9

    .line 175
    new-instance v11, Landroid/widget/FrameLayout;

    invoke-direct {v11, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 177
    new-instance v12, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v12}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v12, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/4 v13, 0x3

    .line 178
    invoke-direct {v0, v13}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v14

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v15

    invoke-virtual {v12, v14, v15}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v12, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 179
    new-instance v14, Landroid/view/View;

    invoke-direct {v14, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v15, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v7, 0x10

    invoke-direct {v0, v7}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v16

    add-int v10, v9, v16

    invoke-direct {v0, v7}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v16

    add-int v5, v9, v16

    invoke-direct {v15, v10, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v15}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v14, v12}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 180
    invoke-virtual {v11, v14}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 181
    invoke-direct {v0, v9}, Lcom/yuegchat/app/activities/HomeActivity;->makeSimpleAvatar(I)Landroid/view/View;

    move-result-object v5

    .line 182
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v9, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v9, 0x11

    iput v9, v10, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-virtual {v5, v10}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 183
    invoke-virtual {v11, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v4, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 185
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 186
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v10, 0xe

    invoke-direct {v0, v10}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v11

    invoke-virtual {v5, v11, v8, v8, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 187
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v11, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v11, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 188
    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v12, v0, Lcom/yuegchat/app/activities/HomeActivity;->drawerName:Landroid/widget/TextView;

    const-string v14, "\u52a0\u8f7d\u4e2d..."

    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 189
    iget-object v12, v0, Lcom/yuegchat/app/activities/HomeActivity;->drawerName:Landroid/widget/TextView;

    const-string v14, "#FFFFFF"

    invoke-static {v14}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v15

    invoke-virtual {v12, v15}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v12, v0, Lcom/yuegchat/app/activities/HomeActivity;->drawerName:Landroid/widget/TextView;

    const/high16 v15, 0x41a00000    # 20.0f

    invoke-virtual {v12, v15}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v12, v0, Lcom/yuegchat/app/activities/HomeActivity;->drawerName:Landroid/widget/TextView;

    const/4 v15, 0x0

    invoke-virtual {v12, v15, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    iget-object v12, v0, Lcom/yuegchat/app/activities/HomeActivity;->drawerName:Landroid/widget/TextView;

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 190
    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v9, "\u4e13\u5c5e"

    invoke-virtual {v12, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v12, v9}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v9, 0x41100000    # 9.0f

    invoke-virtual {v12, v9}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v15, 0x6

    .line 191
    invoke-direct {v0, v15}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v9

    const/4 v7, 0x2

    invoke-direct {v0, v7}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v15}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v13}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v15

    invoke-virtual {v12, v9, v10, v7, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 192
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v9, 0x8

    invoke-direct {v0, v9}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v7, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v7, v3, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v12, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 193
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v7, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v15, 0x6

    invoke-direct {v0, v15}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v3

    iput v3, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v12, v7}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 194
    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 195
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/yuegchat/app/activities/HomeActivity;->drawerAccount:Landroid/widget/TextView;

    const-string v7, ""

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v3, v0, Lcom/yuegchat/app/activities/HomeActivity;->drawerAccount:Landroid/widget/TextView;

    const-string v11, "#B0D8E0"

    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v3, v0, Lcom/yuegchat/app/activities/HomeActivity;->drawerAccount:Landroid/widget/TextView;

    const/high16 v11, 0x41500000    # 13.0f

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v3, v0, Lcom/yuegchat/app/activities/HomeActivity;->drawerAccount:Landroid/widget/TextView;

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 196
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/yuegchat/app/activities/HomeActivity;->drawerSig:Landroid/widget/TextView;

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v3, v0, Lcom/yuegchat/app/activities/HomeActivity;->drawerSig:Landroid/widget/TextView;

    const-string v7, "#F0FDFF"

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v3, v0, Lcom/yuegchat/app/activities/HomeActivity;->drawerSig:Landroid/widget/TextView;

    const/high16 v7, 0x41600000    # 14.0f

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v3, v0, Lcom/yuegchat/app/activities/HomeActivity;->drawerSig:Landroid/widget/TextView;

    const/4 v7, 0x4

    invoke-direct {v0, v7}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v11

    invoke-virtual {v3, v8, v11, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v3, v0, Lcom/yuegchat/app/activities/HomeActivity;->drawerSig:Landroid/widget/TextView;

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 197
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v3, v8, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 198
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "\u7f16\u8f91\u8d44\u6599"

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {v14}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41300000    # 11.0f

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v5, 0xe

    .line 199
    invoke-direct {v0, v5}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v7

    const/4 v11, 0x7

    invoke-direct {v0, v11}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v5}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v14

    invoke-direct {v0, v11}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v5

    invoke-virtual {v3, v7, v12, v14, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-direct/range {p0 .. p0}, Lcom/yuegchat/app/activities/HomeActivity;->makeNeonStroke()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 200
    new-instance v5, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda18;

    invoke-direct {v5, v0}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda18;-><init>(Lcom/yuegchat/app/activities/HomeActivity;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 201
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 204
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 205
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-direct {v0, v9}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v4

    invoke-virtual {v3, v8, v8, v8, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const-string v4, "\ud83d\udd37"

    const-string v5, "\ud83d\udd36"

    const-string v7, "\ud83d\udca0"

    const-string v11, "\ud83d\udd39"

    const-string v12, "\ud83d\udcdb"

    .line 206
    filled-new-array {v4, v5, v7, v11, v12}, [Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    :goto_0
    const/4 v7, 0x5

    if-ge v5, v7, :cond_0

    aget-object v7, v4, v5

    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x41800000    # 16.0f

    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v7, 0x4

    invoke-direct {v0, v7}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v12

    invoke-virtual {v11, v8, v8, v12, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 207
    :cond_0
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "VIP\u4f1a\u5458"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v5, "#FFD700"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41100000    # 9.0f

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 208
    invoke-direct {v0, v9}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v13}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v9}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v13}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v14

    invoke-virtual {v4, v7, v11, v12, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 209
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-direct {v0, v9}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v7, v11}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v11

    const/4 v12, 0x1

    invoke-virtual {v7, v12, v11}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 210
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v10, 0x6

    invoke-direct {v0, v10}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v10

    iput v10, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 211
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 213
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v13}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v7

    const/4 v10, -0x1

    invoke-direct {v4, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 214
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v7, 0x2

    new-array v11, v7, [I

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    aput v6, v11, v8

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    const/4 v6, 0x1

    aput v5, v11, v6

    invoke-virtual {v4, v11}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    sget-object v5, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setOrientation(Landroid/graphics/drawable/GradientDrawable$Orientation;)V

    invoke-direct {v0, v7}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 215
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 217
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x1

    invoke-direct {v0, v5}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v6

    invoke-direct {v4, v10, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string v4, "#1E3355"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 218
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v5}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v6

    invoke-direct {v4, v10, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0xc

    invoke-direct {v0, v5}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v9}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v6

    invoke-virtual {v4, v8, v5, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v3, 0x0

    .line 221
    move-object v15, v3

    check-cast v15, Landroid/view/View$OnClickListener;

    const-string v4, "\u76f8\u518c"

    invoke-direct {v0, v2, v4, v3}, Lcom/yuegchat/app/activities/HomeActivity;->addDrawerItem(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    const-string v4, "\u6536\u85cf"

    invoke-direct {v0, v2, v4, v3}, Lcom/yuegchat/app/activities/HomeActivity;->addDrawerItem(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    const-string v4, "\u6587\u4ef6"

    invoke-direct {v0, v2, v4, v3}, Lcom/yuegchat/app/activities/HomeActivity;->addDrawerItem(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    const-string v3, "\u94b1\u5305"

    const-string v4, "\u4e2a\u6027\u88c5\u626e"

    .line 222
    invoke-direct {v0, v2, v3, v4}, Lcom/yuegchat/app/activities/HomeActivity;->addDrawerItemSub(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "\u4f1a\u5458\u4e2d\u5fc3"

    const-string v4, "VIP\u7279\u6743"

    invoke-direct {v0, v2, v3, v4}, Lcom/yuegchat/app/activities/HomeActivity;->addDrawerItemSub(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "\u8bbe\u7f6e"

    const-string v4, "\u591c\u95f4"

    invoke-direct {v0, v2, v3, v4}, Lcom/yuegchat/app/activities/HomeActivity;->addDrawerItemSub(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "\u63d2\u4ef6"

    const-string v4, "\u63d2\u4ef6"

    invoke-direct {v0, v2, v3, v4}, Lcom/yuegchat/app/activities/HomeActivity;->addDrawerItemSub(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 223
    new-instance v3, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda19;

    invoke-direct {v3, v0}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda19;-><init>(Lcom/yuegchat/app/activities/HomeActivity;)V

    const-string v4, "\u63d2\u4ef6\u5f00\u53d1\u6307\u5357"

    invoke-direct {v0, v2, v4, v3}, Lcom/yuegchat/app/activities/HomeActivity;->addDrawerItem(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 224
    new-instance v3, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda20;

    invoke-direct {v3, v0}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda20;-><init>(Lcom/yuegchat/app/activities/HomeActivity;)V

    const-string v4, "Shizuku\u7ec8\u7aef"

    invoke-direct {v0, v2, v4, v3}, Lcom/yuegchat/app/activities/HomeActivity;->addDrawerItem(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 225
    new-instance v3, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda21;

    invoke-direct {v3, v0}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda21;-><init>(Lcom/yuegchat/app/activities/HomeActivity;)V

    const-string v4, "\u8d26\u53f7\u5b89\u5168"

    invoke-direct {v0, v2, v4, v3}, Lcom/yuegchat/app/activities/HomeActivity;->addDrawerItem(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 227
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x1

    invoke-direct {v0, v5}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v6

    invoke-direct {v4, v10, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string v4, "#1E3355"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 228
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v5}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v6

    invoke-direct {v4, v10, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0xe

    invoke-direct {v0, v5}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v6

    invoke-direct {v0, v5}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v7

    invoke-virtual {v4, v8, v6, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 231
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v4, "\u9000\u51fa\u767b\u5f55"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v4, "#FF2A48"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41700000    # 15.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v4, 0x11

    .line 232
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v4, 0xe

    invoke-direct {v0, v4}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v4}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v4

    invoke-virtual {v3, v8, v5, v8, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 233
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const-string v5, "#1AFF2A48"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v5, 0x1a

    invoke-direct {v0, v5}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const-string v5, "#FF2A48"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    const/4 v6, 0x1

    invoke-virtual {v4, v6, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 234
    new-instance v4, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda22;

    invoke-direct {v4, v0}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda22;-><init>(Lcom/yuegchat/app/activities/HomeActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 235
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 237
    invoke-direct/range {p0 .. p0}, Lcom/yuegchat/app/activities/HomeActivity;->loadUserInfo()V

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 238
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v2
.end method

.method private buildMomentPage()Landroid/widget/LinearLayout;
    .locals 4

    .line 549
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 550
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 551
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/yuegchat/app/activities/HomeActivity;->momentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 552
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lcom/yuegchat/app/activities/HomeActivity;->momentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 553
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private buildProfilePage()Landroid/widget/LinearLayout;
    .locals 4

    .line 382
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 383
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 384
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/yuegchat/app/activities/HomeActivity;->profileLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 385
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lcom/yuegchat/app/activities/HomeActivity;->profileLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 386
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private buildTerminalPage()Landroid/widget/LinearLayout;
    .locals 4

    .line 373
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 374
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 375
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/yuegchat/app/activities/HomeActivity;->terminalLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 376
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lcom/yuegchat/app/activities/HomeActivity;->terminalLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 377
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private dp(I)I
    .locals 1

    int-to-float p1, p1

    .line 757
    invoke-virtual {p0}, Lcom/yuegchat/app/activities/HomeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private formatTime(J)Ljava/lang/String;
    .locals 7

    .line 748
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p1

    const-wide/32 v2, 0xea60

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    const-string p1, "\u521a\u521a"

    return-object p1

    :cond_0
    const-wide/32 v4, 0x36ee80

    cmp-long v6, v0, v4

    if-gez v6, :cond_1

    .line 751
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    div-long/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, "\u5206\u949f\u524d"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    const-wide/32 v2, 0x5265c00

    cmp-long v6, v0, v2

    if-gez v6, :cond_2

    .line 752
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    div-long/2addr v0, v4

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, "\u5c0f\u65f6\u524d"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2
    const-wide/32 v4, 0x240c8400

    cmp-long v6, v0, v4

    if-gez v6, :cond_3

    .line 753
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    div-long/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, "\u5929\u524d"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 754
    :cond_3
    new-instance v0, Ljava/text/SimpleDateFormat;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    const-string v2, "MM/dd"

    invoke-direct {v0, v2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p1, p2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private loadUserInfo()V
    .locals 4

    .line 137
    iget-object v0, p0, Lcom/yuegchat/app/activities/HomeActivity;->currentAccount:Ljava/lang/String;

    if-nez v0, :cond_0

    return-void

    .line 138
    :cond_0
    invoke-static {p0}, Lcom/yuegchat/app/database/DatabaseHelper;->getInstance(Landroid/content/Context;)Lcom/yuegchat/app/database/DatabaseHelper;

    move-result-object v0

    iget-object v1, p0, Lcom/yuegchat/app/activities/HomeActivity;->currentAccount:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/yuegchat/app/database/DatabaseHelper;->getUserByAccount(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 139
    iget-object v1, p0, Lcom/yuegchat/app/activities/HomeActivity;->currentAccount:Ljava/lang/String;

    .line 140
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v1, "username"

    .line 141
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "signature"

    .line 142
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    const-string v2, ""

    .line 144
    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 145
    iget-object v0, p0, Lcom/yuegchat/app/activities/HomeActivity;->tvName:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 146
    :cond_2
    iget-object v0, p0, Lcom/yuegchat/app/activities/HomeActivity;->drawerName:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 147
    :cond_3
    iget-object v0, p0, Lcom/yuegchat/app/activities/HomeActivity;->drawerAccount:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8d26\u53f7: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/yuegchat/app/activities/HomeActivity;->currentAccount:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 148
    :cond_4
    iget-object v0, p0, Lcom/yuegchat/app/activities/HomeActivity;->drawerSig:Landroid/widget/TextView;

    if-eqz v0, :cond_6

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v2, "\u8fd9\u4e2a\u4eba\u5f88\u61d2\uff0c\u4ec0\u4e48\u90fd\u6ca1\u5199"

    :cond_5
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_6
    return-void
.end method

.method private makeActionBtn(Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 2

    .line 687
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 688
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p1, 0x6

    invoke-direct {p0, p1}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result p2

    const/4 p3, 0x4

    invoke-direct {p0, p3}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, p1}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result p1

    invoke-direct {p0, p3}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result p3

    invoke-virtual {v0, p2, v1, p1, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private makeCardBg()Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 741
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const-string v1, "#1C2333"

    .line 742
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const-string v1, "#2200E5FF"

    .line 743
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object v0
.end method

.method private makeContactItem(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)Landroid/widget/LinearLayout;
    .locals 5

    .line 648
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 649
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x14

    const/16 v3, 0x10

    .line 650
    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 651
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const-string v2, "#141A26"

    .line 652
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 654
    new-instance v2, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0, p5, p1}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda12;-><init>(Lcom/yuegchat/app/activities/HomeActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 p5, 0x30

    .line 661
    invoke-direct {p0, p5}, Lcom/yuegchat/app/activities/HomeActivity;->makeSimpleAvatar(I)Landroid/view/View;

    move-result-object p5

    invoke-virtual {v0, p5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 662
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v2, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 663
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {p5, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 665
    new-instance p5, Landroid/widget/LinearLayout;

    invoke-direct {p5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 666
    invoke-virtual {p5, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 667
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, -0x1

    .line 668
    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41700000    # 15.0f

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p1, 0x0

    invoke-virtual {v3, p1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 669
    invoke-virtual {p5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 670
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string p2, "#66FFFFFF"

    .line 671
    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41400000    # 12.0f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 672
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 673
    invoke-virtual {p5, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 674
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-direct {p1, v1, v4, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p5, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-wide/16 p1, 0x0

    cmp-long p5, p3, p1

    if-lez p5, :cond_0

    .line 677
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 678
    invoke-direct {p0, p3, p4}, Lcom/yuegchat/app/activities/HomeActivity;->formatTime(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string p2, "#44FFFFFF"

    .line 679
    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41300000    # 11.0f

    .line 680
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 681
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_0
    return-object v0
.end method

.method private makeCyberTab(Ljava/lang/String;Ljava/lang/String;ILandroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    .locals 6

    .line 323
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 324
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0x12

    .line 325
    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v3

    const/4 v4, 0x2

    invoke-direct {p0, v4}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v4}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 326
    new-instance v2, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, p3}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda5;-><init>(Lcom/yuegchat/app/activities/HomeActivity;I)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 327
    new-instance p3, Landroid/widget/TextView;

    invoke-direct {p3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41b00000    # 22.0f

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 328
    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setGravity(I)V

    const-string p1, "icon"

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 329
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x41300000    # 11.0f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 330
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setGravity(I)V

    const-string p2, "#868FB8"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const-string p2, "label"

    .line 331
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 332
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, 0x0

    const/4 p3, -0x2

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p1, p2, p3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p4, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private makeEmptyView(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 727
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string p1, "#66FFFFFF"

    .line 728
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 p1, 0x11

    .line 729
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 p1, 0x0

    const/16 v1, 0x50

    invoke-virtual {v0, p1, v1, p1, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private makeGradient()Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 734
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x2

    new-array v1, v1, [I

    const-string v2, "#00E5FF"

    .line 735
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x0

    aput v2, v1, v3

    const-string v2, "#7C4DFF"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    aput v2, v1, v3

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    .line 736
    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setOrientation(Landroid/graphics/drawable/GradientDrawable$Orientation;)V

    const/high16 v1, 0x41e00000    # 28.0f

    .line 737
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method private makeNeonStroke()Landroid/graphics/drawable/GradientDrawable;
    .locals 3

    .line 275
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const-string v1, "#1A00F0FF"

    .line 276
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v1, 0xe

    invoke-direct {p0, v1}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const-string v1, "#00F0FF"

    .line 277
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object v0
.end method

.method private makeSimpleAvatar(I)Landroid/view/View;
    .locals 5

    .line 715
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 716
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, p1, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 717
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v2, 0x2

    new-array v2, v2, [I

    const-string v3, "#00D8C6"

    .line 718
    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x0

    aput v3, v2, v4

    const-string v3, "#297BFF"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x1

    aput v3, v2, v4

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    .line 719
    invoke-virtual {v1, v4}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0x11

    .line 720
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 721
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "\ud83d\udc64"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p1, p1

    const v3, 0x3eb33333    # 0.35f

    mul-float p1, p1, v3

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 722
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private refreshChatList()V
    .locals 10

    .line 588
    iget-object v0, p0, Lcom/yuegchat/app/activities/HomeActivity;->chatListLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 589
    invoke-static {p0}, Lcom/yuegchat/app/database/DatabaseHelper;->getInstance(Landroid/content/Context;)Lcom/yuegchat/app/database/DatabaseHelper;

    move-result-object v0

    .line 590
    iget-object v1, p0, Lcom/yuegchat/app/activities/HomeActivity;->currentAccount:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/yuegchat/app/database/DatabaseHelper;->getLastMessages(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 591
    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/yuegchat/app/activities/HomeActivity;->chatListLayout:Landroid/widget/LinearLayout;

    const-string v2, "\u6682\u65e0\u804a\u5929\u8bb0\u5f55\n\u53bb\u6dfb\u52a0\u597d\u53cb\u5f00\u59cb\u804a\u5929\u5427"

    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->makeEmptyView(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 592
    :cond_0
    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "sender_id"

    .line 593
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "receiver_id"

    .line 594
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 595
    iget-object v3, p0, Lcom/yuegchat/app/activities/HomeActivity;->currentAccount:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    move-object v9, v2

    goto :goto_1

    :cond_1
    move-object v9, v1

    :goto_1
    const-string v1, "username"

    .line 596
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-string v1, "content"

    .line 597
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "timestamp"

    .line 598
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    .line 600
    :try_start_0
    invoke-static {v1}, Lcom/yuegchat/app/utils/CryptoUtils;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 601
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x19

    if-le v2, v3, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "..."

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    const-string v1, "\ud83d\udd12 \u52a0\u5bc6\u6d88\u606f"

    :cond_2
    :goto_2
    move-object v6, v1

    .line 603
    iget-object v1, p0, Lcom/yuegchat/app/activities/HomeActivity;->chatListLayout:Landroid/widget/LinearLayout;

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lcom/yuegchat/app/activities/HomeActivity;->makeContactItem(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 605
    :cond_3
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    return-void
.end method

.method private refreshCommunity()V
    .locals 24

    move-object/from16 v0, p0

    .line 477
    iget-object v1, v0, Lcom/yuegchat/app/activities/HomeActivity;->communityLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 478
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 479
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    invoke-direct {v0, v3}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v4

    const/16 v5, 0xc

    invoke-direct {v0, v5}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v6

    invoke-direct {v0, v3}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v5}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v8

    invoke-virtual {v1, v4, v6, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 480
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 481
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v6, "\ud83c\udf10 \u793e\u533a\u5e7f\u573a"

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v6, "#F8FBFF"

    .line 482
    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41900000    # 18.0f

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v6, 0x0

    const/4 v7, 0x1

    invoke-virtual {v4, v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 483
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v8, v2, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 484
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v8, "\uff0b \u53d1\u5e16"

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v8, "#00D8C6"

    .line 485
    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v11, 0x41500000    # 13.0f

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 486
    invoke-direct {v0, v5}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v11

    const/4 v12, 0x6

    invoke-direct {v0, v12}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v13

    invoke-direct {v0, v5}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v12}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v14

    invoke-virtual {v4, v11, v13, v5, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-direct/range {p0 .. p0}, Lcom/yuegchat/app/activities/HomeActivity;->makeNeonStroke()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 487
    new-instance v5, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda1;

    invoke-direct {v5, v0}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda1;-><init>(Lcom/yuegchat/app/activities/HomeActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 488
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v4, v0, Lcom/yuegchat/app/activities/HomeActivity;->communityLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 490
    invoke-static/range {p0 .. p0}, Lcom/yuegchat/app/database/DatabaseHelper;->getInstance(Landroid/content/Context;)Lcom/yuegchat/app/database/DatabaseHelper;

    move-result-object v1

    .line 491
    iget-object v4, v0, Lcom/yuegchat/app/activities/HomeActivity;->currentAccount:Ljava/lang/String;

    invoke-virtual {v1, v4}, Lcom/yuegchat/app/database/DatabaseHelper;->getFriends(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4

    .line 492
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iget-object v11, v0, Lcom/yuegchat/app/activities/HomeActivity;->currentAccount:Ljava/lang/String;

    invoke-interface {v5, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 493
    :goto_0
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v11

    if-eqz v11, :cond_0

    const-string v11, "friend_id"

    invoke-interface {v4, v11}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v11

    invoke-interface {v4, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v5, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 494
    :cond_0
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    .line 496
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x0

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 497
    invoke-virtual {v1, v11}, Lcom/yuegchat/app/database/DatabaseHelper;->getMoments(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v13

    .line 498
    :goto_2
    invoke-interface {v13}, Landroid/database/Cursor;->moveToNext()Z

    move-result v14

    if-eqz v14, :cond_4

    const-string v5, "moment_id"

    .line 500
    invoke-interface {v13, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v13, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    const-string v5, "content"

    .line 501
    invoke-interface {v13, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v13, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-string v10, "timestamp"

    .line 502
    invoke-interface {v13, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    move-object/from16 v16, v4

    invoke-interface {v13, v10}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    .line 503
    invoke-virtual {v1, v11}, Lcom/yuegchat/app/database/DatabaseHelper;->getUserByAccount(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v10

    .line 504
    invoke-interface {v10}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v17

    if-eqz v17, :cond_1

    const-string v6, "username"

    invoke-interface {v10, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v10, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    goto :goto_3

    :cond_1
    move-object v6, v11

    :goto_3
    invoke-interface {v10}, Landroid/database/Cursor;->close()V

    .line 505
    invoke-virtual {v1, v14, v15}, Lcom/yuegchat/app/database/DatabaseHelper;->getLikeCount(J)I

    move-result v10

    invoke-virtual {v1, v14, v15}, Lcom/yuegchat/app/database/DatabaseHelper;->getCommentCount(J)I

    move-result v2

    .line 506
    iget-object v12, v0, Lcom/yuegchat/app/activities/HomeActivity;->currentAccount:Ljava/lang/String;

    invoke-virtual {v1, v14, v15, v12}, Lcom/yuegchat/app/database/DatabaseHelper;->isLiked(JLjava/lang/String;)Z

    move-result v12

    .line 508
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 509
    invoke-virtual {v9, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-direct/range {p0 .. p0}, Lcom/yuegchat/app/activities/HomeActivity;->makeCardBg()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v9, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v7, 0x12

    move-object/from16 v18, v11

    .line 510
    invoke-direct {v0, v7}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v11

    move-object/from16 v19, v13

    const/16 v13, 0xe

    move/from16 v20, v2

    invoke-direct {v0, v13}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v7}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v7

    const/16 v13, 0x8

    invoke-direct {v0, v13}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v13

    invoke-virtual {v9, v11, v2, v7, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 511
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v11, -0x2

    invoke-direct {v2, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v7, 0xe

    .line 512
    invoke-direct {v0, v7}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v11

    move-object/from16 v21, v1

    const/4 v13, 0x6

    invoke-direct {v0, v13}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v1

    invoke-direct {v0, v7}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v7

    move-wide/from16 v22, v14

    invoke-direct {v0, v13}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v14

    invoke-virtual {v2, v11, v1, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 514
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 515
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0x26

    .line 516
    invoke-direct {v0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->makeSimpleAvatar(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 517
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41600000    # 14.0f

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v11, 0x0

    const/4 v13, 0x1

    invoke-virtual {v2, v11, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 518
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/4 v13, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v14, v13, v11, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v11, 0xa

    invoke-direct {v0, v11}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v13

    iput v13, v14, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v1, v2, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 519
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-direct {v0, v3, v4}, Lcom/yuegchat/app/activities/HomeActivity;->formatTime(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v3, "#868FB8"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41300000    # 11.0f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 520
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 522
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v2, "#E6F7FA"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-direct {v0, v11}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v11}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v4

    const/4 v7, 0x0

    invoke-virtual {v1, v7, v2, v7, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 524
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 525
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v4, 0x6

    invoke-direct {v0, v4}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v11

    invoke-virtual {v1, v7, v11, v7, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    if-eqz v12, :cond_2

    const-string v7, "\u2764\ufe0f"

    goto :goto_4

    :cond_2
    const-string v7, "\ud83e\udd0d"

    .line 526
    :goto_4
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ""

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    if-eqz v12, :cond_3

    const-string v12, "#FF2A48"

    invoke-static {v12}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v12

    goto :goto_5

    :cond_3
    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v12

    :goto_5
    invoke-direct {v0, v7, v11, v12}, Lcom/yuegchat/app/activities/HomeActivity;->makeActionBtn(Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v7

    .line 527
    new-instance v11, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda8;

    move-object/from16 v12, v21

    move-wide/from16 v13, v22

    invoke-direct {v11, v0, v12, v13, v14}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda8;-><init>(Lcom/yuegchat/app/activities/HomeActivity;Lcom/yuegchat/app/database/DatabaseHelper;J)V

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 528
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 529
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v15, -0x2

    invoke-direct {v7, v2, v15, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 530
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v4, v20

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    const-string v10, "\ud83d\udcac"

    invoke-direct {v0, v10, v2, v4}, Lcom/yuegchat/app/activities/HomeActivity;->makeActionBtn(Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    .line 531
    new-instance v4, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda6;

    invoke-direct {v4, v0, v13, v14}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda6;-><init>(Lcom/yuegchat/app/activities/HomeActivity;J)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 532
    invoke-virtual {v1, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 534
    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    const-string v3, "\u2197"

    const-string v4, "\u5206\u4eab"

    invoke-direct {v0, v3, v4, v2}, Lcom/yuegchat/app/activities/HomeActivity;->makeActionBtn(Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    .line 535
    new-instance v3, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda13;

    invoke-direct {v3, v0, v6, v5}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda13;-><init>(Lcom/yuegchat/app/activities/HomeActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 540
    invoke-virtual {v1, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 541
    iget-object v1, v0, Lcom/yuegchat/app/activities/HomeActivity;->communityLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v1, v12

    move-object/from16 v4, v16

    move-object/from16 v11, v18

    move-object/from16 v13, v19

    const/4 v2, 0x0

    const/16 v3, 0x10

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v9, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v12, 0x6

    goto/16 :goto_2

    :cond_4
    move-object v12, v1

    move-object/from16 v16, v4

    move-object/from16 v19, v13

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v15, -0x2

    .line 543
    invoke-interface/range {v19 .. v19}, Landroid/database/Cursor;->close()V

    const/4 v2, 0x0

    const/16 v3, 0x10

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v9, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v12, 0x6

    goto/16 :goto_1

    :cond_5
    if-nez v5, :cond_6

    .line 545
    iget-object v1, v0, Lcom/yuegchat/app/activities/HomeActivity;->communityLayout:Landroid/widget/LinearLayout;

    const-string v2, "\u793e\u533a\u6682\u65e0\u52a8\u6001\n\u5feb\u6765\u53d1\u7b2c\u4e00\u6761\u5e16\u5b50\u5427"

    invoke-direct {v0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->makeEmptyView(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_6
    return-void
.end method

.method private refreshFriendsList()V
    .locals 8

    .line 609
    iget-object v0, p0, Lcom/yuegchat/app/activities/HomeActivity;->contactLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 610
    invoke-static {p0}, Lcom/yuegchat/app/database/DatabaseHelper;->getInstance(Landroid/content/Context;)Lcom/yuegchat/app/database/DatabaseHelper;

    move-result-object v0

    .line 611
    iget-object v1, p0, Lcom/yuegchat/app/activities/HomeActivity;->currentAccount:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/yuegchat/app/database/DatabaseHelper;->getFriends(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 612
    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v1

    if-nez v1, :cond_0

    .line 613
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 614
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x11

    .line 615
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v4, 0x50

    const/4 v5, 0x0

    .line 616
    invoke-virtual {v1, v5, v4, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 617
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "\u6682\u65e0\u597d\u53cb\n\u5feb\u53bb\u6dfb\u52a0\u597d\u53cb\u5427"

    .line 618
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v5, "#66FFFFFF"

    .line 619
    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41600000    # 14.0f

    .line 620
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 621
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 622
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 624
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v4, "\uff0b \u6dfb\u52a0\u597d\u53cb"

    .line 625
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v4, "#0A0E17"

    .line 626
    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41700000    # 15.0f

    .line 627
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v4, 0x0

    .line 628
    invoke-virtual {v3, v4, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/16 v2, 0x28

    const/16 v4, 0x12

    .line 629
    invoke-virtual {v3, v2, v4, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 630
    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->makeGradient()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 631
    new-instance v2, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda2;-><init>(Lcom/yuegchat/app/activities/HomeActivity;)V

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 632
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v2, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0x18

    .line 633
    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 634
    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 635
    iget-object v2, p0, Lcom/yuegchat/app/activities/HomeActivity;->contactLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 637
    :cond_0
    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "friend_id"

    .line 638
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    const-string v1, "username"

    .line 639
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v1, "signature"

    .line 640
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 641
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    :cond_1
    const-string v1, "\u8fd9\u4e2a\u4eba\u5f88\u61d2\uff0c\u4ec0\u4e48\u90fd\u6ca1\u5199"

    :cond_2
    move-object v4, v1

    .line 642
    iget-object v1, p0, Lcom/yuegchat/app/activities/HomeActivity;->contactLayout:Landroid/widget/LinearLayout;

    const-wide/16 v5, 0x0

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/yuegchat/app/activities/HomeActivity;->makeContactItem(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 644
    :cond_3
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    return-void
.end method

.method private refreshMoments()V
    .locals 13

    .line 558
    iget-object v0, p0, Lcom/yuegchat/app/activities/HomeActivity;->momentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 559
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 560
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v3

    const/16 v4, 0xc

    invoke-direct {p0, v4}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 561
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 562
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "\u2728 \u6211\u7684\u52a8\u6001"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v3, "#F8FBFF"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41900000    # 18.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 563
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 564
    iget-object v2, p0, Lcom/yuegchat/app/activities/HomeActivity;->momentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 566
    invoke-static {p0}, Lcom/yuegchat/app/database/DatabaseHelper;->getInstance(Landroid/content/Context;)Lcom/yuegchat/app/database/DatabaseHelper;

    move-result-object v0

    .line 567
    iget-object v2, p0, Lcom/yuegchat/app/activities/HomeActivity;->currentAccount:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/yuegchat/app/database/DatabaseHelper;->getMoments(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    const/4 v2, 0x0

    .line 569
    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v2, "moment_id"

    .line 571
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getLong(I)J

    const-string v2, "content"

    .line 572
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "timestamp"

    .line 573
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    .line 574
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 575
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->makeCardBg()Landroid/graphics/drawable/Drawable;

    move-result-object v8

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v8, 0x12

    .line 576
    invoke-direct {p0, v8}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v9

    const/16 v10, 0xe

    invoke-direct {p0, v10}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v11

    invoke-direct {p0, v8}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v10}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v12

    invoke-virtual {v3, v9, v11, v8, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 577
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v8, v9, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 578
    invoke-direct {p0, v10}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v9

    const/4 v11, 0x6

    invoke-direct {p0, v11}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v12

    invoke-direct {p0, v10}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v10

    invoke-direct {p0, v11}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v11

    invoke-virtual {v8, v9, v12, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 579
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v2, "#E6F7FA"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v8, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v8, v2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 580
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, v6, v7}, Lcom/yuegchat/app/activities/HomeActivity;->formatTime(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v6, "#868FB8"

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41300000    # 11.0f

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v6, 0x8

    invoke-direct {p0, v6}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v6

    invoke-virtual {v2, v1, v6, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 581
    iget-object v2, p0, Lcom/yuegchat/app/activities/HomeActivity;->momentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v2, 0x1

    goto/16 :goto_0

    .line 583
    :cond_0
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    if-nez v2, :cond_1

    .line 584
    iget-object v0, p0, Lcom/yuegchat/app/activities/HomeActivity;->momentLayout:Landroid/widget/LinearLayout;

    const-string v1, "\u4f60\u8fd8\u6ca1\u6709\u52a8\u6001\n\u53bb\u793e\u533a\u53d1\u5e16\u5427"

    invoke-direct {p0, v1}, Lcom/yuegchat/app/activities/HomeActivity;->makeEmptyView(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_1
    return-void
.end method

.method private refreshProfile()V
    .locals 5

    .line 428
    iget-object v0, p0, Lcom/yuegchat/app/activities/HomeActivity;->profileLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 430
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 431
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0x1e

    .line 432
    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x10

    invoke-direct {p0, v3}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v2, v4, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/16 v2, 0x50

    .line 433
    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->makeSimpleAvatar(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 434
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v3, p0, Lcom/yuegchat/app/activities/HomeActivity;->currentAccount:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v3, "#F8FBFF"

    .line 435
    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41900000    # 18.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/16 v1, 0xa

    .line 436
    invoke-direct {p0, v1}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v1

    invoke-virtual {v2, v4, v1, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 437
    iget-object v1, p0, Lcom/yuegchat/app/activities/HomeActivity;->profileLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 438
    iget-object v0, p0, Lcom/yuegchat/app/activities/HomeActivity;->profileLayout:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda18;-><init>(Lcom/yuegchat/app/activities/HomeActivity;)V

    const-string v2, "\ud83d\udcdd \u7f16\u8f91\u8d44\u6599"

    invoke-direct {p0, v0, v2, v1}, Lcom/yuegchat/app/activities/HomeActivity;->addProfileRow(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 439
    iget-object v0, p0, Lcom/yuegchat/app/activities/HomeActivity;->profileLayout:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda21;-><init>(Lcom/yuegchat/app/activities/HomeActivity;)V

    const-string v2, "\ud83d\udd10 \u5b89\u5168\u8bbe\u7f6e"

    invoke-direct {p0, v0, v2, v1}, Lcom/yuegchat/app/activities/HomeActivity;->addProfileRow(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 440
    iget-object v0, p0, Lcom/yuegchat/app/activities/HomeActivity;->profileLayout:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda3;-><init>(Lcom/yuegchat/app/activities/HomeActivity;)V

    const-string v2, "\ud83d\udcbe \u5907\u4efd\u6062\u590d"

    invoke-direct {p0, v0, v2, v1}, Lcom/yuegchat/app/activities/HomeActivity;->addProfileRow(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 441
    iget-object v0, p0, Lcom/yuegchat/app/activities/HomeActivity;->profileLayout:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda22;

    invoke-direct {v1, p0}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda22;-><init>(Lcom/yuegchat/app/activities/HomeActivity;)V

    const-string v2, "\ud83d\udeaa \u9000\u51fa\u767b\u5f55"

    invoke-direct {p0, v0, v2, v1}, Lcom/yuegchat/app/activities/HomeActivity;->addProfileRow(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private refreshTerminal()V
    .locals 6

    .line 391
    iget-object v0, p0, Lcom/yuegchat/app/activities/HomeActivity;->terminalLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 392
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v1, "\ud83d\udda5 \u7ec8\u7aef\u5de5\u5177\u7bb1"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v1, "#F8FBFF"

    .line 393
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/16 v2, 0x10

    .line 394
    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v2

    const/16 v5, 0x8

    invoke-direct {p0, v5}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v5

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 395
    iget-object v2, p0, Lcom/yuegchat/app/activities/HomeActivity;->terminalLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 396
    new-instance v0, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda20;-><init>(Lcom/yuegchat/app/activities/HomeActivity;)V

    const-string v2, "\ud83d\udda5 \u56fe\u5f62\u7ec8\u7aef"

    const-string v3, "\u5bf9\u63a5Termux/\u81ea\u7814\u7ec8\u7aef\u63a7\u5236\u53f0"

    invoke-direct {p0, v2, v3, v0}, Lcom/yuegchat/app/activities/HomeActivity;->addTerminalCard(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 397
    new-instance v0, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda20;-><init>(Lcom/yuegchat/app/activities/HomeActivity;)V

    const-string v2, "\u2699\ufe0f Shizuku\u5de5\u5177\u7bb1"

    const-string v3, "Shizuku\u6743\u9650\u7ba1\u7406\u3001ADB Shell"

    invoke-direct {p0, v2, v3, v0}, Lcom/yuegchat/app/activities/HomeActivity;->addTerminalCard(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 398
    new-instance v0, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda4;-><init>(Lcom/yuegchat/app/activities/HomeActivity;)V

    const-string v2, "\ud83e\udde9 \u63d2\u4ef6\u5e02\u573a"

    const-string v3, "\u5b89\u88c5\u3001\u7ba1\u7406\u81ea\u5b9a\u4e49JS\u63d2\u4ef6"

    invoke-direct {p0, v2, v3, v0}, Lcom/yuegchat/app/activities/HomeActivity;->addTerminalCard(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    const-string v0, "\ud83d\udcdc \u8fd0\u7ef4\u811a\u672c\u5e93"

    const-string v2, "\u4e00\u952e\u6267\u884c\u5e38\u7528\u73a9\u673a\u547d\u4ee4"

    .line 399
    invoke-direct {p0, v0, v2, v1}, Lcom/yuegchat/app/activities/HomeActivity;->addTerminalCard(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private showCommentDialog(J)V
    .locals 8

    .line 693
    invoke-static {p0}, Lcom/yuegchat/app/database/DatabaseHelper;->getInstance(Landroid/content/Context;)Lcom/yuegchat/app/database/DatabaseHelper;

    move-result-object v3

    .line 694
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 695
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0xa

    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v2}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v4, v5, v6, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 696
    invoke-virtual {v3, p1, p2}, Lcom/yuegchat/app/database/DatabaseHelper;->getComments(J)Landroid/database/Cursor;

    move-result-object v2

    .line 697
    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_0

    const-string v4, "username"

    .line 698
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "content"

    .line 699
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 700
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ": "

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v4, "#E6F7FA"

    .line 701
    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v4, 0x6

    invoke-direct {p0, v4}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v6, v5, v5, v5, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 702
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 704
    :cond_0
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 705
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const-string v4, "\u5199\u8bc4\u8bba..."

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const-string v4, "#868FB8"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setHintTextColor(I)V

    const/4 v4, -0x1

    .line 706
    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setTextColor(I)V

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 707
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v4, "\ud83d\udcac \u8bc4\u8bba"

    invoke-virtual {v1, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    new-instance v7, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda0;

    move-object v0, v7

    move-object v1, p0

    move-wide v4, p1

    invoke-direct/range {v0 .. v5}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda0;-><init>(Lcom/yuegchat/app/activities/HomeActivity;Landroid/widget/EditText;Lcom/yuegchat/app/database/DatabaseHelper;J)V

    const-string p1, "\u53d1\u9001"

    .line 708
    invoke-virtual {v6, p1, v7}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/4 p2, 0x0

    const-string v0, "\u5173\u95ed"

    .line 711
    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showCyberPopup(Landroid/view/View;)V
    .locals 3

    .line 282
    new-instance v0, Landroidx/appcompat/widget/PopupMenu;

    invoke-direct {v0, p0, p1}, Landroidx/appcompat/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 283
    invoke-virtual {v0}, Landroidx/appcompat/widget/PopupMenu;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object p1

    invoke-virtual {v0}, Landroidx/appcompat/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v1

    const/high16 v2, 0x7f0c0000

    invoke-virtual {p1, v2, v1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 284
    new-instance p1, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda14;

    invoke-direct {p1, p0}, Lcom/yuegchat/app/activities/HomeActivity$$ExternalSyntheticLambda14;-><init>(Lcom/yuegchat/app/activities/HomeActivity;)V

    invoke-virtual {v0, p1}, Landroidx/appcompat/widget/PopupMenu;->setOnMenuItemClickListener(Landroidx/appcompat/widget/PopupMenu$OnMenuItemClickListener;)V

    .line 301
    invoke-virtual {v0}, Landroidx/appcompat/widget/PopupMenu;->show()V

    return-void
.end method

.method private switchTab(I)V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 337
    :goto_0
    iget-object v2, p0, Lcom/yuegchat/app/activities/HomeActivity;->contentViews:[Landroid/widget/LinearLayout;

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 338
    aget-object v2, v2, v1

    if-ne v1, p1, :cond_0

    const/4 v3, 0x0

    goto :goto_1

    :cond_0
    const/16 v3, 0x8

    :goto_1
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 339
    :cond_1
    invoke-direct {p0, p1}, Lcom/yuegchat/app/activities/HomeActivity;->updateTabSelection(I)V

    if-nez p1, :cond_2

    .line 340
    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->refreshChatList()V

    :cond_2
    const/4 v0, 0x1

    if-ne p1, v0, :cond_3

    .line 341
    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->refreshFriendsList()V

    :cond_3
    const/4 v0, 0x2

    if-ne p1, v0, :cond_4

    .line 342
    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->refreshCommunity()V

    :cond_4
    const/4 v0, 0x3

    if-ne p1, v0, :cond_5

    .line 343
    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->refreshMoments()V

    :cond_5
    const/4 v0, 0x4

    if-ne p1, v0, :cond_6

    .line 344
    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->refreshTerminal()V

    :cond_6
    const/4 v0, 0x5

    if-ne p1, v0, :cond_7

    .line 345
    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->refreshProfile()V

    :cond_7
    return-void
.end method

.method private updateTabSelection(I)V
    .locals 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x6

    if-ge v1, v2, :cond_6

    .line 350
    iget-object v2, p0, Lcom/yuegchat/app/activities/HomeActivity;->tabViews:[Landroid/view/View;

    aget-object v2, v2, v1

    check-cast v2, Landroid/widget/LinearLayout;

    const-string v3, "icon"

    .line 351
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    const-string v4, "label"

    .line 352
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    if-nez v3, :cond_0

    .line 353
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    :cond_0
    const/4 v5, 0x1

    if-nez v4, :cond_1

    .line 354
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Landroid/widget/TextView;

    :cond_1
    if-ne v1, p1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v5, 0x0

    :goto_1
    const-string v2, "#00D8C6"

    const-string v6, "#868FB8"

    if-eqz v5, :cond_3

    move-object v7, v2

    goto :goto_2

    :cond_3
    move-object v7, v6

    .line 356
    :goto_2
    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz v5, :cond_4

    goto :goto_3

    :cond_4
    move-object v2, v6

    .line 357
    :goto_3
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v2, 0x0

    if-eqz v5, :cond_5

    const/high16 v4, 0x41400000    # 12.0f

    goto :goto_4

    :cond_5
    const/4 v4, 0x0

    :goto_4
    const-string v5, "#6600E5FF"

    .line 358
    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v3, v4, v2, v2, v5}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_6
    return-void
.end method


# virtual methods
.method public synthetic lambda$addDrawerItem$10$com-yuegchat-app-activities-HomeActivity(Ljava/lang/String;Landroid/view/View;)V
    .locals 2

    .line 251
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "[\\u2600-\\u27BF]|[\\uD83C-\\uDBFF\\uDC00-\\uDFFF]"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u5f00\u53d1\u4e2d"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public synthetic lambda$addTerminalCard$16$com-yuegchat-app-activities-HomeActivity(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 403
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u5f00\u53d1\u4e2d"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public synthetic lambda$buildCyberTopBar$0$com-yuegchat-app-activities-HomeActivity(Landroid/view/View;)V
    .locals 1

    .line 114
    iget-object p1, p0, Lcom/yuegchat/app/activities/HomeActivity;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    const v0, 0x800003

    invoke-virtual {p1, v0}, Landroidx/drawerlayout/widget/DrawerLayout;->openDrawer(I)V

    return-void
.end method

.method public synthetic lambda$buildCyberTopBar$1$com-yuegchat-app-activities-HomeActivity(Landroid/view/View;)V
    .locals 1

    const-string p1, "\u641c\u7d22\u5f00\u53d1\u4e2d"

    const/4 v0, 0x0

    .line 124
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public synthetic lambda$buildCyberTopBar$2$com-yuegchat-app-activities-HomeActivity(Landroid/widget/TextView;Landroid/view/View;)V
    .locals 0

    .line 130
    invoke-direct {p0, p1}, Lcom/yuegchat/app/activities/HomeActivity;->showCyberPopup(Landroid/view/View;)V

    return-void
.end method

.method public synthetic lambda$buildDrawer$3$com-yuegchat-app-activities-HomeActivity(Landroid/view/View;)V
    .locals 1

    .line 164
    iget-object p1, p0, Lcom/yuegchat/app/activities/HomeActivity;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    const v0, 0x800003

    invoke-virtual {p1, v0}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawer(I)V

    return-void
.end method

.method public synthetic lambda$buildDrawer$4$com-yuegchat-app-activities-HomeActivity(Landroid/view/View;)V
    .locals 1

    .line 171
    iget-object p1, p0, Lcom/yuegchat/app/activities/HomeActivity;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    const v0, 0x800003

    invoke-virtual {p1, v0}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawer(I)V

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yuegchat/app/activities/UserProfileActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/yuegchat/app/activities/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$buildDrawer$5$com-yuegchat-app-activities-HomeActivity(Landroid/view/View;)V
    .locals 1

    .line 200
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yuegchat/app/activities/EditProfileActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/yuegchat/app/activities/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$buildDrawer$6$com-yuegchat-app-activities-HomeActivity(Landroid/view/View;)V
    .locals 1

    .line 223
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yuegchat/app/plugins/PluginDevGuideActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/yuegchat/app/activities/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$buildDrawer$7$com-yuegchat-app-activities-HomeActivity(Landroid/view/View;)V
    .locals 1

    .line 224
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yuegchat/app/activities/ShizukuTerminalActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/yuegchat/app/activities/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$buildDrawer$8$com-yuegchat-app-activities-HomeActivity(Landroid/view/View;)V
    .locals 1

    .line 225
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yuegchat/app/activities/AccountSettingsActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/yuegchat/app/activities/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$buildDrawer$9$com-yuegchat-app-activities-HomeActivity(Landroid/view/View;)V
    .locals 1

    .line 234
    invoke-static {p0}, Lcom/yuegchat/app/utils/SessionManager;->getInstance(Landroid/content/Context;)Lcom/yuegchat/app/utils/SessionManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yuegchat/app/utils/SessionManager;->logout()V

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yuegchat/app/activities/LoginActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v0, 0x10008000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, p1}, Lcom/yuegchat/app/activities/HomeActivity;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/yuegchat/app/activities/HomeActivity;->finish()V

    return-void
.end method

.method public synthetic lambda$makeContactItem$26$com-yuegchat-app-activities-HomeActivity(Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .locals 1

    .line 655
    new-instance p3, Landroid/content/Intent;

    const-class v0, Lcom/yuegchat/app/activities/ChatActivity;

    invoke-direct {p3, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "friend_id"

    .line 656
    invoke-virtual {p3, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "friend_name"

    .line 657
    invoke-virtual {p3, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 658
    invoke-virtual {p0, p3}, Lcom/yuegchat/app/activities/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$makeCyberTab$12$com-yuegchat-app-activities-HomeActivity(ILandroid/view/View;)V
    .locals 0

    .line 326
    invoke-direct {p0, p1}, Lcom/yuegchat/app/activities/HomeActivity;->switchTab(I)V

    return-void
.end method

.method public synthetic lambda$refreshCommunity$21$com-yuegchat-app-activities-HomeActivity(Landroid/view/View;)V
    .locals 1

    .line 487
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yuegchat/app/activities/PostMomentActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/yuegchat/app/activities/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$refreshCommunity$22$com-yuegchat-app-activities-HomeActivity(Lcom/yuegchat/app/database/DatabaseHelper;JLandroid/view/View;)V
    .locals 0

    .line 527
    iget-object p4, p0, Lcom/yuegchat/app/activities/HomeActivity;->currentAccount:Ljava/lang/String;

    invoke-virtual {p1, p2, p3, p4}, Lcom/yuegchat/app/database/DatabaseHelper;->toggleLike(JLjava/lang/String;)Z

    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->refreshCommunity()V

    return-void
.end method

.method public synthetic lambda$refreshCommunity$23$com-yuegchat-app-activities-HomeActivity(JLandroid/view/View;)V
    .locals 0

    .line 531
    invoke-direct {p0, p1, p2}, Lcom/yuegchat/app/activities/HomeActivity;->showCommentDialog(J)V

    return-void
.end method

.method public synthetic lambda$refreshCommunity$24$com-yuegchat-app-activities-HomeActivity(Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .locals 1

    .line 536
    new-instance p3, Landroid/content/Intent;

    const-string v0, "android.intent.action.SEND"

    invoke-direct {p3, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "text/plain"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 537
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n\u2014\u6765\u81ea YUegChat"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "android.intent.extra.TEXT"

    invoke-virtual {p3, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "\u5206\u4eab\u52a8\u6001"

    .line 538
    invoke-static {p3, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yuegchat/app/activities/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$refreshFriendsList$25$com-yuegchat-app-activities-HomeActivity(Landroid/view/View;)V
    .locals 1

    .line 631
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yuegchat/app/activities/AddFriendActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/yuegchat/app/activities/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$refreshProfile$19$com-yuegchat-app-activities-HomeActivity(Landroid/view/View;)V
    .locals 1

    .line 440
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yuegchat/app/activities/BackupRestoreActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/yuegchat/app/activities/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$refreshTerminal$15$com-yuegchat-app-activities-HomeActivity(Landroid/view/View;)V
    .locals 1

    .line 398
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yuegchat/app/plugins/PluginActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/yuegchat/app/activities/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$showCommentDialog$27$com-yuegchat-app-activities-HomeActivity(Landroid/widget/EditText;Lcom/yuegchat/app/database/DatabaseHelper;JLandroid/content/DialogInterface;I)V
    .locals 0

    .line 709
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 710
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p5

    if-nez p5, :cond_0

    iget-object p5, p0, Lcom/yuegchat/app/activities/HomeActivity;->currentAccount:Ljava/lang/String;

    invoke-virtual {p2, p3, p4, p5, p1}, Lcom/yuegchat/app/database/DatabaseHelper;->addComment(JLjava/lang/String;Ljava/lang/String;)J

    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->refreshCommunity()V

    :cond_0
    return-void
.end method

.method public synthetic lambda$showCyberPopup$11$com-yuegchat-app-activities-HomeActivity(Landroid/view/MenuItem;)Z
    .locals 2

    .line 285
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const/4 v0, 0x0

    const v1, 0x7f08008b

    if-ne p1, v1, :cond_0

    const-string p1, "\u521b\u5efa\u7fa4\u804a\u5f00\u53d1\u4e2d"

    .line 286
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto/16 :goto_0

    :cond_0
    const v1, 0x7f08008a

    if-ne p1, v1, :cond_1

    .line 287
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yuegchat/app/activities/PostMomentActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/yuegchat/app/activities/HomeActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_0

    :cond_1
    const v1, 0x7f080047

    if-ne p1, v1, :cond_2

    .line 288
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yuegchat/app/activities/AddFriendActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/yuegchat/app/activities/HomeActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_0

    :cond_2
    const v1, 0x7f08015c

    if-ne p1, v1, :cond_3

    .line 289
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yuegchat/app/activities/ScanQRActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/yuegchat/app/activities/HomeActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_0

    :cond_3
    const v1, 0x7f080170

    if-ne p1, v1, :cond_4

    const-string p1, "\u4f20\u6587\u4ef6\u5f00\u53d1\u4e2d"

    .line 290
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_4
    const v1, 0x7f080146

    if-ne p1, v1, :cond_5

    const-string p1, "\u6536\u4ed8\u6b3e\u5f00\u53d1\u4e2d"

    .line 291
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_5
    const v1, 0x7f0800b3

    if-ne p1, v1, :cond_6

    const-string p1, "\ud83d\udd12\u52a0\u5bc6\u901a\u8bdd\u5f00\u53d1\u4e2d"

    .line 292
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_6
    const v0, 0x7f0801a6

    if-ne p1, v0, :cond_7

    .line 293
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yuegchat/app/activities/ShizukuTerminalActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/yuegchat/app/activities/HomeActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    :cond_7
    const v0, 0x7f080171

    if-ne p1, v0, :cond_8

    .line 295
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.SEND"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "text/plain"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 296
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u52a0\u5165YUegChat\uff01\u6211\u7684\u8d26\u53f7\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/yuegchat/app/activities/HomeActivity;->currentAccount:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\u4e0b\u8f7d\uff1ahttps://yuegchat.huanyu1823.asia"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.extra.TEXT"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "\u5206\u4eab\u9080\u8bf7"

    .line 297
    invoke-static {p1, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yuegchat/app/activities/HomeActivity;->startActivity(Landroid/content/Intent;)V

    :cond_8
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public onBackPressed()V
    .locals 2

    .line 88
    iget-object v0, p0, Lcom/yuegchat/app/activities/HomeActivity;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    const v1, 0x800003

    invoke-virtual {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->isDrawerOpen(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yuegchat/app/activities/HomeActivity;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    invoke-virtual {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawer(I)V

    goto :goto_0

    .line 89
    :cond_0
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7

    const-string v0, "#080A14"

    .line 35
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    .line 37
    :try_start_0
    invoke-static {p0}, Lcom/yuegchat/app/utils/SessionManager;->getInstance(Landroid/content/Context;)Lcom/yuegchat/app/utils/SessionManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yuegchat/app/utils/SessionManager;->getAccountId()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/yuegchat/app/activities/HomeActivity;->currentAccount:Ljava/lang/String;

    if-eqz v1, :cond_3

    .line 38
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    .line 45
    :cond_0
    new-instance v1, Landroidx/drawerlayout/widget/DrawerLayout;

    invoke-direct {v1, p0}, Landroidx/drawerlayout/widget/DrawerLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/yuegchat/app/activities/HomeActivity;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 46
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroidx/drawerlayout/widget/DrawerLayout;->setBackgroundColor(I)V

    .line 47
    iget-object v1, p0, Lcom/yuegchat/app/activities/HomeActivity;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    invoke-virtual {p0, v1}, Lcom/yuegchat/app/activities/HomeActivity;->setContentView(Landroid/view/View;)V

    .line 50
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 51
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 52
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 54
    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->buildCyberTopBar()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 55
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 56
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x1

    invoke-direct {v3, v5, p1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 58
    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->buildChatsPage()Landroid/widget/LinearLayout;

    move-result-object v3

    iput-object v3, p0, Lcom/yuegchat/app/activities/HomeActivity;->chatListLayout:Landroid/widget/LinearLayout;

    .line 59
    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->buildCommunityPage()Landroid/widget/LinearLayout;

    move-result-object v3

    iput-object v3, p0, Lcom/yuegchat/app/activities/HomeActivity;->communityLayout:Landroid/widget/LinearLayout;

    .line 60
    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->buildTerminalPage()Landroid/widget/LinearLayout;

    move-result-object v3

    iput-object v3, p0, Lcom/yuegchat/app/activities/HomeActivity;->terminalLayout:Landroid/widget/LinearLayout;

    .line 61
    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->buildContactsPage()Landroid/widget/LinearLayout;

    move-result-object v3

    iput-object v3, p0, Lcom/yuegchat/app/activities/HomeActivity;->contactLayout:Landroid/widget/LinearLayout;

    .line 62
    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->buildMomentPage()Landroid/widget/LinearLayout;

    move-result-object v3

    iput-object v3, p0, Lcom/yuegchat/app/activities/HomeActivity;->momentLayout:Landroid/widget/LinearLayout;

    .line 63
    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->buildProfilePage()Landroid/widget/LinearLayout;

    move-result-object v3

    iput-object v3, p0, Lcom/yuegchat/app/activities/HomeActivity;->profileLayout:Landroid/widget/LinearLayout;

    const/4 v4, 0x6

    new-array v4, v4, [Landroid/widget/LinearLayout;

    .line 64
    iget-object v6, p0, Lcom/yuegchat/app/activities/HomeActivity;->chatListLayout:Landroid/widget/LinearLayout;

    aput-object v6, v4, p1

    iget-object v6, p0, Lcom/yuegchat/app/activities/HomeActivity;->contactLayout:Landroid/widget/LinearLayout;

    aput-object v6, v4, v2

    const/4 v2, 0x2

    iget-object v6, p0, Lcom/yuegchat/app/activities/HomeActivity;->communityLayout:Landroid/widget/LinearLayout;

    aput-object v6, v4, v2

    const/4 v2, 0x3

    iget-object v6, p0, Lcom/yuegchat/app/activities/HomeActivity;->momentLayout:Landroid/widget/LinearLayout;

    aput-object v6, v4, v2

    const/4 v2, 0x4

    iget-object v6, p0, Lcom/yuegchat/app/activities/HomeActivity;->terminalLayout:Landroid/widget/LinearLayout;

    aput-object v6, v4, v2

    const/4 v2, 0x5

    aput-object v3, v4, v2

    iput-object v4, p0, Lcom/yuegchat/app/activities/HomeActivity;->contentViews:[Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    .line 65
    :goto_0
    iget-object v3, p0, Lcom/yuegchat/app/activities/HomeActivity;->contentViews:[Landroid/widget/LinearLayout;

    array-length v4, v3

    if-ge v2, v4, :cond_2

    .line 66
    aget-object v3, v3, v2

    if-nez v2, :cond_1

    const/4 v4, 0x0

    goto :goto_1

    :cond_1
    const/16 v4, 0x8

    :goto_1
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 67
    iget-object v3, p0, Lcom/yuegchat/app/activities/HomeActivity;->contentViews:[Landroid/widget/LinearLayout;

    aget-object v3, v3, v2

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 69
    :cond_2
    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->buildCyberBottomNav()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 71
    iget-object v0, p0, Lcom/yuegchat/app/activities/HomeActivity;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    invoke-virtual {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->addView(Landroid/view/View;)V

    .line 74
    new-instance v0, Landroidx/drawerlayout/widget/DrawerLayout$LayoutParams;

    const/16 v1, 0x118

    invoke-direct {p0, v1}, Lcom/yuegchat/app/activities/HomeActivity;->dp(I)I

    move-result v1

    invoke-direct {v0, v1, v5}, Landroidx/drawerlayout/widget/DrawerLayout$LayoutParams;-><init>(II)V

    const v1, 0x800003

    .line 75
    iput v1, v0, Landroidx/drawerlayout/widget/DrawerLayout$LayoutParams;->gravity:I

    .line 76
    iget-object v1, p0, Lcom/yuegchat/app/activities/HomeActivity;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->buildDrawer()Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroidx/drawerlayout/widget/DrawerLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 79
    iget-object v0, p0, Lcom/yuegchat/app/activities/HomeActivity;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    invoke-virtual {v0, p1}, Landroidx/drawerlayout/widget/DrawerLayout;->setDrawerLockMode(I)V

    .line 80
    invoke-direct {p0, p1}, Lcom/yuegchat/app/activities/HomeActivity;->updateTabSelection(I)V

    goto :goto_3

    .line 40
    :cond_3
    :goto_2
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/yuegchat/app/activities/LoginActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/yuegchat/app/activities/HomeActivity;->startActivity(Landroid/content/Intent;)V

    .line 41
    invoke-virtual {p0}, Lcom/yuegchat/app/activities/HomeActivity;->finish()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const-string v0, "\u52a0\u8f7d\u5931\u8d25\uff0c\u8bf7\u91cd\u8bd5"

    .line 82
    invoke-static {p0, v0, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 83
    invoke-virtual {p0}, Lcom/yuegchat/app/activities/HomeActivity;->finish()V

    :goto_3
    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 93
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 95
    :try_start_0
    invoke-static {p0}, Lcom/yuegchat/app/utils/SessionManager;->getInstance(Landroid/content/Context;)Lcom/yuegchat/app/utils/SessionManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yuegchat/app/utils/SessionManager;->getAccountId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yuegchat/app/activities/HomeActivity;->currentAccount:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 96
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 97
    :cond_0
    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->loadUserInfo()V

    .line 98
    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->refreshChatList()V

    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->refreshFriendsList()V

    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->refreshCommunity()V

    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->refreshMoments()V

    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->refreshTerminal()V

    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->refreshProfile()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    nop

    :catch_0
    :cond_1
    :goto_0
    return-void
.end method
