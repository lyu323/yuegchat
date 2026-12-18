.class public Lcom/yuegchat/app/App;
.super Landroid/app/Application;
.source "App.java"


# static fields
.field public static final CHANNEL_ID:Ljava/lang/String; = "yuegchat_messages"

.field public static final CHANNEL_NAME:Ljava/lang/String; = "\u6d88\u606f\u901a\u77e5"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method

.method private createNotificationChannel()V
    .locals 4

    .line 19
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 20
    new-instance v0, Landroid/app/NotificationChannel;

    const/4 v1, 0x4

    const-string v2, "yuegchat_messages"

    const-string v3, "\u6d88\u606f\u901a\u77e5"

    invoke-direct {v0, v2, v3, v1}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const-string v1, "YUegChat \u6d88\u606f\u901a\u77e5"

    .line 25
    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 26
    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    .line 27
    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 29
    const-class v1, Landroid/app/NotificationManager;

    invoke-virtual {p0, v1}, Lcom/yuegchat/app/App;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    if-eqz v1, :cond_0

    .line 31
    invoke-virtual {v1, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 0

    .line 14
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 15
    invoke-direct {p0}, Lcom/yuegchat/app/App;->createNotificationChannel()V

    return-void
.end method
