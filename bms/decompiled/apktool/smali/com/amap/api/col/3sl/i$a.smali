.class final Lcom/amap/api/col/3sl/i$a;
.super Ljava/lang/Object;
.source "H5LocationClient.java"

# interfaces
.implements Lcom/amap/api/location/AMapLocationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/i;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/i;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/i;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/i$a;->a:Lcom/amap/api/col/3sl/i;

    .line 258
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onLocationChanged(Lcom/amap/api/location/AMapLocation;)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/i$a;->a:Lcom/amap/api/col/3sl/i;

    .line 261
    invoke-static {v0}, Lcom/amap/api/col/3sl/i;->c(Lcom/amap/api/col/3sl/i;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/i$a;->a:Lcom/amap/api/col/3sl/i;

    .line 262
    invoke-static {p1}, Lcom/amap/api/col/3sl/i;->a(Lcom/amap/api/location/AMapLocation;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/amap/api/col/3sl/i;->a(Lcom/amap/api/col/3sl/i;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
