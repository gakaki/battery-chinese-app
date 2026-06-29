.class public Lc/t/m/g/q0$b;
.super Lc/t/m/g/r4;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/q0;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field public final c:Lorg/json/JSONObject;

.field public d:Lc/t/m/g/r0;

.field public e:Lc/t/m/g/s0;

.field public final synthetic f:Lc/t/m/g/q0;


# direct methods
.method public constructor <init>(Lc/t/m/g/q0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/q0$b;->f:Lc/t/m/g/q0;

    invoke-direct {p0}, Lc/t/m/g/r4;-><init>()V

    .line 2
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    iput-object p1, p0, Lc/t/m/g/q0$b;->c:Lorg/json/JSONObject;

    const/4 p1, 0x0

    .line 3
    iput-object p1, p0, Lc/t/m/g/q0$b;->d:Lc/t/m/g/r0;

    .line 4
    iput-object p1, p0, Lc/t/m/g/q0$b;->e:Lc/t/m/g/s0;

    .line 7
    invoke-static {}, Lc/t/m/g/r0;->b()Lc/t/m/g/r0;

    move-result-object p1

    iput-object p1, p0, Lc/t/m/g/q0$b;->d:Lc/t/m/g/r0;

    .line 8
    invoke-static {}, Lc/t/m/g/s0;->a()Lc/t/m/g/s0;

    move-result-object p1

    iput-object p1, p0, Lc/t/m/g/q0$b;->e:Lc/t/m/g/s0;

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 1

    .line 57
    :try_start_0
    iget-object v0, p0, Lc/t/m/g/q0$b;->d:Lc/t/m/g/r0;

    invoke-virtual {v0, p2}, Lc/t/m/g/r0;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 61
    :cond_0
    invoke-virtual {p4, p3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 62
    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string p2, "TxCC"

    const-string p3, "update sp error."

    .line 65
    invoke-static {p2, p3, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public final a(Lorg/json/JSONObject;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const-string v0, "cc_req_interval"

    .line 1
    iget-object v1, p0, Lc/t/m/g/q0$b;->e:Lc/t/m/g/s0;

    invoke-virtual {v1}, Lc/t/m/g/s0;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 6
    :cond_0
    iget-object v2, p0, Lc/t/m/g/q0$b;->d:Lc/t/m/g/r0;

    const-string v3, "cc_version"

    invoke-virtual {v2, v3}, Lc/t/m/g/r0;->c(Ljava/lang/String;)I

    move-result v2

    const-string v4, "version"

    .line 9
    :try_start_0
    iget-object v5, p0, Lc/t/m/g/q0$b;->d:Lc/t/m/g/r0;

    invoke-virtual {v5, v3}, Lc/t/m/g/r0;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 10
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    move v4, v2

    .line 14
    :goto_0
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "locVer:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ",serVer:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "TxCC"

    invoke-static {v6, v5}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    if-ne v4, v2, :cond_1

    :goto_1
    return-void

    :cond_1
    const-string v2, "locVer != serVer, clear sp."

    .line 19
    invoke-static {v6, v2}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v2, "data"

    .line 23
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_2

    .line 24
    iget-object p1, p0, Lc/t/m/g/q0$b;->c:Lorg/json/JSONObject;

    .line 26
    :cond_2
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 28
    invoke-virtual {p1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    .line 29
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 30
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 32
    invoke-virtual {p0, v1, v5, v5, p1}, Lc/t/m/g/q0$b;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    goto :goto_2

    .line 36
    :cond_3
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 38
    sget-object v2, Lc/t/m/g/r0;->i:Ljava/lang/String;

    const-string v3, "app_version"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 43
    :try_start_1
    iget-object v2, p0, Lc/t/m/g/q0$b;->d:Lc/t/m/g/r0;

    .line 44
    invoke-virtual {v2, v0}, Lc/t/m/g/r0;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 45
    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 47
    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    const-wide/32 v4, 0x1b7740

    cmp-long p1, v2, v4

    if-gez p1, :cond_4

    :goto_3
    move-wide v2, v4

    goto :goto_4

    :cond_4
    const-wide/32 v4, 0x5265c00

    cmp-long p1, v2, v4

    if-lez p1, :cond_5

    goto :goto_3

    .line 53
    :cond_5
    :goto_4
    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 56
    :catchall_1
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public c()V
    .locals 6

    const-string v0, "TxCC"

    const-string v1, "PullCcTimerTask->lastPullTime: "

    .line 1
    :try_start_0
    iget-object v2, p0, Lc/t/m/g/q0$b;->d:Lc/t/m/g/r0;

    const-string v3, "last_pull_time"

    invoke-virtual {v2, v3}, Lc/t/m/g/r0;->d(Ljava/lang/String;)J

    move-result-wide v2

    .line 2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    invoke-static {}, Lc/t/m/g/q0;->g()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v1

    iget-object v3, p0, Lc/t/m/g/q0$b;->f:Lc/t/m/g/q0;

    invoke-static {v3}, Lc/t/m/g/q0;->a(Lc/t/m/g/q0;)J

    move-result-wide v3

    cmp-long v5, v1, v3

    if-ltz v5, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "skip pull"

    .line 7
    invoke-static {v0, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x0

    .line 8
    invoke-static {v1}, Lc/t/m/g/q0;->a(Z)Z

    .line 9
    invoke-virtual {p0}, Lc/t/m/g/q0$b;->d()V

    .line 13
    :goto_1
    iget-object v1, p0, Lc/t/m/g/q0$b;->f:Lc/t/m/g/q0;

    invoke-virtual {v1}, Lc/t/m/g/k3;->b()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 14
    iget-object v1, p0, Lc/t/m/g/q0$b;->f:Lc/t/m/g/q0;

    invoke-static {v1}, Lc/t/m/g/q0;->b(Lc/t/m/g/q0;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    return-void

    :catchall_0
    move-exception v1

    const-string v2, "timer task error."

    .line 17
    invoke-static {v0, v2, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public final d()V
    .locals 8

    const-string v0, "last_pull_time is set to "

    const-string v1, "status:"

    const-string v2, "cc resp: "

    .line 1
    iget-object v3, p0, Lc/t/m/g/q0$b;->f:Lc/t/m/g/q0;

    invoke-virtual {v3}, Lc/t/m/g/k3;->b()Z

    move-result v3

    const-string v4, "TxCC"

    if-eqz v3, :cond_0

    .line 4
    :try_start_0
    iget-object v5, p0, Lc/t/m/g/q0$b;->e:Lc/t/m/g/s0;

    invoke-virtual {v5}, Lc/t/m/g/s0;->c()V

    .line 6
    :cond_0
    invoke-virtual {p0}, Lc/t/m/g/q0$b;->e()Lorg/json/JSONObject;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v6, "CC"

    .line 7
    :try_start_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2}, Lc/t/m/g/u4;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    iget-object v2, p0, Lc/t/m/g/q0$b;->c:Lorg/json/JSONObject;

    if-eq v5, v2, :cond_3

    const-string v2, "status"

    const-string v6, "-5"

    .line 9
    invoke-virtual {v5, v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 10
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 11
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "version"

    .line 14
    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 15
    invoke-virtual {p0, v5}, Lc/t/m/g/q0$b;->a(Lorg/json/JSONObject;)V

    .line 25
    :cond_2
    :goto_0
    iget-object v1, p0, Lc/t/m/g/q0$b;->e:Lc/t/m/g/s0;

    invoke-virtual {v1}, Lc/t/m/g/s0;->b()Landroid/content/SharedPreferences;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v2, "last_pull_time"

    :try_start_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v2, v5}, Lc/t/m/g/f5;->b(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;)V

    .line 26
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 v0, 0x3e8

    .line 30
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    const-string v0, "---> finish update xml"

    .line 31
    invoke-static {v4, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 37
    :cond_3
    iget-object v0, p0, Lc/t/m/g/q0$b;->d:Lc/t/m/g/r0;

    invoke-virtual {v0}, Lc/t/m/g/r0;->e()V

    if-eqz v3, :cond_4

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_3
    const-string v1, "pullSettings error."

    .line 38
    invoke-static {v4, v1, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 41
    iget-object v0, p0, Lc/t/m/g/q0$b;->d:Lc/t/m/g/r0;

    invoke-virtual {v0}, Lc/t/m/g/r0;->e()V

    if-eqz v3, :cond_4

    .line 43
    :goto_1
    iget-object v0, p0, Lc/t/m/g/q0$b;->e:Lc/t/m/g/s0;

    invoke-virtual {v0}, Lc/t/m/g/s0;->d()V

    :cond_4
    return-void

    :catchall_1
    move-exception v0

    .line 44
    iget-object v1, p0, Lc/t/m/g/q0$b;->d:Lc/t/m/g/r0;

    invoke-virtual {v1}, Lc/t/m/g/r0;->e()V

    if-eqz v3, :cond_5

    .line 46
    iget-object v1, p0, Lc/t/m/g/q0$b;->e:Lc/t/m/g/s0;

    invoke-virtual {v1}, Lc/t/m/g/s0;->d()V

    .line 48
    :cond_5
    throw v0
.end method

.method public final e()Lorg/json/JSONObject;
    .locals 13

    const-string v0, ""

    const-string v1, "cc_version"

    const-string v2, "end dec, "

    const-string v3, "net work error! res = ["

    const-string v4, "res:"

    const-string v5, "req string enc:"

    const-string v6, "req string: "

    const-string v7, "cc request: "

    .line 1
    iget-object v8, p0, Lc/t/m/g/q0$b;->f:Lc/t/m/g/q0;

    invoke-static {v8}, Lc/t/m/g/q0;->c(Lc/t/m/g/q0;)Lc/t/m/g/v2;

    move-result-object v8

    if-nez v8, :cond_0

    .line 2
    iget-object v0, p0, Lc/t/m/g/q0$b;->c:Lorg/json/JSONObject;

    return-object v0

    .line 4
    :cond_0
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v9, Lc/t/m/g/d4;->a:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "?get_c3"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    sput-object v8, Lc/t/m/g/r0;->j:Ljava/lang/String;

    .line 6
    iget-object v9, p0, Lc/t/m/g/q0$b;->f:Lc/t/m/g/q0;

    invoke-static {v9}, Lc/t/m/g/q0;->d(Lc/t/m/g/q0;)Z

    move-result v9

    if-nez v9, :cond_1

    const-string v9, "https:"

    const-string v10, "http:"

    .line 7
    invoke-virtual {v8, v9, v10}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v8

    .line 9
    :cond_1
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "cc_url:"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "TxCC"

    invoke-static {v10, v9}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 11
    :try_start_0
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    .line 12
    iget-object v11, p0, Lc/t/m/g/q0$b;->d:Lc/t/m/g/r0;

    invoke-virtual {v11, v1}, Lc/t/m/g/r0;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v1, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, "m_module"

    .line 13
    :try_start_1
    sget-object v11, Lc/t/m/g/r0;->g:Ljava/lang/String;

    invoke-virtual {v9, v1, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v1, "m_channel"

    .line 14
    :try_start_2
    sget-object v11, Lc/t/m/g/r0;->h:Ljava/lang/String;

    invoke-virtual {v9, v1, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string v1, "m_version"

    .line 15
    :try_start_3
    sget-object v11, Lc/t/m/g/r0;->i:Ljava/lang/String;

    invoke-virtual {v9, v1, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 17
    iget-object v1, p0, Lc/t/m/g/q0$b;->f:Lc/t/m/g/q0;

    invoke-static {v1}, Lc/t/m/g/q0;->e(Lc/t/m/g/q0;)Ljava/lang/String;

    move-result-object v1

    .line 18
    invoke-static {v1}, Lc/t/m/g/b5;->a(Ljava/lang/String;)Z

    move-result v11
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const-string v12, "0123456789ABCDEF"

    if-nez v11, :cond_2

    :try_start_4
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_3

    .line 19
    :cond_2
    invoke-static {}, Lc/t/m/g/g5;->b()Ljava/lang/String;

    move-result-object v1

    .line 21
    :cond_3
    invoke-static {v1}, Lc/t/m/g/b5;->a(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_4

    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_5

    .line 22
    :cond_4
    invoke-static {}, Lc/t/m/g/g5;->k()Ljava/lang/String;

    move-result-object v1

    :cond_5
    const-string v11, "imei"

    .line 24
    invoke-virtual {v9, v11, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 26
    invoke-virtual {v9}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    const-string v9, "CC"

    .line 27
    :try_start_5
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v9, v7}, Lc/t/m/g/u4;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v7, "cc"

    .line 29
    invoke-static {v7}, Lc/t/m/g/f4;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 30
    invoke-static {v1, v7}, Lc/t/m/g/f4;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 31
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    iget-object v1, p0, Lc/t/m/g/q0$b;->f:Lc/t/m/g/q0;

    invoke-static {v1}, Lc/t/m/g/q0;->c(Lc/t/m/g/q0;)Lc/t/m/g/v2;

    move-result-object v1

    invoke-virtual {v9}, Ljava/lang/String;->getBytes()[B

    move-result-object v5

    const/4 v6, 0x0

    invoke-interface {v1, v8, v5, v6}, Lc/t/m/g/v2;->a(Ljava/lang/String;[BLc/t/m/g/u2;)Landroid/os/Bundle;

    move-result-object v1

    const-string v5, "msg_suc"

    .line 35
    invoke-virtual {v1, v5, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 36
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_6

    const-string v2, "msg_fail"

    .line 37
    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 38
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    iget-object v0, p0, Lc/t/m/g/q0$b;->c:Lorg/json/JSONObject;

    return-object v0

    .line 41
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    iget-object v0, p0, Lc/t/m/g/q0$b;->c:Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    .line 45
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    const-string v1, "network or server error,response empty json"

    .line 46
    invoke-static {v10, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_7
    const-string v0, "start dec"

    .line 48
    invoke-static {v10, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    invoke-static {v5, v7}, Lc/t/m/g/f4;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 50
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    :goto_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_8

    iget-object v0, p0, Lc/t/m/g/q0$b;->c:Lorg/json/JSONObject;

    return-object v0

    :cond_8
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    return-object v1

    :catchall_0
    move-exception v0

    const-string v1, "req cc error."

    .line 54
    invoke-static {v10, v1, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 55
    iget-object v0, p0, Lc/t/m/g/q0$b;->c:Lorg/json/JSONObject;

    return-object v0
.end method
