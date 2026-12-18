.class public Lcom/yuegchat/app/utils/SessionManager;
.super Ljava/lang/Object;
.source "SessionManager.java"


# static fields
.field private static final KEY_ACCOUNT_ID:Ljava/lang/String; = "account_id"

.field private static final KEY_EMAIL:Ljava/lang/String; = "email"

.field private static final KEY_IS_LOGGED_IN:Ljava/lang/String; = "is_logged_in"

.field private static final KEY_LAST_ACCOUNT_ID:Ljava/lang/String; = "last_account_id"

.field private static final KEY_PASSWORD_HASH:Ljava/lang/String; = "password_hash"

.field private static final KEY_USERNAME:Ljava/lang/String; = "username"

.field private static final PREF_NAME:Ljava/lang/String; = "yuegchat_session"

.field private static instance:Lcom/yuegchat/app/utils/SessionManager;


# instance fields
.field private editor:Landroid/content/SharedPreferences$Editor;

.field private prefs:Landroid/content/SharedPreferences;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "yuegchat_session"

    const/4 v1, 0x0

    .line 21
    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/yuegchat/app/utils/SessionManager;->prefs:Landroid/content/SharedPreferences;

    .line 22
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iput-object p1, p0, Lcom/yuegchat/app/utils/SessionManager;->editor:Landroid/content/SharedPreferences$Editor;

    return-void
.end method

.method public static declared-synchronized getInstance(Landroid/content/Context;)Lcom/yuegchat/app/utils/SessionManager;
    .locals 2

    const-class v0, Lcom/yuegchat/app/utils/SessionManager;

    monitor-enter v0

    .line 26
    :try_start_0
    sget-object v1, Lcom/yuegchat/app/utils/SessionManager;->instance:Lcom/yuegchat/app/utils/SessionManager;

    if-nez v1, :cond_0

    .line 27
    new-instance v1, Lcom/yuegchat/app/utils/SessionManager;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/yuegchat/app/utils/SessionManager;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/yuegchat/app/utils/SessionManager;->instance:Lcom/yuegchat/app/utils/SessionManager;

    .line 29
    :cond_0
    sget-object p0, Lcom/yuegchat/app/utils/SessionManager;->instance:Lcom/yuegchat/app/utils/SessionManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method


# virtual methods
.method public createLoginSession(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 33
    iget-object v0, p0, Lcom/yuegchat/app/utils/SessionManager;->editor:Landroid/content/SharedPreferences$Editor;

    const-string v1, "is_logged_in"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 34
    iget-object v0, p0, Lcom/yuegchat/app/utils/SessionManager;->editor:Landroid/content/SharedPreferences$Editor;

    const-string v1, "account_id"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 35
    iget-object v0, p0, Lcom/yuegchat/app/utils/SessionManager;->editor:Landroid/content/SharedPreferences$Editor;

    const-string v1, "email"

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 36
    iget-object p2, p0, Lcom/yuegchat/app/utils/SessionManager;->editor:Landroid/content/SharedPreferences$Editor;

    const-string v0, "username"

    invoke-interface {p2, v0, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 37
    iget-object p2, p0, Lcom/yuegchat/app/utils/SessionManager;->editor:Landroid/content/SharedPreferences$Editor;

    const-string p3, "password_hash"

    invoke-interface {p2, p3, p4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 38
    iget-object p2, p0, Lcom/yuegchat/app/utils/SessionManager;->editor:Landroid/content/SharedPreferences$Editor;

    const-string p3, "last_account_id"

    invoke-interface {p2, p3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 39
    iget-object p1, p0, Lcom/yuegchat/app/utils/SessionManager;->editor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public getAccountId()Ljava/lang/String;
    .locals 3

    .line 54
    iget-object v0, p0, Lcom/yuegchat/app/utils/SessionManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "account_id"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getEmail()Ljava/lang/String;
    .locals 3

    .line 58
    iget-object v0, p0, Lcom/yuegchat/app/utils/SessionManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "email"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getLastAccountId()Ljava/lang/String;
    .locals 3

    .line 70
    iget-object v0, p0, Lcom/yuegchat/app/utils/SessionManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "last_account_id"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPasswordHash()Ljava/lang/String;
    .locals 3

    .line 66
    iget-object v0, p0, Lcom/yuegchat/app/utils/SessionManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "password_hash"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getUsername()Ljava/lang/String;
    .locals 3

    .line 62
    iget-object v0, p0, Lcom/yuegchat/app/utils/SessionManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "username"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isLoggedIn()Z
    .locals 3

    .line 50
    iget-object v0, p0, Lcom/yuegchat/app/utils/SessionManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "is_logged_in"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public logout()V
    .locals 3

    .line 43
    invoke-virtual {p0}, Lcom/yuegchat/app/utils/SessionManager;->getAccountId()Ljava/lang/String;

    move-result-object v0

    .line 44
    iget-object v1, p0, Lcom/yuegchat/app/utils/SessionManager;->editor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 45
    iget-object v1, p0, Lcom/yuegchat/app/utils/SessionManager;->editor:Landroid/content/SharedPreferences$Editor;

    const-string v2, "last_account_id"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 46
    iget-object v0, p0, Lcom/yuegchat/app/utils/SessionManager;->editor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public updateEmail(Ljava/lang/String;)V
    .locals 2

    .line 84
    iget-object v0, p0, Lcom/yuegchat/app/utils/SessionManager;->editor:Landroid/content/SharedPreferences$Editor;

    const-string v1, "email"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 85
    iget-object p1, p0, Lcom/yuegchat/app/utils/SessionManager;->editor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public updatePasswordHash(Ljava/lang/String;)V
    .locals 2

    .line 79
    iget-object v0, p0, Lcom/yuegchat/app/utils/SessionManager;->editor:Landroid/content/SharedPreferences$Editor;

    const-string v1, "password_hash"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 80
    iget-object p1, p0, Lcom/yuegchat/app/utils/SessionManager;->editor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public updateUsername(Ljava/lang/String;)V
    .locals 2

    .line 74
    iget-object v0, p0, Lcom/yuegchat/app/utils/SessionManager;->editor:Landroid/content/SharedPreferences$Editor;

    const-string v1, "username"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 75
    iget-object p1, p0, Lcom/yuegchat/app/utils/SessionManager;->editor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
