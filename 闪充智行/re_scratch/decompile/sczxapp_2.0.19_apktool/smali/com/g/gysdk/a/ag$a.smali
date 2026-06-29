.class Lcom/g/gysdk/a/ag$a;
.super Lcom/g/gysdk/a/ai$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/g/gysdk/a/ag;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# direct methods
.method protected constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/g/gysdk/a/ax;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;,
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/g/gysdk/a/ai$b;-><init>()V

    invoke-static {}, Lcom/g/gysdk/a/al;->a()Lcom/g/gysdk/a/al;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/g/gysdk/a/al;->a(Z)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v1, p0, Lcom/g/gysdk/a/ag$a;->a:Lorg/json/JSONObject;

    const-string v2, "baseInfo"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/g/gysdk/a/ag$a;->a:Lorg/json/JSONObject;

    const-string v1, "phone"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/g/gysdk/a/ag$a;->a:Lorg/json/JSONObject;

    const-string v0, "token"

    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/g/gysdk/a/ag$a;->a:Lorg/json/JSONObject;

    const-string p2, "operatorType"

    iget-object v0, p3, Lcom/g/gysdk/a/ax;->i:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/g/gysdk/a/ag$a;->a:Lorg/json/JSONObject;

    const-string p2, "newOperatorType"

    iget p3, p3, Lcom/g/gysdk/a/ax;->g:I

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/g/gysdk/a/ag$a;->a:Lorg/json/JSONObject;

    const-string p2, "operatorVersion"

    const-string p3, "v3"

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/g/gysdk/a/ag$a;->a:Lorg/json/JSONObject;

    const-string p2, "processId"

    invoke-virtual {p1, p2, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-void
.end method
