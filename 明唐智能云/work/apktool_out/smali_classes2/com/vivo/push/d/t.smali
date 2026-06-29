.class final Lcom/vivo/push/d/t;
.super Ljava/lang/Object;
.source "OnNotificationArrivedReceiveTask.java"

# interfaces
.implements Lcom/vivo/push/d/r$a;


# instance fields
.field final synthetic a:Lcom/vivo/push/d/s;


# direct methods
.method constructor <init>(Lcom/vivo/push/d/s;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lcom/vivo/push/d/t;->a:Lcom/vivo/push/d/s;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    .line 130
    invoke-static {}, Lcom/vivo/push/e;->a()Lcom/vivo/push/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/vivo/push/e;->l()J

    move-result-wide v0

    const-wide/16 v2, 0x578

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    const-wide/16 v2, 0x53c

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 132
    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u5f15\u64ce\u7248\u672c\u592a\u4f4e\uff0c\u4e0d\u652f\u6301\u6b63\u5411\u5c55\u793a\u529f\u80fd\uff0cpushEngineSDKVersion\uff1a"

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "OnNotificationArrivedTask"

    invoke-static {v1, v0}, Lcom/vivo/push/util/p;->b(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 135
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "1"

    const-string v2, "srt"

    .line 136
    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    iget-object v2, p0, Lcom/vivo/push/d/t;->a:Lcom/vivo/push/d/s;

    iget-object v2, v2, Lcom/vivo/push/d/s;->b:Lcom/vivo/push/b/q;

    invoke-virtual {v2}, Lcom/vivo/push/b/q;->f()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    const-string v3, "message_id"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 138
    iget-object v2, p0, Lcom/vivo/push/d/t;->a:Lcom/vivo/push/d/s;

    iget-object v2, v2, Lcom/vivo/push/d/s;->c:Lcom/vivo/push/d/r;

    invoke-static {v2}, Lcom/vivo/push/d/r;->l(Lcom/vivo/push/d/r;)Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/vivo/push/d/t;->a:Lcom/vivo/push/d/s;

    iget-object v3, v3, Lcom/vivo/push/d/s;->c:Lcom/vivo/push/d/r;

    invoke-static {v3}, Lcom/vivo/push/d/r;->m(Lcom/vivo/push/d/r;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/vivo/push/util/z;->b(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 139
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "app_id"

    .line 140
    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    const-string v2, "type"

    .line 142
    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "dtp"

    .line 143
    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide/16 v1, 0x6

    .line 144
    invoke-static {v1, v2, v0}, Lcom/vivo/push/util/e;->a(JLjava/util/HashMap;)Z

    return-void
.end method

.method public final b()V
    .locals 3

    .line 149
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 150
    iget-object v1, p0, Lcom/vivo/push/d/t;->a:Lcom/vivo/push/d/s;

    iget-object v1, v1, Lcom/vivo/push/d/s;->b:Lcom/vivo/push/b/q;

    invoke-virtual {v1}, Lcom/vivo/push/b/q;->f()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "messageID"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    iget-object v1, p0, Lcom/vivo/push/d/t;->a:Lcom/vivo/push/d/s;

    iget-object v1, v1, Lcom/vivo/push/d/s;->c:Lcom/vivo/push/d/r;

    invoke-static {v1}, Lcom/vivo/push/d/r;->n(Lcom/vivo/push/d/r;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/vivo/push/d/t;->a:Lcom/vivo/push/d/s;

    iget-object v2, v2, Lcom/vivo/push/d/s;->c:Lcom/vivo/push/d/r;

    invoke-static {v2}, Lcom/vivo/push/d/r;->o(Lcom/vivo/push/d/r;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/vivo/push/util/z;->b(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 152
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "remoteAppId"

    .line 153
    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    const-wide/16 v1, 0x84a

    .line 155
    invoke-static {v1, v2, v0}, Lcom/vivo/push/util/e;->a(JLjava/util/HashMap;)Z

    return-void
.end method
