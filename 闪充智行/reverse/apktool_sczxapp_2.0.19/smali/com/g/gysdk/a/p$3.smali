.class Lcom/g/gysdk/a/p$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/cmic/gen/sdk/auth/GenTokenListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/p;->a(Ljava/lang/String;ILcom/g/gysdk/a/o$c;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/g/gysdk/a/o$c;

.field final synthetic d:Lcom/g/gysdk/a/p;


# direct methods
.method constructor <init>(Lcom/g/gysdk/a/p;JLjava/lang/String;Lcom/g/gysdk/a/o$c;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/p$3;->d:Lcom/g/gysdk/a/p;

    iput-wide p2, p0, Lcom/g/gysdk/a/p$3;->a:J

    iput-object p4, p0, Lcom/g/gysdk/a/p$3;->b:Ljava/lang/String;

    iput-object p5, p0, Lcom/g/gysdk/a/p$3;->c:Lcom/g/gysdk/a/o$c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGetTokenComplete(ILorg/json/JSONObject;)V
    .locals 4

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "cm.preVerify: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_1

    move-object v1, p1

    goto :goto_1

    :cond_1
    const-string v1, ""

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    new-instance v0, Lcom/g/gysdk/a/x;

    iget-object v1, p0, Lcom/g/gysdk/a/p$3;->d:Lcom/g/gysdk/a/p;

    iget-object v1, v1, Lcom/g/gysdk/a/p;->a:Lcom/g/gysdk/a/ax;

    iget-wide v2, p0, Lcom/g/gysdk/a/p$3;->a:J

    invoke-direct {v0, v1, p1, v2, v3}, Lcom/g/gysdk/a/x;-><init>(Lcom/g/gysdk/a/ax;Ljava/lang/String;J)V

    :try_start_0
    const-string p1, "resultCode"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    const v1, 0x19258

    if-ne p1, v1, :cond_2

    const-string p1, "token"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/g/gysdk/a/x;->a(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    const-wide/32 v1, 0x1d4c0

    add-long/2addr p1, v1

    invoke-virtual {v0, p1, p2}, Lcom/g/gysdk/a/x;->a(J)V

    iget-object p1, p0, Lcom/g/gysdk/a/p$3;->b:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/g/gysdk/a/x;->b(Ljava/lang/String;)V

    sget-object p1, Lcom/g/gysdk/GyErrorCode;->SUCCESS:Lcom/g/gysdk/GyErrorCode;

    invoke-virtual {v0, p1}, Lcom/g/gysdk/a/x;->a(Lcom/g/gysdk/GyErrorCode;)V

    goto :goto_3

    :cond_2
    sget-object p2, Lcom/g/gysdk/a/d;->b:Landroid/content/Context;

    invoke-static {p2}, Lcom/g/gysdk/a/aw;->a(Landroid/content/Context;)Lcom/g/gysdk/GyErrorCode;

    move-result-object p2

    sget-object v1, Lcom/g/gysdk/GyErrorCode;->SUCCESS:Lcom/g/gysdk/GyErrorCode;

    if-ne p2, v1, :cond_4

    const p2, 0x30d57

    if-ne p1, p2, :cond_3

    sget-object p2, Lcom/g/gysdk/GyErrorCode;->OPERATE_TIMEOUT:Lcom/g/gysdk/GyErrorCode;

    goto :goto_2

    :cond_3
    sget-object p2, Lcom/g/gysdk/GyErrorCode;->OPERATOR_RETURN_ERROR:Lcom/g/gysdk/GyErrorCode;

    :cond_4
    :goto_2
    invoke-virtual {v0, p2}, Lcom/g/gysdk/a/x;->a(Lcom/g/gysdk/GyErrorCode;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/ap;->c(Ljava/lang/Throwable;)V

    sget-object p1, Lcom/g/gysdk/GyErrorCode;->OPERATOR_RETURN_ERROR:Lcom/g/gysdk/GyErrorCode;

    invoke-virtual {v0, p1}, Lcom/g/gysdk/a/x;->a(Lcom/g/gysdk/GyErrorCode;)V

    :goto_3
    iget-object p1, p0, Lcom/g/gysdk/a/p$3;->c:Lcom/g/gysdk/a/o$c;

    invoke-interface {p1, v0}, Lcom/g/gysdk/a/o$c;->a(Lcom/g/gysdk/a/x;)V

    return-void
.end method
