.class public final Lcom/vivo/push/d/r;
.super Lcom/vivo/push/d/z;
.source "OnNotificationArrivedReceiveTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vivo/push/d/r$a;
    }
.end annotation


# direct methods
.method constructor <init>(Lcom/vivo/push/o;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/vivo/push/d/z;-><init>(Lcom/vivo/push/o;)V

    return-void
.end method

.method static synthetic a(Lcom/vivo/push/d/r;)Landroid/content/Context;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic b(Lcom/vivo/push/d/r;)Landroid/content/Context;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic c(Lcom/vivo/push/d/r;)Landroid/content/Context;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic d(Lcom/vivo/push/d/r;)Landroid/content/Context;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic e(Lcom/vivo/push/d/r;)Landroid/content/Context;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic f(Lcom/vivo/push/d/r;)Landroid/content/Context;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic g(Lcom/vivo/push/d/r;)Landroid/content/Context;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic h(Lcom/vivo/push/d/r;)Landroid/content/Context;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic i(Lcom/vivo/push/d/r;)Landroid/content/Context;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic j(Lcom/vivo/push/d/r;)Landroid/content/Context;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic k(Lcom/vivo/push/d/r;)Landroid/content/Context;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic l(Lcom/vivo/push/d/r;)Landroid/content/Context;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic m(Lcom/vivo/push/d/r;)Landroid/content/Context;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic n(Lcom/vivo/push/d/r;)Landroid/content/Context;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic o(Lcom/vivo/push/d/r;)Landroid/content/Context;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic p(Lcom/vivo/push/d/r;)Landroid/content/Context;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic q(Lcom/vivo/push/d/r;)Landroid/content/Context;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic r(Lcom/vivo/push/d/r;)Landroid/content/Context;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method protected final a(Lcom/vivo/push/o;)V
    .locals 7

    const-string v0, "OnNotificationArrivedTask"

    if-nez p1, :cond_0

    const-string p1, "command is null"

    .line 39
    invoke-static {v0, p1}, Lcom/vivo/push/util/p;->a(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 42
    :cond_0
    iget-object v1, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/vivo/push/cache/ClientConfigManagerImpl;->getInstance(Landroid/content/Context;)Lcom/vivo/push/cache/ClientConfigManagerImpl;

    move-result-object v1

    invoke-virtual {v1}, Lcom/vivo/push/cache/ClientConfigManagerImpl;->isEnablePush()Z

    move-result v1

    .line 43
    check-cast p1, Lcom/vivo/push/b/q;

    .line 45
    iget-object v2, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    iget-object v3, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/vivo/push/util/t;->d(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    const-string v3, "remoteAppId"

    const-string v4, "messageID"

    if-nez v2, :cond_2

    .line 48
    new-instance v0, Lcom/vivo/push/b/x;

    const-wide/16 v1, 0x835

    invoke-direct {v0, v1, v2}, Lcom/vivo/push/b/x;-><init>(J)V

    .line 49
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 50
    invoke-virtual {p1}, Lcom/vivo/push/b/q;->f()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v4, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    iget-object p1, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/vivo/push/util/z;->b(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 52
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 53
    invoke-virtual {v1, v3, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    :cond_1
    invoke-virtual {v0, v1}, Lcom/vivo/push/b/x;->a(Ljava/util/HashMap;)V

    .line 56
    invoke-static {}, Lcom/vivo/push/e;->a()Lcom/vivo/push/e;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/vivo/push/e;->a(Lcom/vivo/push/o;)V

    return-void

    .line 60
    :cond_2
    new-instance v2, Lcom/vivo/push/b/h;

    invoke-virtual {p1}, Lcom/vivo/push/b/q;->f()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v5}, Lcom/vivo/push/b/h;-><init>(Ljava/lang/String;)V

    .line 61
    invoke-static {}, Lcom/vivo/push/e;->a()Lcom/vivo/push/e;

    move-result-object v5

    invoke-virtual {v5, v2}, Lcom/vivo/push/e;->a(Lcom/vivo/push/o;)V

    .line 63
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "PushMessageReceiver "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " isEnablePush :"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/vivo/push/util/p;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v1, :cond_4

    .line 65
    new-instance v0, Lcom/vivo/push/b/x;

    const-wide/16 v1, 0x3fc

    invoke-direct {v0, v1, v2}, Lcom/vivo/push/b/x;-><init>(J)V

    .line 66
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 67
    invoke-virtual {p1}, Lcom/vivo/push/b/q;->f()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v4, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    iget-object p1, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/vivo/push/util/z;->b(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 69
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 70
    invoke-virtual {v1, v3, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    :cond_3
    invoke-virtual {v0, v1}, Lcom/vivo/push/b/x;->a(Ljava/util/HashMap;)V

    .line 73
    invoke-static {}, Lcom/vivo/push/e;->a()Lcom/vivo/push/e;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/vivo/push/e;->a(Lcom/vivo/push/o;)V

    return-void

    .line 76
    :cond_4
    invoke-static {}, Lcom/vivo/push/e;->a()Lcom/vivo/push/e;

    move-result-object v1

    invoke-virtual {v1}, Lcom/vivo/push/e;->g()Z

    move-result v1

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/vivo/push/util/z;->c(Landroid/content/Context;)Ljava/security/PublicKey;

    move-result-object v1

    invoke-virtual {p1}, Lcom/vivo/push/b/q;->e()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/vivo/push/b/q;->i()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v1, v2, v5}, Lcom/vivo/push/d/r;->a(Ljava/security/PublicKey;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 77
    new-instance v0, Lcom/vivo/push/b/x;

    const-wide/16 v1, 0x3fd

    invoke-direct {v0, v1, v2}, Lcom/vivo/push/b/x;-><init>(J)V

    .line 78
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 79
    invoke-virtual {p1}, Lcom/vivo/push/b/q;->f()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v4, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    iget-object p1, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/vivo/push/util/z;->b(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 81
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 82
    invoke-virtual {v1, v3, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    :cond_5
    invoke-virtual {v0, v1}, Lcom/vivo/push/b/x;->a(Ljava/util/HashMap;)V

    .line 85
    invoke-static {}, Lcom/vivo/push/e;->a()Lcom/vivo/push/e;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/vivo/push/e;->a(Lcom/vivo/push/o;)V

    return-void

    .line 90
    :cond_6
    invoke-virtual {p1}, Lcom/vivo/push/b/q;->d()Lcom/vivo/push/model/InsideNotificationItem;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 93
    invoke-virtual {v1}, Lcom/vivo/push/model/InsideNotificationItem;->getTargetType()I

    move-result v2

    .line 94
    invoke-virtual {v1}, Lcom/vivo/push/model/InsideNotificationItem;->getTragetContent()Ljava/lang/String;

    move-result-object v3

    .line 95
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "tragetType is "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " ; target is "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/vivo/push/util/p;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    new-instance v0, Lcom/vivo/push/d/s;

    invoke-direct {v0, p0, v1, p1}, Lcom/vivo/push/d/s;-><init>(Lcom/vivo/push/d/r;Lcom/vivo/push/model/InsideNotificationItem;Lcom/vivo/push/b/q;)V

    invoke-static {v0}, Lcom/vivo/push/m;->c(Ljava/lang/Runnable;)V

    return-void

    :cond_7
    const-string v1, "notify is null"

    .line 182
    invoke-static {v0, v1}, Lcom/vivo/push/util/p;->a(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    iget-object v0, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u901a\u77e5\u5185\u5bb9\u4e3a\u7a7a\uff0c"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/vivo/push/b/q;->f()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/vivo/push/util/p;->c(Landroid/content/Context;Ljava/lang/String;)V

    .line 184
    iget-object v0, p0, Lcom/vivo/push/d/r;->a:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/vivo/push/b/q;->f()J

    move-result-wide v1

    const-wide/16 v3, 0x403

    invoke-static {v0, v1, v2, v3, v4}, Lcom/vivo/push/util/e;->a(Landroid/content/Context;JJ)Z

    return-void
.end method
