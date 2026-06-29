.class public abstract Lcom/g/gysdk/a/ai$d;
.super Lcom/g/gysdk/a/ai$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/g/gysdk/a/ai;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40c
    name = "d"
.end annotation


# instance fields
.field protected final a:Lorg/json/JSONObject;

.field private final b:I

.field private final c:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/g/gysdk/a/ai$c;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/g/gysdk/a/ai$d;->i()I

    move-result p1

    const-string v0, ""

    const/4 v1, -0x1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/g/gysdk/a/ai$d;->j()Lorg/json/JSONObject;

    move-result-object p1

    const-string v2, "data"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lcom/g/gysdk/a/ai$d;->a:Lorg/json/JSONObject;

    const-string v2, "result"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/g/gysdk/a/ai$d;->b:I

    const-string v1, "msg"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/g/gysdk/a/ai$d;->c:Ljava/lang/String;

    return-void

    :cond_0
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/g/gysdk/a/ai$d;->a:Lorg/json/JSONObject;

    iput v1, p0, Lcom/g/gysdk/a/ai$d;->b:I

    iput-object v0, p0, Lcom/g/gysdk/a/ai$d;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public e()I
    .locals 1

    iget v0, p0, Lcom/g/gysdk/a/ai$d;->b:I

    return v0
.end method

.method public f()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/ai$d;->a:Lorg/json/JSONObject;

    return-object v0
.end method
