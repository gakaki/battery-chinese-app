.class public Lcom/g/gysdk/a/ag$b;
.super Lcom/g/gysdk/a/ai$d;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/g/gysdk/a/ag;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# direct methods
.method private constructor <init>(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/g/gysdk/a/ai$d;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Lcom/g/gysdk/a/ag$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/g/gysdk/a/ag$b;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic e()I
    .locals 1

    invoke-super {p0}, Lcom/g/gysdk/a/ai$d;->e()I

    move-result v0

    return v0
.end method

.method public bridge synthetic f()Lorg/json/JSONObject;
    .locals 1

    invoke-super {p0}, Lcom/g/gysdk/a/ai$d;->f()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic g()Ljava/lang/String;
    .locals 1

    invoke-super {p0}, Lcom/g/gysdk/a/ai$d;->g()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
