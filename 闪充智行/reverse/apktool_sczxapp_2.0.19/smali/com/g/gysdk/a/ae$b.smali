.class Lcom/g/gysdk/a/ae$b;
.super Lcom/g/gysdk/a/ai$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/g/gysdk/a/ae;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# direct methods
.method protected constructor <init>(Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;,
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/g/gysdk/a/ai$b;-><init>()V

    sget-object v0, Lcom/g/gysdk/a/d;->h:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/g/gysdk/a/ae$b;->a:Lorg/json/JSONObject;

    const-string v1, "registerId"

    invoke-static {}, Lcom/g/gysdk/a/ae;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_0
    iget-object v0, p0, Lcom/g/gysdk/a/ae$b;->a:Lorg/json/JSONObject;

    if-eqz p1, :cond_1

    const-string v1, ""

    goto :goto_0

    :cond_1
    const-string v1, "dim-2-1-5-1"

    invoke-static {v1}, Lcom/g/gysdk/a/am;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    const-string v2, "oaid"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcom/g/gysdk/a/al;->a()Lcom/g/gysdk/a/al;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/g/gysdk/a/al;->a(Z)Lorg/json/JSONObject;

    move-result-object p1

    iget-object v0, p0, Lcom/g/gysdk/a/ae$b;->a:Lorg/json/JSONObject;

    const-string v1, "baseInfo"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-void
.end method
