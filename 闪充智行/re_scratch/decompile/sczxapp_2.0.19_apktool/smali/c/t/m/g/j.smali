.class public Lc/t/m/g/j;
.super Lc/t/m/g/i3;
.source "TML"

# interfaces
.implements Lc/t/m/g/s2;
.implements Ljava/lang/Runnable;


# instance fields
.field public volatile e:Z

.field public f:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public g:Lc/t/m/g/t0;

.field public volatile h:Lc/t/m/g/r2;

.field public i:Ljava/io/File;

.field public j:Ljava/lang/String;

.field public k:Ljava/lang/String;

.field public l:Ljava/lang/StringBuilder;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Lc/t/m/g/i3;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lc/t/m/g/j;->e:Z

    const-string v0, "wf4_bf"

    .line 9
    iput-object v0, p0, Lc/t/m/g/j;->j:Ljava/lang/String;

    const-string v0, "wf4"

    .line 10
    iput-object v0, p0, Lc/t/m/g/j;->k:Ljava/lang/String;

    .line 177
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x64

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v0, p0, Lc/t/m/g/j;->l:Ljava/lang/StringBuilder;

    .line 178
    new-instance v0, Lc/t/m/g/t0;

    const/16 v1, 0x2000

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lc/t/m/g/t0;-><init>(II)V

    iput-object v0, p0, Lc/t/m/g/j;->g:Lc/t/m/g/t0;

    .line 179
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lc/t/m/g/j;->f:Ljava/util/List;

    .line 180
    iput-object p1, p0, Lc/t/m/g/j;->i:Ljava/io/File;

    .line 181
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 182
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "data dir:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lc/t/m/g/j;->i:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "WifiInfoPro"

    invoke-static {v0, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public a(Landroid/os/Looper;)I
    .locals 2

    const/16 p1, 0x64

    const-wide/16 v0, 0x0

    .line 7
    invoke-virtual {p0, p1, v0, v1}, Lc/t/m/g/i3;->a(IJ)Z

    const/4 p1, 0x0

    return p1
.end method

.method public a()Ljava/lang/String;
    .locals 1

    const-string v0, "WifiInfoPro"

    return-object v0
.end method

.method public final a(Landroid/net/wifi/ScanResult;)Ljava/lang/String;
    .locals 6

    const-string v0, "UTF-8"

    .line 120
    iget-object v1, p0, Lc/t/m/g/j;->l:Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 122
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/j;->l:Ljava/lang/StringBuilder;

    iget-object v3, p1, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x2c

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 123
    iget-object v1, p0, Lc/t/m/g/j;->l:Ljava/lang/StringBuilder;

    iget-object v4, p1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    const/4 v5, 0x2

    invoke-static {v4, v5}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 124
    iget-object v1, p0, Lc/t/m/g/j;->l:Ljava/lang/StringBuilder;

    iget v4, p1, Landroid/net/wifi/ScanResult;->frequency:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 125
    iget-object v1, p0, Lc/t/m/g/j;->l:Ljava/lang/StringBuilder;

    iget-object p1, p1, Landroid/net/wifi/ScanResult;->capabilities:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p1, v5}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 127
    :catchall_0
    iget-object p1, p0, Lc/t/m/g/j;->l:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 129
    :goto_0
    iget-object p1, p0, Lc/t/m/g/j;->l:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/os/Message;)V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 8
    iget-object v2, v0, Lc/t/m/g/j;->i:Ljava/io/File;

    if-nez v2, :cond_0

    goto/16 :goto_3

    .line 12
    :cond_0
    iget v2, v1, Landroid/os/Message;->what:I

    const-wide/32 v3, 0x493e0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x67

    const-string v9, "WifiInfoPro"

    const-string v10, "LocationSDK"

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_3

    .line 40
    :pswitch_0
    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    .line 41
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/ScanResult;

    .line 42
    iget-object v3, v0, Lc/t/m/g/j;->g:Lc/t/m/g/t0;

    iget-object v4, v2, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lc/t/m/g/t0;->b(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 43
    iget-object v3, v0, Lc/t/m/g/j;->g:Lc/t/m/g/t0;

    iget-object v4, v2, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lc/t/m/g/t0;->a(Ljava/lang/String;)V

    .line 44
    invoke-virtual {v0, v2}, Lc/t/m/g/j;->a(Landroid/net/wifi/ScanResult;)Ljava/lang/String;

    move-result-object v2

    .line 45
    iget-object v3, v0, Lc/t/m/g/j;->f:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 48
    :cond_2
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 49
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "wf list size:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lc/t/m/g/j;->f:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v9, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    :cond_3
    iget-object v1, v0, Lc/t/m/g/j;->f:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_d

    .line 51
    iget-object v1, v0, Lc/t/m/g/j;->f:Ljava/util/List;

    invoke-virtual {v0, v1}, Lc/t/m/g/j;->b(Ljava/util/List;)V

    return-void

    .line 55
    :pswitch_1
    iget-object v2, v0, Lc/t/m/g/j;->f:Ljava/util/List;

    invoke-virtual {v0, v2}, Lc/t/m/g/j;->b(Ljava/util/List;)V

    .line 57
    new-instance v2, Ljava/io/File;

    iget-object v3, v0, Lc/t/m/g/j;->i:Ljava/io/File;

    iget-object v4, v0, Lc/t/m/g/j;->j:Ljava/lang/String;

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object v3, v0, Lc/t/m/g/j;->g:Lc/t/m/g/t0;

    invoke-virtual {v3}, Lc/t/m/g/t0;->a()[B

    move-result-object v3

    invoke-static {v2, v3, v7}, Lc/t/m/g/k4;->a(Ljava/io/File;[BZ)Z

    .line 59
    iget-object v2, v0, Lc/t/m/g/j;->h:Lc/t/m/g/r2;

    if-eqz v2, :cond_4

    .line 60
    iget-object v2, v0, Lc/t/m/g/j;->h:Lc/t/m/g/r2;

    invoke-virtual {v2}, Lc/t/m/g/r2;->a()V

    const/4 v2, 0x0

    .line 61
    iput-object v2, v0, Lc/t/m/g/j;->h:Lc/t/m/g/r2;

    .line 65
    :cond_4
    :pswitch_2
    invoke-virtual {v0}, Lc/t/m/g/i3;->d()Landroid/os/Handler;

    move-result-object v2

    invoke-static {v2, v8}, Lc/t/m/g/n4;->a(Landroid/os/Handler;I)V

    .line 66
    iget v1, v1, Landroid/os/Message;->what:I

    const/16 v2, 0x65

    if-eq v1, v2, :cond_5

    invoke-virtual {v0}, Lc/t/m/g/l3;->b()Z

    move-result v1

    if-eqz v1, :cond_5

    const-wide/32 v1, 0x1b7740

    .line 67
    invoke-virtual {v0, v8, v1, v2}, Lc/t/m/g/i3;->a(IJ)Z

    .line 70
    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 71
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const-string v4, "log_fc_wf_up_t_ms"

    invoke-static {v10, v4, v3}, Lc/t/m/g/f5;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    .line 73
    invoke-static {}, Lc/t/m/g/y4;->c()Lc/t/m/g/y4$a;

    move-result-object v3

    .line 74
    sget-object v8, Lc/t/m/g/y4$a;->c:Lc/t/m/g/y4$a;

    if-eq v3, v8, :cond_6

    sget-object v8, Lc/t/m/g/y4$a;->b:Lc/t/m/g/y4$a;

    if-ne v3, v8, :cond_7

    sget-boolean v8, Lc/t/m/g/l;->h:Z

    if-nez v8, :cond_6

    sget-boolean v8, Lc/t/m/g/l;->j:Z

    if-eqz v8, :cond_7

    :cond_6
    const/4 v7, 0x1

    .line 77
    :cond_7
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v8

    if-eqz v8, :cond_8

    .line 78
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v13, "lastUpT:"

    invoke-direct {v8, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v13, ",deltaT:"

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-long v13, v1, v11

    invoke-virtual {v8, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v13, ",network status:"

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ",isUpload:"

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v9, v3}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    if-nez v7, :cond_9

    goto/16 :goto_3

    :cond_9
    cmp-long v3, v11, v5

    if-eqz v3, :cond_b

    sub-long v5, v1, v11

    const-wide/32 v7, 0x5265c00

    cmp-long v9, v5, v7

    if-gez v9, :cond_a

    goto :goto_1

    :cond_a
    const-string v3, "th_loc_task_t_consume"

    .line 91
    invoke-static {v3, v0}, Lc/t/m/g/l4;->a(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 94
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v10, v4, v1}, Lc/t/m/g/f5;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_b
    :goto_1
    if-nez v3, :cond_d

    .line 95
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v10, v4, v1}, Lc/t/m/g/f5;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    .line 96
    :pswitch_3
    new-instance v1, Lc/t/m/g/r2;

    new-instance v2, Ljava/io/File;

    iget-object v11, v0, Lc/t/m/g/j;->i:Ljava/io/File;

    iget-object v12, v0, Lc/t/m/g/j;->k:Ljava/lang/String;

    invoke-direct {v2, v11, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Lc/t/m/g/r2;-><init>(Ljava/io/File;)V

    iput-object v1, v0, Lc/t/m/g/j;->h:Lc/t/m/g/r2;

    .line 97
    iget-object v1, v0, Lc/t/m/g/j;->h:Lc/t/m/g/r2;

    invoke-virtual {v1, v0}, Lc/t/m/g/r2;->a(Lc/t/m/g/s2;)V

    .line 100
    new-instance v1, Ljava/io/File;

    iget-object v2, v0, Lc/t/m/g/j;->i:Ljava/io/File;

    iget-object v11, v0, Lc/t/m/g/j;->j:Ljava/lang/String;

    invoke-direct {v1, v2, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lc/t/m/g/k4;->c(Ljava/io/File;)[B

    move-result-object v1

    .line 102
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v5, "log_fc_wf_bf_create_t_ms"

    invoke-static {v10, v5, v2}, Lc/t/m/g/f5;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    .line 103
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    sub-long v11, v13, v11

    const-wide v15, 0x9a7ec800L

    cmp-long v2, v11, v15

    if-gez v2, :cond_c

    .line 105
    invoke-static {v1}, Lc/t/m/g/b5;->a([B)Z

    move-result v2

    if-nez v2, :cond_c

    .line 107
    iget-object v2, v0, Lc/t/m/g/j;->g:Lc/t/m/g/t0;

    invoke-virtual {v2, v1}, Lc/t/m/g/t0;->a([B)V

    const-string v1, "bf init."

    .line 108
    invoke-static {v9, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 111
    :cond_c
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v10, v5, v1}, Lc/t/m/g/f5;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "bf reset."

    .line 112
    invoke-static {v9, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    :goto_2
    invoke-virtual {v0, v8, v3, v4}, Lc/t/m/g/i3;->a(IJ)Z

    .line 118
    :pswitch_4
    new-instance v1, Ljava/io/File;

    iget-object v2, v0, Lc/t/m/g/j;->i:Ljava/io/File;

    iget-object v5, v0, Lc/t/m/g/j;->j:Ljava/lang/String;

    invoke-direct {v1, v2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object v2, v0, Lc/t/m/g/j;->g:Lc/t/m/g/t0;

    invoke-virtual {v2}, Lc/t/m/g/t0;->a()[B

    move-result-object v2

    invoke-static {v1, v2, v7}, Lc/t/m/g/k4;->a(Ljava/io/File;[BZ)Z

    const/16 v1, 0x68

    .line 119
    invoke-virtual {v0, v1, v3, v4}, Lc/t/m/g/i3;->a(IJ)Z

    :cond_d
    :goto_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x64
        :pswitch_3
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_4
    .end packed-switch
.end method

.method public a(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/wifi/ScanResult;",
            ">;)V"
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/l3;->b()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p1}, Lc/t/m/g/b5;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 4
    :cond_0
    invoke-virtual {p0}, Lc/t/m/g/i3;->d()Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0x66

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 5
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    const-wide/16 v1, 0x0

    .line 6
    invoke-virtual {p0, v0, v1, v2}, Lc/t/m/g/i3;->a(Landroid/os/Message;J)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public a([B)[B
    .locals 2

    const-string v0, "$"

    .line 130
    invoke-static {p1}, Lc/t/m/g/y3;->a([B)[B

    move-result-object p1

    const-string v1, "fc_wf_up"

    .line 131
    invoke-static {v1}, Lc/t/m/g/f4;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 132
    invoke-static {p1, v1}, Lc/t/m/g/f4;->a([BLjava/lang/String;)[B

    move-result-object p1

    .line 133
    invoke-static {p1}, Lc/t/m/g/b5;->a([B)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x2

    .line 134
    invoke-static {p1, v1}, Landroid/util/Base64;->encode([BI)[B

    move-result-object p1

    .line 135
    invoke-static {p1}, Lc/t/m/g/b5;->a([B)Z

    move-result v1

    if-nez v1, :cond_0

    .line 137
    :try_start_0
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p1}, Ljava/lang/String;-><init>([B)V

    .line 138
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "UTF-8"

    .line 139
    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    :cond_0
    const/4 p1, 0x0

    .line 144
    new-array p1, p1, [B

    return-object p1
.end method

.method public final b(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    iget-boolean v0, p0, Lc/t/m/g/j;->e:Z

    if-nez v0, :cond_4

    invoke-static {p1}, Lc/t/m/g/b5;->a(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lc/t/m/g/j;->h:Lc/t/m/g/r2;

    .line 2
    invoke-static {v0}, Lc/t/m/g/b5;->a(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 5
    :cond_0
    iget-object v0, p0, Lc/t/m/g/j;->h:Lc/t/m/g/r2;

    invoke-virtual {v0}, Lc/t/m/g/r2;->b()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    .line 6
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 7
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "wf file len:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiInfoPro"

    invoke-static {v3, v2}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const-wide/32 v2, 0xc800

    cmp-long v4, v0, v2

    if-gtz v4, :cond_3

    .line 10
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x1f4

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "1|"

    .line 11
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 12
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const/16 v3, 0x7c

    .line 13
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 15
    :cond_2
    iget-object v1, p0, Lc/t/m/g/j;->h:Lc/t/m/g/r2;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lc/t/m/g/r2;->a(Ljava/lang/String;)V

    .line 17
    :cond_3
    invoke-interface {p1}, Ljava/util/List;->clear()V

    :cond_4
    :goto_1
    return-void
.end method

.method public c()V
    .locals 3

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/i3;->d()Landroid/os/Handler;

    move-result-object v0

    invoke-static {v0}, Lc/t/m/g/n4;->b(Landroid/os/Handler;)V

    const/16 v0, 0x65

    const-wide/16 v1, 0x0

    .line 2
    invoke-virtual {p0, v0, v1, v2}, Lc/t/m/g/i3;->a(IJ)Z

    return-void
.end method

.method public run()V
    .locals 7

    const-string v0, "WifiInfoPro"

    const-string v1, "upload:"

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 1
    :try_start_0
    iput-boolean v2, p0, Lc/t/m/g/j;->e:Z

    .line 2
    iget-object v2, p0, Lc/t/m/g/j;->h:Lc/t/m/g/r2;

    if-eqz v2, :cond_0

    .line 3
    iget-object v2, p0, Lc/t/m/g/j;->h:Lc/t/m/g/r2;

    invoke-virtual {v2}, Lc/t/m/g/r2;->a()V

    const/4 v2, 0x0

    .line 4
    iput-object v2, p0, Lc/t/m/g/j;->h:Lc/t/m/g/r2;

    .line 6
    :cond_0
    new-instance v2, Ljava/io/File;

    iget-object v4, p0, Lc/t/m/g/j;->i:Ljava/io/File;

    iget-object v5, p0, Lc/t/m/g/j;->k:Ljava/lang/String;

    invoke-direct {v2, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 7
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 8
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 9
    :cond_1
    invoke-static {v2}, Lc/t/m/g/k4;->c(Ljava/io/File;)[B

    move-result-object v1

    .line 10
    invoke-static {v1}, Lc/t/m/g/y3;->a([B)[B

    move-result-object v1

    .line 12
    sget-boolean v4, Lc/t/m/g/l;->k:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v4, :cond_2

    const-string v4, "https://testdatalbs.sparta.html5.qq.com/tr?wf4"

    goto :goto_0

    .line 13
    :cond_2
    :try_start_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lc/t/m/g/d4;->d:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "?wf4"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 15
    :goto_0
    sget-boolean v5, Lc/t/m/g/l;->g:Z

    if-nez v5, :cond_3

    const-string v5, "https:"

    const-string v6, "http:"

    .line 16
    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    .line 19
    :cond_3
    sget-object v5, Lc/t/m/g/l;->n:Lc/t/m/g/v2;

    new-instance v6, Lc/t/m/g/j$a;

    invoke-direct {v6, p0, v2}, Lc/t/m/g/j$a;-><init>(Lc/t/m/g/j;Ljava/io/File;)V

    invoke-interface {v5, v4, v1, v6}, Lc/t/m/g/v2;->a(Ljava/lang/String;[BLc/t/m/g/u2;)Landroid/os/Bundle;

    .line 33
    invoke-virtual {p0}, Lc/t/m/g/l3;->b()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 34
    new-instance v1, Lc/t/m/g/r2;

    new-instance v2, Ljava/io/File;

    iget-object v4, p0, Lc/t/m/g/j;->i:Ljava/io/File;

    iget-object v5, p0, Lc/t/m/g/j;->k:Ljava/lang/String;

    invoke-direct {v2, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Lc/t/m/g/r2;-><init>(Ljava/io/File;)V

    iput-object v1, p0, Lc/t/m/g/j;->h:Lc/t/m/g/r2;

    .line 35
    iget-object v1, p0, Lc/t/m/g/j;->h:Lc/t/m/g/r2;

    invoke-virtual {v1, p0}, Lc/t/m/g/r2;->a(Lc/t/m/g/s2;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 40
    :cond_4
    iput-boolean v3, p0, Lc/t/m/g/j;->e:Z

    return-void

    :catchall_0
    move-exception v1

    :try_start_2
    const-string v2, "upload error."

    .line 41
    invoke-static {v0, v2, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 43
    iput-boolean v3, p0, Lc/t/m/g/j;->e:Z

    return-void

    :catchall_1
    move-exception v0

    iput-boolean v3, p0, Lc/t/m/g/j;->e:Z

    .line 44
    throw v0
.end method
