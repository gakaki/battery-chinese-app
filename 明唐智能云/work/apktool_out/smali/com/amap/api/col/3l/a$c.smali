.class final Lcom/amap/api/col/3l/a$c;
.super Landroid/os/Handler;
.source "GeoFenceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "c"
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/a;


# direct methods
.method public constructor <init>(Lcom/amap/api/col/3l/a;)V
    .locals 0

    .line 559
    iput-object p1, p0, Lcom/amap/api/col/3l/a$c;->a:Lcom/amap/api/col/3l/a;

    .line 560
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/amap/api/col/3l/a;Landroid/os/Looper;)V
    .locals 0

    .line 555
    iput-object p1, p0, Lcom/amap/api/col/3l/a$c;->a:Lcom/amap/api/col/3l/a;

    .line 556
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 566
    :try_start_0
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    .line 567
    iget p1, p1, Landroid/os/Message;->what:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    :try_start_1
    const-string p1, "location_errorcode"

    .line 581
    invoke-virtual {v0, p1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    .line 582
    iget-object v0, p0, Lcom/amap/api/col/3l/a$c;->a:Lcom/amap/api/col/3l/a;

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/a;->c(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 584
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :pswitch_1
    :try_start_3
    const-string p1, "geoFence"

    .line 573
    invoke-virtual {v0, p1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/amap/api/fence/GeoFence;

    .line 574
    iget-object v0, p0, Lcom/amap/api/col/3l/a$c;->a:Lcom/amap/api/col/3l/a;

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/a;->b(Lcom/amap/api/fence/GeoFence;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    return-void

    :catchall_1
    move-exception p1

    .line 576
    :try_start_4
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void

    .line 569
    :pswitch_2
    iget-object p1, p0, Lcom/amap/api/col/3l/a$c;->a:Lcom/amap/api/col/3l/a;

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3l/a;->i(Landroid/os/Bundle;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x3e8
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
