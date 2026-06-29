.class public Lcom/alibaba/ha/adapter/service/telescope/DimensionValuesAdapter;
.super Ljava/lang/Object;
.source "DimensionValuesAdapter.java"


# instance fields
.field public dimensionValues:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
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

    iput-object v0, p0, Lcom/alibaba/ha/adapter/service/telescope/DimensionValuesAdapter;->dimensionValues:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public setValue(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/alibaba/ha/adapter/service/telescope/DimensionValuesAdapter;->dimensionValues:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
