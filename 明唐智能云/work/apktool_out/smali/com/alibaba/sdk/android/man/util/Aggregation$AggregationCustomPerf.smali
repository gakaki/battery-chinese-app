.class Lcom/alibaba/sdk/android/man/util/Aggregation$AggregationCustomPerf;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/alibaba/sdk/android/man/util/Aggregation$AggregationSend;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/alibaba/sdk/android/man/util/Aggregation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AggregationCustomPerf"
.end annotation


# instance fields
.field private count:I

.field private duration:J

.field private eventLabel:Ljava/lang/String;

.field final synthetic this$0:Lcom/alibaba/sdk/android/man/util/Aggregation;


# direct methods
.method public constructor <init>(Lcom/alibaba/sdk/android/man/util/Aggregation;Ljava/lang/String;)V
    .locals 2

    .line 227
    iput-object p1, p0, Lcom/alibaba/sdk/android/man/util/Aggregation$AggregationCustomPerf;->this$0:Lcom/alibaba/sdk/android/man/util/Aggregation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p1, ""

    .line 223
    iput-object p1, p0, Lcom/alibaba/sdk/android/man/util/Aggregation$AggregationCustomPerf;->eventLabel:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 224
    iput-wide v0, p0, Lcom/alibaba/sdk/android/man/util/Aggregation$AggregationCustomPerf;->duration:J

    const/4 p1, 0x0

    .line 225
    iput p1, p0, Lcom/alibaba/sdk/android/man/util/Aggregation$AggregationCustomPerf;->count:I

    .line 228
    iput-object p2, p0, Lcom/alibaba/sdk/android/man/util/Aggregation$AggregationCustomPerf;->eventLabel:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public addCustomPerf(J)V
    .locals 2

    .line 232
    iget-wide v0, p0, Lcom/alibaba/sdk/android/man/util/Aggregation$AggregationCustomPerf;->duration:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/alibaba/sdk/android/man/util/Aggregation$AggregationCustomPerf;->duration:J

    .line 233
    iget p1, p0, Lcom/alibaba/sdk/android/man/util/Aggregation$AggregationCustomPerf;->count:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/alibaba/sdk/android/man/util/Aggregation$AggregationCustomPerf;->count:I

    return-void
.end method

.method public send()V
    .locals 9

    .line 237
    iget v0, p0, Lcom/alibaba/sdk/android/man/util/Aggregation$AggregationCustomPerf;->count:I

    if-eqz v0, :cond_0

    .line 238
    iget-wide v1, p0, Lcom/alibaba/sdk/android/man/util/Aggregation$AggregationCustomPerf;->duration:J

    int-to-long v3, v0

    div-long/2addr v1, v3

    const v4, 0x1042a

    .line 239
    iget-object v5, p0, Lcom/alibaba/sdk/android/man/util/Aggregation$AggregationCustomPerf;->eventLabel:Ljava/lang/String;

    .line 240
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    const-string v3, "UT"

    .line 239
    invoke-static/range {v3 .. v8}, Lcom/alibaba/sdk/android/man/util/EventCommitTool;->commitEventToUT(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    :cond_0
    return-void
.end method
