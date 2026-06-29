.class Lcom/g/gysdk/a/p$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/cmic/gen/sdk/auth/GenTokenListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/p;->a(ILcom/g/gysdk/a/o$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic b:Lcom/g/gysdk/a/w;

.field final synthetic c:Lcom/g/gysdk/a/o$a;

.field final synthetic d:Lcom/g/gysdk/a/p;


# direct methods
.method constructor <init>(Lcom/g/gysdk/a/p;JLcom/g/gysdk/a/w;Lcom/g/gysdk/a/o$a;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/p$2;->d:Lcom/g/gysdk/a/p;

    iput-wide p2, p0, Lcom/g/gysdk/a/p$2;->a:J

    iput-object p4, p0, Lcom/g/gysdk/a/p$2;->b:Lcom/g/gysdk/a/w;

    iput-object p5, p0, Lcom/g/gysdk/a/p$2;->c:Lcom/g/gysdk/a/o$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGetTokenComplete(ILorg/json/JSONObject;)V
    .locals 7

    const/4 p1, 0x0

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    goto :goto_0

    :cond_0
    move-object v3, p1

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "cm.login: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v3, :cond_1

    move-object v1, v3

    goto :goto_1

    :cond_1
    const-string v1, ""

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    new-instance v1, Lcom/g/gysdk/a/v;

    iget-object v0, p0, Lcom/g/gysdk/a/p$2;->d:Lcom/g/gysdk/a/p;

    iget-object v2, v0, Lcom/g/gysdk/a/p;->a:Lcom/g/gysdk/a/ax;

    iget-wide v4, p0, Lcom/g/gysdk/a/p$2;->a:J

    iget-object v6, p0, Lcom/g/gysdk/a/p$2;->b:Lcom/g/gysdk/a/w;

    invoke-direct/range {v1 .. v6}, Lcom/g/gysdk/a/v;-><init>(Lcom/g/gysdk/a/ax;Ljava/lang/String;JLcom/g/gysdk/a/w;)V

    :try_start_0
    const-string v0, "resultCode"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    const-string v2, "token"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const v2, 0x19258

    if-ne v0, v2, :cond_2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v1, p2}, Lcom/g/gysdk/a/v;->a(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/32 v4, 0x1d4c0

    add-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Lcom/g/gysdk/a/v;->a(J)V

    sget-object p2, Lcom/g/gysdk/GyErrorCode;->SUCCESS:Lcom/g/gysdk/GyErrorCode;

    invoke-virtual {v1, p2}, Lcom/g/gysdk/a/v;->a(Lcom/g/gysdk/GyErrorCode;)V

    iget-object p2, p0, Lcom/g/gysdk/a/p$2;->d:Lcom/g/gysdk/a/p;

    invoke-virtual {p2, p1}, Lcom/g/gysdk/a/p;->a(Lcom/g/gysdk/a/w;)V

    goto :goto_3

    :cond_2
    sget-object p1, Lcom/g/gysdk/a/d;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/g/gysdk/a/aw;->a(Landroid/content/Context;)Lcom/g/gysdk/GyErrorCode;

    move-result-object p1

    sget-object p2, Lcom/g/gysdk/GyErrorCode;->SUCCESS:Lcom/g/gysdk/GyErrorCode;

    if-ne p1, p2, :cond_4

    const p1, 0x30d57

    if-ne v0, p1, :cond_3

    sget-object p1, Lcom/g/gysdk/GyErrorCode;->OPERATE_TIMEOUT:Lcom/g/gysdk/GyErrorCode;

    goto :goto_2

    :cond_3
    sget-object p1, Lcom/g/gysdk/GyErrorCode;->OPERATOR_RETURN_ERROR:Lcom/g/gysdk/GyErrorCode;

    :cond_4
    :goto_2
    invoke-virtual {v1, p1}, Lcom/g/gysdk/a/v;->a(Lcom/g/gysdk/GyErrorCode;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object p1, v0

    invoke-static {p1}, Lcom/g/gysdk/a/ap;->c(Ljava/lang/Throwable;)V

    sget-object p1, Lcom/g/gysdk/GyErrorCode;->OPERATOR_RETURN_ERROR:Lcom/g/gysdk/GyErrorCode;

    invoke-virtual {v1, p1}, Lcom/g/gysdk/a/v;->a(Lcom/g/gysdk/GyErrorCode;)V

    :goto_3
    iget-object p1, p0, Lcom/g/gysdk/a/p$2;->c:Lcom/g/gysdk/a/o$a;

    invoke-interface {p1, v1}, Lcom/g/gysdk/a/o$a;->a(Lcom/g/gysdk/a/v;)V

    return-void
.end method
