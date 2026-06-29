.class Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$Point;
.super Ljava/lang/Object;
.source "WXAMapViewComponent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Point"
.end annotation


# instance fields
.field private latitude:D

.field private longitude:D

.field final synthetic this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;


# direct methods
.method public constructor <init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$Point;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 1825
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$3300(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$Point;)D
    .locals 2

    .line 1821
    iget-wide v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$Point;->latitude:D

    return-wide v0
.end method

.method static synthetic access$3400(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$Point;)D
    .locals 2

    .line 1821
    iget-wide v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$Point;->longitude:D

    return-wide v0
.end method


# virtual methods
.method public update(DD)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "latitude",
            "longitude"
        }
    .end annotation

    iput-wide p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$Point;->latitude:D

    iput-wide p3, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$Point;->longitude:D

    return-void
.end method
