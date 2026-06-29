.class Lcom/mtxny/ibms/Web$7;
.super Ljava/lang/Object;
.source "Web.java"

# interfaces
.implements Lcom/amap/api/location/AMapLocationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Web;->getLocationListener(JLandroid/content/Context;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/Web;

.field final synthetic val$interval:J

.field final synthetic val$isBatch:Z


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Web;ZJ)V
    .locals 0

    .line 1161
    iput-object p1, p0, Lcom/mtxny/ibms/Web$7;->this$0:Lcom/mtxny/ibms/Web;

    iput-boolean p2, p0, Lcom/mtxny/ibms/Web$7;->val$isBatch:Z

    iput-wide p3, p0, Lcom/mtxny/ibms/Web$7;->val$interval:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLocationChanged(Lcom/amap/api/location/AMapLocation;)V
    .locals 4

    .line 1164
    iget-object v0, p0, Lcom/mtxny/ibms/Web$7;->this$0:Lcom/mtxny/ibms/Web;

    iget-boolean v1, p0, Lcom/mtxny/ibms/Web$7;->val$isBatch:Z

    invoke-static {v0, p1, v1}, Lcom/mtxny/ibms/Web;->access$1500(Lcom/mtxny/ibms/Web;Lcom/amap/api/location/AMapLocation;Z)V

    .line 1166
    iget-wide v0, p0, Lcom/mtxny/ibms/Web$7;->val$interval:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-gtz p1, :cond_0

    .line 1167
    iget-object p1, p0, Lcom/mtxny/ibms/Web$7;->this$0:Lcom/mtxny/ibms/Web;

    invoke-static {p1}, Lcom/mtxny/ibms/Web;->access$1600(Lcom/mtxny/ibms/Web;)Lcom/amap/api/location/AMapLocationClient;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClient;->stopLocation()V

    .line 1168
    iget-object p1, p0, Lcom/mtxny/ibms/Web$7;->this$0:Lcom/mtxny/ibms/Web;

    invoke-static {p1}, Lcom/mtxny/ibms/Web;->access$1600(Lcom/mtxny/ibms/Web;)Lcom/amap/api/location/AMapLocationClient;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClient;->onDestroy()V

    :cond_0
    return-void
.end method
