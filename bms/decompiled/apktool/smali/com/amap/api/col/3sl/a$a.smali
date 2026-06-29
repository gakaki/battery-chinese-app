.class final Lcom/amap/api/col/3sl/a$a;
.super Landroid/os/Handler;
.source "GeoFenceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/a;


# direct methods
.method public constructor <init>(Lcom/amap/api/col/3sl/a;Landroid/os/Looper;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/a$a;->a:Lcom/amap/api/col/3sl/a;

    .line 487
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 496
    :try_start_0
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/a$a;->a:Lcom/amap/api/col/3sl/a;

    .line 538
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/a;->g()V

    goto :goto_0

    :pswitch_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/a$a;->a:Lcom/amap/api/col/3sl/a;

    .line 535
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/a;->g(Landroid/os/Bundle;)V

    return-void

    :pswitch_2
    iget-object v0, p0, Lcom/amap/api/col/3sl/a$a;->a:Lcom/amap/api/col/3sl/a;

    .line 532
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/a;->h(Landroid/os/Bundle;)V

    return-void

    :pswitch_3
    iget-object p1, p0, Lcom/amap/api/col/3sl/a$a;->a:Lcom/amap/api/col/3sl/a;

    .line 529
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/a;->c()V

    return-void

    :pswitch_4
    iget-object v0, p0, Lcom/amap/api/col/3sl/a$a;->a:Lcom/amap/api/col/3sl/a;

    .line 526
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/a;->a(Landroid/os/Bundle;)V

    return-void

    :pswitch_5
    iget-object v0, p0, Lcom/amap/api/col/3sl/a$a;->a:Lcom/amap/api/col/3sl/a;

    .line 523
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/a;->j(Landroid/os/Bundle;)V

    return-void

    :pswitch_6
    iget-object p1, p0, Lcom/amap/api/col/3sl/a$a;->a:Lcom/amap/api/col/3sl/a;

    .line 520
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/a;->d()V

    return-void

    :pswitch_7
    iget-object p1, p0, Lcom/amap/api/col/3sl/a$a;->a:Lcom/amap/api/col/3sl/a;

    .line 514
    iget-object v0, p1, Lcom/amap/api/col/3sl/a;->s:Lcom/amap/api/location/AMapLocation;

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3sl/a;->a(Lcom/amap/api/location/AMapLocation;)V

    return-void

    :pswitch_8
    iget-object p1, p0, Lcom/amap/api/col/3sl/a$a;->a:Lcom/amap/api/col/3sl/a;

    .line 517
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/a;->e()V

    return-void

    :pswitch_9
    iget-object v0, p0, Lcom/amap/api/col/3sl/a$a;->a:Lcom/amap/api/col/3sl/a;

    .line 510
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/a;->f(Landroid/os/Bundle;)V

    return-void

    :pswitch_a
    iget-object v0, p0, Lcom/amap/api/col/3sl/a$a;->a:Lcom/amap/api/col/3sl/a;

    .line 507
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/a;->d(Landroid/os/Bundle;)V

    return-void

    :pswitch_b
    iget-object v0, p0, Lcom/amap/api/col/3sl/a$a;->a:Lcom/amap/api/col/3sl/a;

    .line 504
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/a;->e(Landroid/os/Bundle;)V

    return-void

    :pswitch_c
    iget-object v0, p0, Lcom/amap/api/col/3sl/a$a;->a:Lcom/amap/api/col/3sl/a;

    .line 501
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/a;->c(Landroid/os/Bundle;)V

    return-void

    :pswitch_d
    iget-object v0, p0, Lcom/amap/api/col/3sl/a$a;->a:Lcom/amap/api/col/3sl/a;

    .line 498
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/a;->b(Landroid/os/Bundle;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void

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
