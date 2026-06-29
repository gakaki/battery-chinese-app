.class Lcom/taobao/accs/net/o;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:I

.field final synthetic b:I

.field final synthetic c:[B

.field final synthetic d:Lanet/channel/session/TnetSpdySession;

.field final synthetic e:Lcom/taobao/accs/net/j;


# direct methods
.method constructor <init>(Lcom/taobao/accs/net/j;II[BLanet/channel/session/TnetSpdySession;)V
    .locals 0

    .line 353
    iput-object p1, p0, Lcom/taobao/accs/net/o;->e:Lcom/taobao/accs/net/j;

    iput p2, p0, Lcom/taobao/accs/net/o;->a:I

    iput p3, p0, Lcom/taobao/accs/net/o;->b:I

    iput-object p4, p0, Lcom/taobao/accs/net/o;->c:[B

    iput-object p5, p0, Lcom/taobao/accs/net/o;->d:Lanet/channel/session/TnetSpdySession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 356
    iget-object v0, p0, Lcom/taobao/accs/net/o;->e:Lcom/taobao/accs/net/j;

    invoke-static {v0}, Lcom/taobao/accs/net/j;->a(Lcom/taobao/accs/net/j;)Lcom/alibaba/sdk/android/logger/ILog;

    move-result-object v0

    const/4 v1, 0x5

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "onDataReceive"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v3, 0x1

    const-string v4, "type"

    aput-object v4, v1, v3

    iget v3, p0, Lcom/taobao/accs/net/o;->a:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x2

    aput-object v3, v1, v4

    const/4 v3, 0x3

    const-string v4, "dataId"

    aput-object v4, v1, v3

    iget v3, p0, Lcom/taobao/accs/net/o;->b:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x4

    aput-object v3, v1, v4

    invoke-interface {v0, v1}, Lcom/alibaba/sdk/android/logger/ILog;->i([Ljava/lang/Object;)V

    .line 357
    invoke-static {}, Lcom/taobao/accs/AccsState;->getInstance()Lcom/taobao/accs/AccsState;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/accs/net/o;->e:Lcom/taobao/accs/net/j;

    iget-object v1, v1, Lcom/taobao/accs/net/j;->m:Ljava/lang/String;

    iget v3, p0, Lcom/taobao/accs/net/o;->b:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "lmrt"

    invoke-virtual {v0, v1, v4, v3}, Lcom/taobao/accs/AccsState;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 358
    iget v0, p0, Lcom/taobao/accs/net/o;->a:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_1

    .line 360
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 361
    iget-object v3, p0, Lcom/taobao/accs/net/o;->e:Lcom/taobao/accs/net/j;

    iget-object v3, v3, Lcom/taobao/accs/net/j;->e:Lcom/taobao/accs/data/d;

    iget-object v4, p0, Lcom/taobao/accs/net/o;->c:[B

    iget-object v5, p0, Lcom/taobao/accs/net/o;->d:Lanet/channel/session/TnetSpdySession;

    invoke-virtual {v5}, Lanet/channel/session/TnetSpdySession;->getHost()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/taobao/accs/data/d;->a([BLjava/lang/String;)V

    .line 362
    iget-object v3, p0, Lcom/taobao/accs/net/o;->e:Lcom/taobao/accs/net/j;

    iget-object v3, v3, Lcom/taobao/accs/net/j;->e:Lcom/taobao/accs/data/d;

    invoke-virtual {v3}, Lcom/taobao/accs/data/d;->g()Lcom/taobao/accs/ut/a/d;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 364
    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lcom/taobao/accs/ut/a/d;->c:Ljava/lang/String;

    .line 365
    iget-object v0, p0, Lcom/taobao/accs/net/o;->e:Lcom/taobao/accs/net/j;

    iget v0, v0, Lcom/taobao/accs/net/j;->c:I

    if-nez v0, :cond_0

    const-string v0, "service"

    goto :goto_0

    :cond_0
    const-string v0, "inapp"

    :goto_0
    iput-object v0, v3, Lcom/taobao/accs/ut/a/d;->g:Ljava/lang/String;

    .line 366
    invoke-virtual {v3}, Lcom/taobao/accs/ut/a/d;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 369
    iget-object v1, p0, Lcom/taobao/accs/net/o;->e:Lcom/taobao/accs/net/j;

    invoke-static {v1}, Lcom/taobao/accs/net/j;->a(Lcom/taobao/accs/net/j;)Lcom/alibaba/sdk/android/logger/ILog;

    move-result-object v1

    invoke-interface {v1, v2, v0}, Lcom/alibaba/sdk/android/logger/ILog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 370
    invoke-static {}, Lcom/taobao/accs/utl/UTMini;->getInstance()Lcom/taobao/accs/utl/UTMini;

    move-result-object v1

    const v2, 0x101d1

    invoke-static {v0}, Lcom/taobao/accs/utl/UtilityImpl;->a(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "DATA_RECEIVE"

    invoke-virtual {v1, v2, v3, v0}, Lcom/taobao/accs/utl/UTMini;->commitEvent(ILjava/lang/String;Ljava/lang/Object;)V

    goto :goto_1

    .line 373
    :cond_1
    iget-object v0, p0, Lcom/taobao/accs/net/o;->e:Lcom/taobao/accs/net/j;

    invoke-static {v0}, Lcom/taobao/accs/net/j;->a(Lcom/taobao/accs/net/j;)Lcom/alibaba/sdk/android/logger/ILog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "drop frame len:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/taobao/accs/net/o;->c:[B

    array-length v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " frameType"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/taobao/accs/net/o;->a:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/alibaba/sdk/android/logger/ILog;->e(Ljava/lang/String;)V

    :cond_2
    :goto_1
    return-void
.end method
