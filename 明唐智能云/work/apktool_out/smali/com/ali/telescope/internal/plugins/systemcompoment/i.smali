.class public Lcom/ali/telescope/internal/plugins/systemcompoment/i;
.super Ljava/lang/Object;
.source "SystemComponentReportBean.java"

# interfaces
.implements Lcom/ali/telescope/base/report/IReportStringBean;


# instance fields
.field private d:Lorg/json/JSONObject;

.field private h:Ljava/lang/String;

.field private time:J


# direct methods
.method public constructor <init>(JLjava/lang/String;IILorg/json/JSONObject;I)V
    .locals 2

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-wide p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/i;->time:J

    .line 23
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->av:I

    if-ne p4, v0, :cond_0

    const/4 p4, 0x1

    goto/16 :goto_1

    .line 25
    :cond_0
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aA:I

    if-ne p4, v0, :cond_1

    const/4 p4, 0x2

    goto :goto_1

    .line 27
    :cond_1
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aw:I

    if-ne p4, v0, :cond_2

    const/4 p4, 0x3

    goto :goto_1

    .line 29
    :cond_2
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->ax:I

    if-ne p4, v0, :cond_3

    const/4 p4, 0x4

    goto :goto_1

    .line 31
    :cond_3
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->ay:I

    if-ne p4, v0, :cond_4

    const/4 p4, 0x5

    goto :goto_1

    .line 33
    :cond_4
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->az:I

    if-ne p4, v0, :cond_5

    const/4 p4, 0x6

    goto :goto_1

    .line 35
    :cond_5
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aB:I

    if-ne p4, v0, :cond_6

    const/4 p4, 0x7

    goto :goto_1

    .line 37
    :cond_6
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aC:I

    if-eq p4, v0, :cond_e

    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aI:I

    if-ne p4, v0, :cond_7

    goto :goto_0

    .line 39
    :cond_7
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aD:I

    if-ne p4, v0, :cond_8

    const/16 p4, 0x9

    goto :goto_1

    .line 41
    :cond_8
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aE:I

    if-ne p4, v0, :cond_9

    const/16 p4, 0xa

    goto :goto_1

    .line 43
    :cond_9
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aF:I

    if-ne p4, v0, :cond_a

    const/16 p4, 0xb

    goto :goto_1

    .line 45
    :cond_a
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aG:I

    if-ne p4, v0, :cond_b

    const/16 p4, 0xc

    goto :goto_1

    .line 47
    :cond_b
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aH:I

    if-ne p4, v0, :cond_c

    const/16 p4, 0xd

    goto :goto_1

    .line 49
    :cond_c
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aJ:I

    if-ne p4, v0, :cond_d

    const/16 p4, 0xe

    goto :goto_1

    :cond_d
    const/4 p4, 0x0

    goto :goto_1

    :cond_e
    :goto_0
    const/16 p4, 0x8

    .line 53
    :goto_1
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "time"

    .line 55
    invoke-virtual {v0, v1, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p1, "class_name"

    .line 56
    invoke-virtual {v0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "call_type"

    .line 57
    invoke-virtual {v0, p1, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "time_cost"

    .line 58
    invoke-virtual {v0, p1, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    if-eqz p7, :cond_f

    const-string p1, "sample_times"

    .line 60
    invoke-virtual {v0, p1, p7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_f
    if-eqz p6, :cond_10

    const-string p1, "method_trace"

    .line 63
    invoke-virtual {v0, p1, p6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 69
    :catch_0
    :cond_10
    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/i;->d:Lorg/json/JSONObject;

    .line 70
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/i;->h:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a()Lorg/json/JSONObject;
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/i;->d:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getBody()Ljava/lang/String;
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/i;->h:Ljava/lang/String;

    return-object v0
.end method

.method public getTime()J
    .locals 2

    .line 75
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/i;->time:J

    return-wide v0
.end method

.method public getType()S
    .locals 1

    .line 80
    sget-short v0, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_COMPONENT_TRACE:S

    return v0
.end method
