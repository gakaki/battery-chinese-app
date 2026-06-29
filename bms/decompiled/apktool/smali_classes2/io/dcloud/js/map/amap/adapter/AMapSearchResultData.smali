.class public Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;
.super Ljava/lang/Object;
.source "AMapSearchResultData.java"


# instance fields
.field public endCity:Ljava/lang/String;

.field private isError:Z

.field public pEnd:Ljava/lang/Object;

.field public pStart:Ljava/lang/Object;

.field public startCity:Ljava/lang/String;

.field public type:I


# direct methods
.method public constructor <init>(ILjava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "type",
            "pStart",
            "startCity",
            "pEnd",
            "endCity"
        }
    .end annotation

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;->isError:Z

    iput p1, p0, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;->type:I

    iput-object p2, p0, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;->pStart:Ljava/lang/Object;

    iput-object p3, p0, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;->startCity:Ljava/lang/String;

    iput-object p4, p0, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;->pEnd:Ljava/lang/Object;

    iput-object p5, p0, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;->endCity:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public setError(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "isError"
        }
    .end annotation

    iput-boolean p1, p0, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;->isError:Z

    return-void
.end method
