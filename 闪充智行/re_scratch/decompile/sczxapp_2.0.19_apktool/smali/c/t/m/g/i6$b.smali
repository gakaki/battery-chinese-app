.class public Lc/t/m/g/i6$b;
.super Landroid/os/Handler;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/i6;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field public final synthetic a:Lc/t/m/g/i6;


# direct methods
.method public constructor <init>(Lc/t/m/g/i6;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/i6$b;->a:Lc/t/m/g/i6;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lc/t/m/g/i6;Lc/t/m/g/i6$a;)V
    .locals 0

    .line 2
    invoke-direct {p0, p1}, Lc/t/m/g/i6$b;-><init>(Lc/t/m/g/i6;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 8

    .line 1
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 3
    :cond_0
    iget-object p1, p0, Lc/t/m/g/i6$b;->a:Lc/t/m/g/i6;

    iget-object p1, p1, Lc/t/m/g/i6;->a:Lc/t/m/g/v5;

    invoke-static {p1}, Lc/t/m/g/s8;->a(Lc/t/m/g/v5;)Lc/t/m/g/s8;

    move-result-object p1

    invoke-virtual {p1}, Lc/t/m/g/s8;->a()Lcom/tencent/map/geolocation/TencentLocation;

    move-result-object p1

    check-cast p1, Lc/t/m/g/t8;

    if-nez p1, :cond_2

    .line 5
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "LocSceneProvider"

    const-string v0, "drPosition is null"

    invoke-static {p1, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void

    .line 10
    :cond_2
    sget-object v1, Lc/t/m/g/t8;->l:Lc/t/m/g/t8;

    if-ne p1, v1, :cond_3

    const-string v1, "ERROR_NETWORK"

    move-object v2, v1

    const/4 v1, 0x1

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    const-string v2, "OK"

    .line 17
    :goto_1
    invoke-virtual {p1}, Lc/t/m/g/t8;->getProvider()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-virtual {p1}, Lc/t/m/g/t8;->getProvider()Ljava/lang/String;

    move-result-object v3

    const-string v4, "network"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 18
    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-object v5, p0, Lc/t/m/g/i6$b;->a:Lc/t/m/g/i6;

    invoke-static {v5}, Lc/t/m/g/i6;->a(Lc/t/m/g/i6;)J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x1388

    cmp-long v7, v3, v5

    if-lez v7, :cond_6

    .line 19
    :cond_5
    iget-object v3, p0, Lc/t/m/g/i6$b;->a:Lc/t/m/g/i6;

    invoke-static {v3}, Lc/t/m/g/i6;->b(Lc/t/m/g/i6;)Lcom/tencent/map/geolocation/TencentLocationListener;

    move-result-object v3

    invoke-interface {v3, p1, v1, v2}, Lcom/tencent/map/geolocation/TencentLocationListener;->onLocationChanged(Lcom/tencent/map/geolocation/TencentLocation;ILjava/lang/String;)V

    .line 21
    :cond_6
    iget-object p1, p0, Lc/t/m/g/i6$b;->a:Lc/t/m/g/i6;

    invoke-static {p1}, Lc/t/m/g/i6;->c(Lc/t/m/g/i6;)Lc/t/m/g/i6$b;

    move-result-object p1

    const-wide/16 v1, 0x3e8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method
