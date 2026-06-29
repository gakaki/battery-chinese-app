.class public final Lcom/ali/telescope/util/l$a;
.super Ljava/lang/Object;
.source "TimeConsStackAnalyzer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/util/l;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public af:J

.field c:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/ali/telescope/util/l$a;",
            ">;"
        }
    .end annotation
.end field

.field q:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 138
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/ali/telescope/util/l$a;->c:Ljava/util/LinkedList;

    return-void
.end method


# virtual methods
.method public a(JLjava/lang/String;)Lorg/json/JSONObject;
    .locals 4

    if-nez p3, :cond_0

    .line 141
    iget-object v0, p0, Lcom/ali/telescope/util/l$a;->q:Ljava/lang/String;

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/ali/telescope/util/l$a;->q:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    if-nez p3, :cond_1

    .line 142
    iget-wide p1, p0, Lcom/ali/telescope/util/l$a;->af:J

    :cond_1
    iput-wide p1, p0, Lcom/ali/telescope/util/l$a;->af:J

    .line 143
    iget-object p1, p0, Lcom/ali/telescope/util/l$a;->c:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->size()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_2

    .line 144
    iget-object p1, p0, Lcom/ali/telescope/util/l$a;->c:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ali/telescope/util/l$a;

    iget-wide p2, p0, Lcom/ali/telescope/util/l$a;->af:J

    invoke-virtual {p1, p2, p3, v0}, Lcom/ali/telescope/util/l$a;->a(JLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1

    .line 146
    :cond_2
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string p2, "cost"

    .line 148
    iget-wide v1, p0, Lcom/ali/telescope/util/l$a;->af:J

    invoke-virtual {p1, p2, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p2, "proc"

    .line 149
    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 150
    iget-object p2, p0, Lcom/ali/telescope/util/l$a;->c:Ljava/util/LinkedList;

    invoke-virtual {p2}, Ljava/util/LinkedList;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_4

    .line 151
    new-instance p2, Lorg/json/JSONArray;

    invoke-direct {p2}, Lorg/json/JSONArray;-><init>()V

    .line 152
    iget-object p3, p0, Lcom/ali/telescope/util/l$a;->c:Ljava/util/LinkedList;

    invoke-virtual {p3}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ali/telescope/util/l$a;

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    .line 153
    invoke-virtual {v0, v1, v2, v3}, Lcom/ali/telescope/util/l$a;->a(JLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {p2, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_1

    :cond_3
    const-string p3, "sub_procs"

    .line 155
    invoke-virtual {p1, p3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p2

    .line 158
    invoke-virtual {p2}, Lorg/json/JSONException;->printStackTrace()V

    :cond_4
    :goto_2
    return-object p1
.end method
