.class Lcom/ali/telescope/internal/plugins/h/b$1;
.super Ljava/lang/Object;
.source "StartPrefPlugin.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ali/telescope/internal/plugins/h/b;->onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ali/telescope/internal/plugins/h/b;


# direct methods
.method constructor <init>(Lcom/ali/telescope/internal/plugins/h/b;)V
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/h/b$1;->a:Lcom/ali/telescope/internal/plugins/h/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 8

    .line 121
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 123
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/h/b$1;->a:Lcom/ali/telescope/internal/plugins/h/b;

    invoke-static {p2}, Lcom/ali/telescope/internal/plugins/h/b;->a(Lcom/ali/telescope/internal/plugins/h/b;)S

    move-result p2

    if-nez p2, :cond_0

    .line 124
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/h/b$1;->a:Lcom/ali/telescope/internal/plugins/h/b;

    invoke-static {p2, v0, v1}, Lcom/ali/telescope/internal/plugins/h/b;->a(Lcom/ali/telescope/internal/plugins/h/b;J)J

    .line 126
    :cond_0
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/h/b$1;->a:Lcom/ali/telescope/internal/plugins/h/b;

    invoke-static {p2}, Lcom/ali/telescope/internal/plugins/h/b;->a(Lcom/ali/telescope/internal/plugins/h/b;)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    const/4 p2, 0x1

    cmp-long v6, v2, v4

    if-ltz v6, :cond_1

    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/h/b$1;->a:Lcom/ali/telescope/internal/plugins/h/b;

    invoke-static {v2}, Lcom/ali/telescope/internal/plugins/h/b;->a(Lcom/ali/telescope/internal/plugins/h/b;)S

    move-result v2

    if-nez v2, :cond_5

    .line 128
    :cond_1
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/h/b$1;->a:Lcom/ali/telescope/internal/plugins/h/b;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/ali/telescope/internal/plugins/h/b;->a(Lcom/ali/telescope/internal/plugins/h/b;Z)Z

    .line 130
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/h/b$1;->a:Lcom/ali/telescope/internal/plugins/h/b;

    invoke-static {v2}, Lcom/ali/telescope/internal/plugins/h/b;->a(Lcom/ali/telescope/internal/plugins/h/b;)Lcom/ali/telescope/internal/plugins/h/a;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 131
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/h/b$1;->a:Lcom/ali/telescope/internal/plugins/h/b;

    invoke-static {v2}, Lcom/ali/telescope/internal/plugins/h/b;->a(Lcom/ali/telescope/internal/plugins/h/b;)Lcom/ali/telescope/internal/plugins/h/a;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ali/telescope/internal/plugins/h/a;->t()V

    .line 132
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/h/b$1;->a:Lcom/ali/telescope/internal/plugins/h/b;

    const/4 v6, 0x0

    invoke-static {v2, v6}, Lcom/ali/telescope/internal/plugins/h/b;->a(Lcom/ali/telescope/internal/plugins/h/b;Lcom/ali/telescope/internal/plugins/h/a;)Lcom/ali/telescope/internal/plugins/h/a;

    .line 135
    :cond_2
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/h/b$1;->a:Lcom/ali/telescope/internal/plugins/h/b;

    invoke-static {v2}, Lcom/ali/telescope/internal/plugins/h/b;->a(Lcom/ali/telescope/internal/plugins/h/b;)J

    move-result-wide v6

    cmp-long v2, v6, v4

    if-lez v2, :cond_3

    .line 136
    sput-boolean v3, Lcom/ali/telescope/internal/plugins/h/b;->G:Z

    .line 139
    :cond_3
    sget-boolean v2, Lcom/ali/telescope/internal/plugins/h/b;->G:Z

    if-nez v2, :cond_4

    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/h/b$1;->a:Lcom/ali/telescope/internal/plugins/h/b;

    invoke-static {v2}, Lcom/ali/telescope/internal/plugins/h/b;->b(Lcom/ali/telescope/internal/plugins/h/b;)J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3e8

    cmp-long v6, v2, v4

    if-gtz v6, :cond_4

    .line 140
    sput-boolean p2, Lcom/ali/telescope/internal/plugins/h/b;->G:Z

    .line 142
    :cond_4
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/h/b$1;->a:Lcom/ali/telescope/internal/plugins/h/b;

    invoke-static {v2, v0, v1}, Lcom/ali/telescope/internal/plugins/h/b;->b(Lcom/ali/telescope/internal/plugins/h/b;J)J

    .line 145
    :cond_5
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/h/b$1;->a:Lcom/ali/telescope/internal/plugins/h/b;

    invoke-static {v0, p1}, Lcom/ali/telescope/internal/plugins/h/b;->a(Lcom/ali/telescope/internal/plugins/h/b;Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 146
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/h/b$1;->a:Lcom/ali/telescope/internal/plugins/h/b;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/h/b;->b(Lcom/ali/telescope/internal/plugins/h/b;)S

    .line 147
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/h/b$1;->a:Lcom/ali/telescope/internal/plugins/h/b;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/h/b;->a(Lcom/ali/telescope/internal/plugins/h/b;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/h/b$1;->a:Lcom/ali/telescope/internal/plugins/h/b;

    invoke-static {v1}, Lcom/ali/telescope/internal/plugins/h/b;->a(Lcom/ali/telescope/internal/plugins/h/b;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, p2

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 148
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/h/b$1;->a:Lcom/ali/telescope/internal/plugins/h/b;

    invoke-static {p1}, Lcom/ali/telescope/internal/plugins/h/b;->a(Lcom/ali/telescope/internal/plugins/h/b;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 149
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/h/b$1;->a:Lcom/ali/telescope/internal/plugins/h/b;

    invoke-static {p1, p2}, Lcom/ali/telescope/internal/plugins/h/b;->b(Lcom/ali/telescope/internal/plugins/h/b;Z)Z

    .line 150
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/h/b$1;->a:Lcom/ali/telescope/internal/plugins/h/b;

    invoke-static {p1}, Lcom/ali/telescope/internal/plugins/h/b;->a(Lcom/ali/telescope/internal/plugins/h/b;)V

    :cond_6
    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 0

    .line 158
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/h/b$1;->a:Lcom/ali/telescope/internal/plugins/h/b;

    invoke-static {p1}, Lcom/ali/telescope/internal/plugins/h/b;->c(Lcom/ali/telescope/internal/plugins/h/b;)S

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 1

    .line 173
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/h/b$1;->a:Lcom/ali/telescope/internal/plugins/h/b;

    invoke-static {p1}, Lcom/ali/telescope/internal/plugins/h/b;->d(Lcom/ali/telescope/internal/plugins/h/b;)S

    .line 174
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/h/b$1;->a:Lcom/ali/telescope/internal/plugins/h/b;

    invoke-static {p1}, Lcom/ali/telescope/internal/plugins/h/b;->a(Lcom/ali/telescope/internal/plugins/h/b;)S

    move-result p1

    if-gez p1, :cond_0

    .line 175
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/h/b$1;->a:Lcom/ali/telescope/internal/plugins/h/b;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/ali/telescope/internal/plugins/h/b;->a(Lcom/ali/telescope/internal/plugins/h/b;S)S

    .line 178
    :cond_0
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/h/b$1;->a:Lcom/ali/telescope/internal/plugins/h/b;

    invoke-static {p1}, Lcom/ali/telescope/internal/plugins/h/b;->b(Lcom/ali/telescope/internal/plugins/h/b;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 179
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/h/b$1;->a:Lcom/ali/telescope/internal/plugins/h/b;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/ali/telescope/internal/plugins/h/b;->a(Lcom/ali/telescope/internal/plugins/h/b;Z)Z

    :cond_1
    return-void
.end method
