.class Lcom/g/gysdk/a/af$a;
.super Lcom/g/gysdk/a/ai$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/g/gysdk/a/af;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# direct methods
.method protected constructor <init>(Ljava/lang/String;Ljava/lang/String;JLcom/g/gysdk/a/ax;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;,
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/g/gysdk/a/ai$b;-><init>()V

    iget-object v0, p0, Lcom/g/gysdk/a/af$a;->a:Lorg/json/JSONObject;

    const-string v1, "dim-2-1-5-1"

    invoke-static {v1}, Lcom/g/gysdk/a/am;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "oaid"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcom/g/gysdk/a/al;->a()Lcom/g/gysdk/a/al;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/g/gysdk/a/al;->a(Z)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v1, p0, Lcom/g/gysdk/a/af$a;->a:Lorg/json/JSONObject;

    const-string v2, "baseInfo"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/g/gysdk/a/af$a;->a:Lorg/json/JSONObject;

    const-string v1, "operatorType"

    iget-object v2, p5, Lcom/g/gysdk/a/ax;->i:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/g/gysdk/a/af$a;->a:Lorg/json/JSONObject;

    const-string v1, "newOperatorType"

    iget p5, p5, Lcom/g/gysdk/a/ax;->g:I

    invoke-virtual {v0, v1, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object p5, p0, Lcom/g/gysdk/a/af$a;->a:Lorg/json/JSONObject;

    const-string v0, "lineImsi"

    const-string v1, ""

    invoke-virtual {p5, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object p5, p0, Lcom/g/gysdk/a/af$a;->a:Lorg/json/JSONObject;

    const-string v0, "operatorVersion"

    const-string v1, "v3"

    invoke-virtual {p5, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance p5, Lorg/json/JSONObject;

    invoke-direct {p5}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "processId"

    invoke-virtual {p5, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "accessToken"

    invoke-virtual {p5, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "atExpiresIn"

    invoke-virtual {p5, p1, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p1, "pm"

    invoke-static {p7}, Lcom/g/gysdk/b;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p5, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {p6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "authCode"

    invoke-virtual {p5, p1, p6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_0
    iget-object p1, p0, Lcom/g/gysdk/a/af$a;->a:Lorg/json/JSONObject;

    const-string p2, "ecountInfo"

    invoke-virtual {p1, p2, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-void
.end method
