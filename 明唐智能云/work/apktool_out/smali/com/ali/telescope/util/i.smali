.class public Lcom/ali/telescope/util/i;
.super Ljava/lang/Object;
.source "TMSharePreferenceUtil.java"


# static fields
.field private static c:Landroid/content/SharedPreferences;


# direct methods
.method public static a(Landroid/content/Context;Ljava/lang/String;J)J
    .locals 0

    .line 15
    invoke-static {p0}, Lcom/ali/telescope/util/i;->init(Landroid/content/Context;)V

    .line 16
    sget-object p0, Lcom/ali/telescope/util/i;->c:Landroid/content/SharedPreferences;

    invoke-interface {p0, p1, p2, p3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p0

    return-wide p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;J)V
    .locals 0

    .line 20
    invoke-static {p0}, Lcom/ali/telescope/util/i;->init(Landroid/content/Context;)V

    .line 21
    sget-object p0, Lcom/ali/telescope/util/i;->c:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static init(Landroid/content/Context;)V
    .locals 2

    .line 25
    sget-object v0, Lcom/ali/telescope/util/i;->c:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    const-string v1, "telescope_info"

    .line 26
    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    sput-object p0, Lcom/ali/telescope/util/i;->c:Landroid/content/SharedPreferences;

    :cond_0
    return-void
.end method
