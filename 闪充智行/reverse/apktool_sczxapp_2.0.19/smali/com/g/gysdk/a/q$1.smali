.class Lcom/g/gysdk/a/q$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcn/com/chinatelecom/account/api/ResultListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/q;->a(ILcom/g/gysdk/a/o$b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic b:Lcom/g/gysdk/a/o$b;

.field final synthetic c:Lcom/g/gysdk/a/q;


# direct methods
.method constructor <init>(Lcom/g/gysdk/a/q;JLcom/g/gysdk/a/o$b;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/q$1;->c:Lcom/g/gysdk/a/q;

    iput-wide p2, p0, Lcom/g/gysdk/a/q$1;->a:J

    iput-object p4, p0, Lcom/g/gysdk/a/q$1;->b:Lcom/g/gysdk/a/o$b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Ljava/lang/String;)V
    .locals 8

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ct.preLogin: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    move-object v1, p1

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    new-instance v0, Lcom/g/gysdk/a/w;

    iget-object v1, p0, Lcom/g/gysdk/a/q$1;->c:Lcom/g/gysdk/a/q;

    iget-object v1, v1, Lcom/g/gysdk/a/q;->a:Lcom/g/gysdk/a/ax;

    iget-wide v2, p0, Lcom/g/gysdk/a/q$1;->a:J

    invoke-direct {v0, v1, p1, v2, v3}, Lcom/g/gysdk/a/w;-><init>(Lcom/g/gysdk/a/ax;Ljava/lang/String;J)V

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "result"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    const-string v2, "data"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez p1, :cond_2

    if-eqz v1, :cond_2

    const-string p1, "accessCode"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/g/gysdk/a/w;->a(Ljava/lang/String;)V

    const-string p1, "expiredTime"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    const-wide/16 v4, 0xe10

    cmp-long p1, v2, v4

    if-lez p1, :cond_1

    move-wide v2, v4

    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    mul-long v2, v2, v6

    add-long/2addr v4, v2

    invoke-virtual {v0, v4, v5}, Lcom/g/gysdk/a/w;->a(J)V

    const-string p1, "number"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/g/gysdk/a/w;->b(Ljava/lang/String;)V

    const-string p1, "gwAuth"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/g/gysdk/a/w;->c(Ljava/lang/String;)V

    sget-object p1, Lcom/g/gysdk/GyErrorCode;->SUCCESS:Lcom/g/gysdk/GyErrorCode;

    invoke-virtual {v0, p1}, Lcom/g/gysdk/a/w;->a(Lcom/g/gysdk/GyErrorCode;)V

    goto :goto_2

    :cond_2
    sget-object v1, Lcom/g/gysdk/a/d;->b:Landroid/content/Context;

    invoke-static {v1}, Lcom/g/gysdk/a/aw;->a(Landroid/content/Context;)Lcom/g/gysdk/GyErrorCode;

    move-result-object v1

    sget-object v2, Lcom/g/gysdk/GyErrorCode;->SUCCESS:Lcom/g/gysdk/GyErrorCode;

    if-ne v1, v2, :cond_4

    const v1, 0x13880

    if-ne p1, v1, :cond_3

    sget-object v1, Lcom/g/gysdk/GyErrorCode;->OPERATE_TIMEOUT:Lcom/g/gysdk/GyErrorCode;

    goto :goto_1

    :cond_3
    sget-object v1, Lcom/g/gysdk/GyErrorCode;->OPERATOR_RETURN_ERROR:Lcom/g/gysdk/GyErrorCode;

    :cond_4
    :goto_1
    invoke-virtual {v0, v1}, Lcom/g/gysdk/a/w;->a(Lcom/g/gysdk/GyErrorCode;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/ap;->c(Ljava/lang/Throwable;)V

    sget-object p1, Lcom/g/gysdk/GyErrorCode;->OPERATOR_RETURN_ERROR:Lcom/g/gysdk/GyErrorCode;

    invoke-virtual {v0, p1}, Lcom/g/gysdk/a/w;->a(Lcom/g/gysdk/GyErrorCode;)V

    :goto_2
    iget-object p1, p0, Lcom/g/gysdk/a/q$1;->b:Lcom/g/gysdk/a/o$b;

    invoke-interface {p1, v0}, Lcom/g/gysdk/a/o$b;->a(Lcom/g/gysdk/a/w;)V

    return-void
.end method
