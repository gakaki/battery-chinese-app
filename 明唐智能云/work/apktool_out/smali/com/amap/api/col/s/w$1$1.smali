.class final Lcom/amap/api/col/s/w$1$1;
.super Ljava/lang/Object;
.source "ManifestConfig.java"

# interfaces
.implements Lcom/amap/api/col/s/bx$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/s/w$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/s/w$1;


# direct methods
.method constructor <init>(Lcom/amap/api/col/s/w$1;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lcom/amap/api/col/s/w$1$1;->a:Lcom/amap/api/col/s/w$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/amap/api/col/s/bx$b;)V
    .locals 6

    .line 129
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    const/4 v1, 0x3

    if-eqz p1, :cond_0

    .line 131
    :try_start_0
    iget-object v2, p1, Lcom/amap/api/col/s/bx$b;->g:Lcom/amap/api/col/s/bx$b$a;

    if-eqz v2, :cond_0

    .line 132
    new-instance v2, Lcom/amap/api/col/s/x;

    iget-object v3, p1, Lcom/amap/api/col/s/bx$b;->g:Lcom/amap/api/col/s/bx$b$a;

    iget-boolean v3, v3, Lcom/amap/api/col/s/bx$b$a;->b:Z

    iget-object v4, p1, Lcom/amap/api/col/s/bx$b;->g:Lcom/amap/api/col/s/bx$b$a;

    iget-boolean v4, v4, Lcom/amap/api/col/s/bx$b$a;->a:Z

    invoke-direct {v2, v3, v4}, Lcom/amap/api/col/s/x;-><init>(ZZ)V

    iput-object v2, v0, Landroid/os/Message;->obj:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    :goto_0
    const-string v2, "amap_search"

    if-eqz p1, :cond_1

    .line 136
    :try_start_1
    iget-object v3, p1, Lcom/amap/api/col/s/bx$b;->f:Lorg/json/JSONObject;

    if-eqz v3, :cond_1

    .line 137
    iget-object v3, p1, Lcom/amap/api/col/s/bx$b;->f:Lorg/json/JSONObject;

    const-string v4, "184"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 139
    invoke-static {v3}, Lcom/amap/api/col/s/w;->a(Lorg/json/JSONObject;)V

    .line 140
    invoke-static {}, Lcom/amap/api/col/s/w;->a()Landroid/content/Context;

    move-result-object v4

    const-string v5, "cache_control"

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v2, v5, v3}, Lcom/amap/api/col/s/av;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_1
    if-eqz p1, :cond_3

    .line 145
    iget-object v3, p1, Lcom/amap/api/col/s/bx$b;->f:Lorg/json/JSONObject;

    if-eqz v3, :cond_3

    .line 146
    iget-object p1, p1, Lcom/amap/api/col/s/bx$b;->f:Lorg/json/JSONObject;

    const-string v3, "185"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 148
    invoke-static {p1}, Lcom/amap/api/col/s/w;->b(Lorg/json/JSONObject;)V

    .line 149
    invoke-static {}, Lcom/amap/api/col/s/w;->a()Landroid/content/Context;

    move-result-object v3

    const-string v4, "parm_control"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, v2, v4, p1}, Lcom/amap/api/col/s/av;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :goto_1
    :try_start_2
    const-string v2, "ManifestConfig"

    const-string v3, "run"

    .line 154
    invoke-static {p1, v2, v3}, Lcom/amap/api/col/s/n;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 156
    iput v1, v0, Landroid/os/Message;->what:I

    .line 157
    iget-object p1, p0, Lcom/amap/api/col/s/w$1$1;->a:Lcom/amap/api/col/s/w$1;

    iget-object p1, p1, Lcom/amap/api/col/s/w$1;->a:Lcom/amap/api/col/s/w;

    invoke-static {p1}, Lcom/amap/api/col/s/w;->a(Lcom/amap/api/col/s/w;)Lcom/amap/api/col/s/w$a;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 158
    :goto_2
    iget-object p1, p0, Lcom/amap/api/col/s/w$1$1;->a:Lcom/amap/api/col/s/w$1;

    iget-object p1, p1, Lcom/amap/api/col/s/w$1;->a:Lcom/amap/api/col/s/w;

    invoke-static {p1}, Lcom/amap/api/col/s/w;->a(Lcom/amap/api/col/s/w;)Lcom/amap/api/col/s/w$a;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/amap/api/col/s/w$a;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catchall_1
    move-exception p1

    .line 156
    iput v1, v0, Landroid/os/Message;->what:I

    .line 157
    iget-object v1, p0, Lcom/amap/api/col/s/w$1$1;->a:Lcom/amap/api/col/s/w$1;

    iget-object v1, v1, Lcom/amap/api/col/s/w$1;->a:Lcom/amap/api/col/s/w;

    invoke-static {v1}, Lcom/amap/api/col/s/w;->a(Lcom/amap/api/col/s/w;)Lcom/amap/api/col/s/w$a;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 158
    iget-object v1, p0, Lcom/amap/api/col/s/w$1$1;->a:Lcom/amap/api/col/s/w$1;

    iget-object v1, v1, Lcom/amap/api/col/s/w$1;->a:Lcom/amap/api/col/s/w;

    invoke-static {v1}, Lcom/amap/api/col/s/w;->a(Lcom/amap/api/col/s/w;)Lcom/amap/api/col/s/w$a;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/amap/api/col/s/w$a;->sendMessage(Landroid/os/Message;)Z

    .line 160
    :cond_2
    throw p1

    .line 156
    :cond_3
    :goto_3
    iput v1, v0, Landroid/os/Message;->what:I

    .line 157
    iget-object p1, p0, Lcom/amap/api/col/s/w$1$1;->a:Lcom/amap/api/col/s/w$1;

    iget-object p1, p1, Lcom/amap/api/col/s/w$1;->a:Lcom/amap/api/col/s/w;

    invoke-static {p1}, Lcom/amap/api/col/s/w;->a(Lcom/amap/api/col/s/w;)Lcom/amap/api/col/s/w$a;

    move-result-object p1

    if-eqz p1, :cond_4

    goto :goto_2

    :cond_4
    return-void
.end method
