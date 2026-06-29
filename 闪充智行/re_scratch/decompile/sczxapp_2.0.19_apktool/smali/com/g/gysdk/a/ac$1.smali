.class Lcom/g/gysdk/a/ac$1;
.super Landroid/net/ConnectivityManager$NetworkCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/ac;->a(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic b:Lcom/g/gysdk/a/ac;


# direct methods
.method constructor <init>(Lcom/g/gysdk/a/ac;J)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/ac$1;->b:Lcom/g/gysdk/a/ac;

    iput-wide p2, p0, Lcom/g/gysdk/a/ac$1;->a:J

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAvailable(Landroid/net/Network;)V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/a/ac$1;->b:Lcom/g/gysdk/a/ac;

    invoke-static {v0, p1}, Lcom/g/gysdk/a/ac;->a(Lcom/g/gysdk/a/ac;Landroid/net/Network;)Landroid/net/Network;

    iget-object p1, p0, Lcom/g/gysdk/a/ac$1;->b:Lcom/g/gysdk/a/ac;

    const/4 v0, 0x2

    invoke-static {p1, v0}, Lcom/g/gysdk/a/ac;->a(Lcom/g/gysdk/a/ac;I)I

    iget-object p1, p0, Lcom/g/gysdk/a/ac$1;->b:Lcom/g/gysdk/a/ac;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/g/gysdk/a/ac$1;->a:J

    sub-long/2addr v0, v2

    invoke-static {p1, v0, v1}, Lcom/g/gysdk/a/ac;->a(Lcom/g/gysdk/a/ac;J)J

    invoke-static {}, Lcom/g/gysdk/a/ab;->b()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .locals 1

    iget-object p1, p0, Lcom/g/gysdk/a/ac$1;->b:Lcom/g/gysdk/a/ac;

    const/4 v0, 0x3

    invoke-static {p1, v0}, Lcom/g/gysdk/a/ac;->a(Lcom/g/gysdk/a/ac;I)I

    return-void
.end method

.method public onUnavailable()V
    .locals 2

    iget-object v0, p0, Lcom/g/gysdk/a/ac$1;->b:Lcom/g/gysdk/a/ac;

    const/4 v1, 0x3

    invoke-static {v0, v1}, Lcom/g/gysdk/a/ac;->a(Lcom/g/gysdk/a/ac;I)I

    return-void
.end method
