.class Lcom/g/gysdk/a/r$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/unicom/online/account/shield/ResultListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/r;->a(Ljava/lang/String;ILcom/g/gysdk/a/o$c;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/g/gysdk/a/o$c;

.field final synthetic d:Lcom/g/gysdk/a/r;


# direct methods
.method constructor <init>(Lcom/g/gysdk/a/r;JLjava/lang/String;Lcom/g/gysdk/a/o$c;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/r$2;->d:Lcom/g/gysdk/a/r;

    iput-wide p2, p0, Lcom/g/gysdk/a/r$2;->a:J

    iput-object p4, p0, Lcom/g/gysdk/a/r$2;->b:Ljava/lang/String;

    iput-object p5, p0, Lcom/g/gysdk/a/r$2;->c:Lcom/g/gysdk/a/o$c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Ljava/lang/String;)V
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "cu.preVerify: "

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

    new-instance v0, Lcom/g/gysdk/a/x;

    iget-object v1, p0, Lcom/g/gysdk/a/r$2;->d:Lcom/g/gysdk/a/r;

    iget-object v1, v1, Lcom/g/gysdk/a/r;->a:Lcom/g/gysdk/a/ax;

    iget-wide v2, p0, Lcom/g/gysdk/a/r$2;->a:J

    invoke-direct {v0, v1, p1, v2, v3}, Lcom/g/gysdk/a/x;-><init>(Lcom/g/gysdk/a/ax;Ljava/lang/String;J)V

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "resultCode"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "resultData"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "100"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    if-eqz v1, :cond_1

    const-string p1, "accessCode"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/g/gysdk/a/x;->a(Ljava/lang/String;)V

    const-string p1, "exp"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/g/gysdk/a/x;->a(J)V

    iget-object p1, p0, Lcom/g/gysdk/a/r$2;->b:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/g/gysdk/a/x;->b(Ljava/lang/String;)V

    sget-object p1, Lcom/g/gysdk/GyErrorCode;->SUCCESS:Lcom/g/gysdk/GyErrorCode;

    invoke-virtual {v0, p1}, Lcom/g/gysdk/a/x;->a(Lcom/g/gysdk/GyErrorCode;)V

    goto :goto_2

    :cond_1
    sget-object v1, Lcom/g/gysdk/a/d;->b:Landroid/content/Context;

    invoke-static {v1}, Lcom/g/gysdk/a/aw;->a(Landroid/content/Context;)Lcom/g/gysdk/GyErrorCode;

    move-result-object v1

    sget-object v2, Lcom/g/gysdk/GyErrorCode;->SUCCESS:Lcom/g/gysdk/GyErrorCode;

    if-ne v1, v2, :cond_3

    const-string v1, "410000"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    sget-object v1, Lcom/g/gysdk/GyErrorCode;->OPERATE_TIMEOUT:Lcom/g/gysdk/GyErrorCode;

    goto :goto_1

    :cond_2
    sget-object v1, Lcom/g/gysdk/GyErrorCode;->OPERATOR_RETURN_ERROR:Lcom/g/gysdk/GyErrorCode;

    :cond_3
    :goto_1
    invoke-virtual {v0, v1}, Lcom/g/gysdk/a/x;->a(Lcom/g/gysdk/GyErrorCode;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/ap;->c(Ljava/lang/Throwable;)V

    sget-object p1, Lcom/g/gysdk/GyErrorCode;->OPERATOR_RETURN_ERROR:Lcom/g/gysdk/GyErrorCode;

    invoke-virtual {v0, p1}, Lcom/g/gysdk/a/x;->a(Lcom/g/gysdk/GyErrorCode;)V

    :goto_2
    iget-object p1, p0, Lcom/g/gysdk/a/r$2;->c:Lcom/g/gysdk/a/o$c;

    invoke-interface {p1, v0}, Lcom/g/gysdk/a/o$c;->a(Lcom/g/gysdk/a/x;)V

    return-void
.end method
