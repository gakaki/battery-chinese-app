.class public abstract Lcom/g/gysdk/a/ai$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/g/gysdk/a/ai;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40c
    name = "c"
.end annotation


# instance fields
.field private final a:Lorg/json/JSONObject;

.field private final b:I

.field private final c:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/g/gysdk/a/ai$c;->c:Ljava/lang/String;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/g/gysdk/a/ai$c;->a:Lorg/json/JSONObject;

    const-string p1, "errno"

    const/4 v1, -0x1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/g/gysdk/a/ai$c;->b:I

    return-void
.end method


# virtual methods
.method public g()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/ai$c;->c:Ljava/lang/String;

    return-object v0
.end method

.method protected i()I
    .locals 1

    iget v0, p0, Lcom/g/gysdk/a/ai$c;->b:I

    return v0
.end method

.method protected j()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/ai$c;->a:Lorg/json/JSONObject;

    return-object v0
.end method
