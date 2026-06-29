.class final Lcom/amap/api/col/3l/a$a;
.super Landroid/os/Handler;
.source "GeoFenceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/a;


# direct methods
.method public constructor <init>(Lcom/amap/api/col/3l/a;Landroid/os/Looper;)V
    .locals 0

    .line 488
    iput-object p1, p0, Lcom/amap/api/col/3l/a$a;->a:Lcom/amap/api/col/3l/a;

    .line 489
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 498
    :try_start_0
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 540
    :pswitch_0
    iget-object p1, p0, Lcom/amap/api/col/3l/a$a;->a:Lcom/amap/api/col/3l/a;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/a;->g()V

    goto :goto_0

    .line 537
    :pswitch_1
    iget-object v0, p0, Lcom/amap/api/col/3l/a$a;->a:Lcom/amap/api/col/3l/a;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/a;->g(Landroid/os/Bundle;)V

    return-void

    .line 534
    :pswitch_2
    iget-object v0, p0, Lcom/amap/api/col/3l/a$a;->a:Lcom/amap/api/col/3l/a;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/a;->h(Landroid/os/Bundle;)V

    return-void

    .line 531
    :pswitch_3
    iget-object p1, p0, Lcom/amap/api/col/3l/a$a;->a:Lcom/amap/api/col/3l/a;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/a;->c()V

    return-void

    .line 528
    :pswitch_4
    iget-object v0, p0, Lcom/amap/api/col/3l/a$a;->a:Lcom/amap/api/col/3l/a;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/a;->a(Landroid/os/Bundle;)V

    return-void

    .line 525
    :pswitch_5
    iget-object v0, p0, Lcom/amap/api/col/3l/a$a;->a:Lcom/amap/api/col/3l/a;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/a;->j(Landroid/os/Bundle;)V

    return-void

    .line 522
    :pswitch_6
    iget-object p1, p0, Lcom/amap/api/col/3l/a$a;->a:Lcom/amap/api/col/3l/a;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/a;->d()V

    return-void

    .line 516
    :pswitch_7
    iget-object p1, p0, Lcom/amap/api/col/3l/a$a;->a:Lcom/amap/api/col/3l/a;

    iget-object v0, p0, Lcom/amap/api/col/3l/a$a;->a:Lcom/amap/api/col/3l/a;

    iget-object v0, v0, Lcom/amap/api/col/3l/a;->s:Lcom/amap/api/location/AMapLocation;

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3l/a;->a(Lcom/amap/api/location/AMapLocation;)V

    return-void

    .line 519
    :pswitch_8
    iget-object p1, p0, Lcom/amap/api/col/3l/a$a;->a:Lcom/amap/api/col/3l/a;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/a;->e()V

    return-void

    .line 512
    :pswitch_9
    iget-object v0, p0, Lcom/amap/api/col/3l/a$a;->a:Lcom/amap/api/col/3l/a;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/a;->f(Landroid/os/Bundle;)V

    return-void

    .line 509
    :pswitch_a
    iget-object v0, p0, Lcom/amap/api/col/3l/a$a;->a:Lcom/amap/api/col/3l/a;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/a;->d(Landroid/os/Bundle;)V

    return-void

    .line 506
    :pswitch_b
    iget-object v0, p0, Lcom/amap/api/col/3l/a$a;->a:Lcom/amap/api/col/3l/a;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/a;->e(Landroid/os/Bundle;)V

    return-void

    .line 503
    :pswitch_c
    iget-object v0, p0, Lcom/amap/api/col/3l/a$a;->a:Lcom/amap/api/col/3l/a;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/a;->c(Landroid/os/Bundle;)V

    return-void

    .line 500
    :pswitch_d
    iget-object v0, p0, Lcom/amap/api/col/3l/a$a;->a:Lcom/amap/api/col/3l/a;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/a;->b(Landroid/os/Bundle;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
