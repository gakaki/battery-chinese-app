.class Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$48;
.super Lio/dcloud/common/adapter/util/PermissionUtil$Request;
.source "WXAMapViewComponent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->requestPermissions()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;


# direct methods
.method constructor <init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$48;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 1728
    invoke-direct {p0}, Lio/dcloud/common/adapter/util/PermissionUtil$Request;-><init>()V

    return-void
.end method


# virtual methods
.method public onDenied(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "perName"
        }
    .end annotation

    return-void
.end method

.method public onGranted(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "perName"
        }
    .end annotation

    const/4 p1, 0x0

    .line 1731
    :goto_0
    invoke-static {}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$3600()[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    if-ge p1, v0, :cond_1

    .line 1732
    invoke-static {}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$3600()[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, p1

    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    .line 1733
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$48;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    const/4 v1, 0x1

    .line 1734
    invoke-virtual {v0, v1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->showMyLocation(Z)V

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
