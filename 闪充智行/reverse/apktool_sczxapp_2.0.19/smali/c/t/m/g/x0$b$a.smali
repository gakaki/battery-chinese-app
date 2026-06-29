.class public Lc/t/m/g/x0$b$a;
.super Ljava/lang/Object;
.source "TML"

# interfaces
.implements Lc/t/m/g/o4$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lc/t/m/g/x0$b;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lc/t/m/g/x0$b;


# direct methods
.method public constructor <init>(Lc/t/m/g/x0$b;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/x0$b$a;->a:Lc/t/m/g/x0$b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onFailed:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "UpdateRsaPublicKey"

    invoke-static {v0, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    iget-object p1, p0, Lc/t/m/g/x0$b$a;->a:Lc/t/m/g/x0$b;

    iget-object p1, p1, Lc/t/m/g/x0$b;->a:Lc/t/m/g/x0;

    invoke-static {p1}, Lc/t/m/g/x0;->c(Lc/t/m/g/x0;)Lc/t/m/g/x0$c;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string v1, "public key update from server failed, beacause network error"

    .line 6
    invoke-static {v0, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    invoke-interface {p1}, Lc/t/m/g/x0$c;->a()V

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .locals 8

    .line 1
    const-string v0, "UpdateRsaPublicKey"

    .line 0
    const-string v1, "isCachPubKey to local: "

    const-string v2, "parse json status:"

    .line 1
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v4, "status"

    .line 2
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    if-nez v4, :cond_2

    const-string v2, "version"

    .line 5
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "key"

    .line 6
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 8
    invoke-static {v3}, Lc/t/m/g/g4;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 9
    iget-object v4, p0, Lc/t/m/g/x0$b$a;->a:Lc/t/m/g/x0$b;

    iget-object v4, v4, Lc/t/m/g/x0$b;->a:Lc/t/m/g/x0;

    invoke-static {v4}, Lc/t/m/g/x0;->c(Lc/t/m/g/x0;)Lc/t/m/g/x0$c;

    move-result-object v4

    if-nez v4, :cond_0

    goto/16 :goto_1

    .line 14
    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lc/t/m/g/x0$b$a;->a:Lc/t/m/g/x0$b;

    iget-object v1, v1, Lc/t/m/g/x0$b;->a:Lc/t/m/g/x0;

    invoke-static {v1}, Lc/t/m/g/x0;->d(Lc/t/m/g/x0;)Z

    move-result v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    iget-object v1, p0, Lc/t/m/g/x0$b$a;->a:Lc/t/m/g/x0$b;

    iget-object v1, v1, Lc/t/m/g/x0$b;->a:Lc/t/m/g/x0;

    invoke-static {v1}, Lc/t/m/g/x0;->d(Lc/t/m/g/x0;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 16
    invoke-static {}, Lc/t/m/g/f5;->a()Landroid/content/SharedPreferences;

    move-result-object v1

    .line 17
    iget-object v5, p0, Lc/t/m/g/x0$b$a;->a:Lc/t/m/g/x0$b;

    iget-object v5, v5, Lc/t/m/g/x0$b;->a:Lc/t/m/g/x0;

    invoke-static {v5}, Lc/t/m/g/x0;->e(Lc/t/m/g/x0;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5, v2}, Lc/t/m/g/f5;->b(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;)V

    .line 18
    iget-object v5, p0, Lc/t/m/g/x0$b$a;->a:Lc/t/m/g/x0$b;

    iget-object v5, v5, Lc/t/m/g/x0$b;->a:Lc/t/m/g/x0;

    invoke-static {v5}, Lc/t/m/g/x0;->f(Lc/t/m/g/x0;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5, v3}, Lc/t/m/g/f5;->b(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;)V

    .line 19
    iget-object v5, p0, Lc/t/m/g/x0$b$a;->a:Lc/t/m/g/x0$b;

    iget-object v5, v5, Lc/t/m/g/x0$b;->a:Lc/t/m/g/x0;

    invoke-static {v5}, Lc/t/m/g/x0;->g(Lc/t/m/g/x0;)Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-static {v1, v5, v6}, Lc/t/m/g/f5;->b(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;)V

    .line 21
    :cond_1
    invoke-static {v3}, Lc/t/m/g/s3;->a(Ljava/lang/String;)[B

    move-result-object v1

    invoke-interface {v4, v1, v2}, Lc/t/m/g/x0$c;->a([BLjava/lang/String;)V

    return-void

    .line 24
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", json="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 27
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "parse json error : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 29
    :goto_0
    iget-object p1, p0, Lc/t/m/g/x0$b$a;->a:Lc/t/m/g/x0$b;

    iget-object p1, p1, Lc/t/m/g/x0$b;->a:Lc/t/m/g/x0;

    invoke-static {p1}, Lc/t/m/g/x0;->c(Lc/t/m/g/x0;)Lc/t/m/g/x0$c;

    move-result-object p1

    if-nez p1, :cond_3

    :goto_1
    return-void

    :cond_3
    const-string v1, "public key update from server failed, because parse response failed"

    .line 33
    invoke-static {v0, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    invoke-interface {p1}, Lc/t/m/g/x0$c;->a()V

    return-void
.end method
