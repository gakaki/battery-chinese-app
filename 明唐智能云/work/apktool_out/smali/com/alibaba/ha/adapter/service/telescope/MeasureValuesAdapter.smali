.class public Lcom/alibaba/ha/adapter/service/telescope/MeasureValuesAdapter;
.super Ljava/lang/Object;
.source "MeasureValuesAdapter.java"


# instance fields
.field public measureValues:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/alibaba/ha/adapter/service/telescope/MeasureValuesAdapter;->measureValues:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public setValue(Ljava/lang/String;D)V
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/alibaba/ha/adapter/service/telescope/MeasureValuesAdapter;->measureValues:Ljava/util/Map;

    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
