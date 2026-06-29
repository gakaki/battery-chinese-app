.class public Lcom/ali/telescope/internal/plugins/a/a/a;
.super Landroid/content/ContextWrapper;
.source "ContextImplProxy.java"


# instance fields
.field private final a:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Landroid/content/ContextWrapper;-><init>(Landroid/content/Context;)V

    .line 26
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/a/a/a;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getBaseContext()Landroid/content/Context;
    .locals 2

    .line 61
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/a/a/a;->a:Landroid/content/Context;

    instance-of v1, v0, Landroid/content/ContextWrapper;

    if-eqz v1, :cond_0

    .line 62
    check-cast v0, Landroid/content/ContextWrapper;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    return-object v0

    .line 64
    :cond_0
    invoke-super {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method public getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    .locals 8

    .line 31
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 32
    invoke-super {p0, p1, p2}, Landroid/content/ContextWrapper;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 33
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    const-wide/16 v0, 0x1f4

    cmp-long p2, v2, v0

    if-lez p2, :cond_0

    const/4 p2, 0x0

    :try_start_0
    const-string v0, "android.app.SharedPreferencesImpl"

    .line 39
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "mFile"

    .line 40
    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    .line 41
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 42
    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object p2, v0

    goto :goto_0

    :catch_0
    nop

    :goto_0
    if-eqz p2, :cond_0

    .line 47
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 48
    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v4

    .line 49
    new-instance p2, Lcom/ali/telescope/internal/plugins/mainthreadblock/a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const-string v1, ""

    invoke-direct {p2, v6, v7, v0, v1}, Lcom/ali/telescope/internal/plugins/mainthreadblock/a;-><init>(JLjava/lang/String;Ljava/lang/String;)V

    .line 50
    new-instance v0, Ljava/lang/Throwable;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "SP cost too much timecost:"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " file size:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Lcom/ali/telescope/internal/plugins/mainthreadblock/a;->a(Ljava/lang/Throwable;)V

    .line 51
    invoke-static {}, Lcom/ali/telescope/internal/c/b;->a()Lcom/ali/telescope/base/plugin/ITelescopeContext;

    move-result-object v0

    invoke-interface {v0}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->getBeanReport()Lcom/ali/telescope/base/report/IBeanReport;

    move-result-object v0

    invoke-interface {v0, p2}, Lcom/ali/telescope/base/report/IBeanReport;->send(Lcom/ali/telescope/base/report/IReportBean;)V

    .line 56
    :cond_0
    new-instance p2, Lcom/ali/telescope/internal/plugins/a/a/d;

    invoke-direct {p2, p1}, Lcom/ali/telescope/internal/plugins/a/a/d;-><init>(Landroid/content/SharedPreferences;)V

    return-object p2
.end method
