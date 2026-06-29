.class Lcom/ali/telescope/internal/plugins/systemcompoment/h$c;
.super Landroid/os/Handler;
.source "SystemComponentPlugin.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/systemcompoment/h;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "c"
.end annotation


# instance fields
.field final synthetic a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

.field private a:Lcom/ali/telescope/util/l;

.field private a:Ljava/lang/Thread;


# direct methods
.method public constructor <init>(Lcom/ali/telescope/internal/plugins/systemcompoment/h;Landroid/os/Looper;)V
    .locals 0

    .line 239
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$c;->a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

    .line 240
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 235
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object p1

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$c;->a:Ljava/lang/Thread;

    .line 237
    new-instance p1, Lcom/ali/telescope/util/l;

    invoke-direct {p1}, Lcom/ali/telescope/util/l;-><init>()V

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$c;->a:Lcom/ali/telescope/util/l;

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 7

    .line 245
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/ali/telescope/internal/plugins/systemcompoment/e;

    .line 247
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v1, v3, :cond_1

    .line 248
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$c;->a:Lcom/ali/telescope/util/l;

    invoke-virtual {v1}, Lcom/ali/telescope/util/l;->reset()V

    .line 249
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    .line 250
    iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 251
    iput v2, v1, Landroid/os/Message;->what:I

    .line 253
    iget v0, v0, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->what:I

    sget v2, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->av:I

    if-ne v0, v2, :cond_0

    .line 254
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$c;->a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->a(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)I

    move-result v0

    goto :goto_0

    .line 256
    :cond_0
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$c;->a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->b(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)I

    move-result v0

    .line 258
    :goto_0
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$c;->a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

    invoke-static {v2}, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->a(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)Landroid/os/Handler;

    move-result-object v2

    int-to-long v3, v0

    invoke-virtual {v2, v1, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto/16 :goto_2

    .line 260
    :cond_1
    iget v1, p1, Landroid/os/Message;->what:I

    if-ne v1, v2, :cond_3

    .line 261
    iget v1, v0, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->at:I

    if-ne v1, v3, :cond_2

    goto :goto_2

    .line 264
    :cond_2
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$c;->a:Lcom/ali/telescope/util/l;

    iget-object v4, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$c;->a:Ljava/lang/Thread;

    invoke-static {v4}, Ldalvik/system/VMStack;->getThreadStackTrace(Ljava/lang/Thread;)[Ljava/lang/StackTraceElement;

    move-result-object v4

    invoke-static {}, Lcom/ali/telescope/util/m;->getTime()J

    move-result-wide v5

    invoke-virtual {v1, v4, v5, v6}, Lcom/ali/telescope/util/l;->a([Ljava/lang/StackTraceElement;J)V

    .line 265
    iget v1, v0, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->au:I

    add-int/2addr v1, v3

    iput v1, v0, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->au:I

    .line 266
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    .line 267
    iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 268
    iput v2, v1, Landroid/os/Message;->what:I

    .line 269
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$c;->a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->a(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)Landroid/os/Handler;

    move-result-object v0

    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$c;->a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

    invoke-static {v2}, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->c(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_2

    .line 271
    :cond_3
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v4, 0x3

    if-ne v1, v4, :cond_6

    .line 272
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$c;->a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

    invoke-static {v1}, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->a(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 273
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$c;->a:Lcom/ali/telescope/util/l;

    invoke-virtual {v1}, Lcom/ali/telescope/util/l;->b()Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 275
    iput-object v1, v0, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->c:Lorg/json/JSONObject;

    .line 277
    :cond_4
    iget-wide v1, v0, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->U:J

    iget-wide v4, v0, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->T:J

    sub-long/2addr v1, v4

    .line 278
    iget v4, v0, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->what:I

    sget v5, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->av:I

    if-ne v4, v5, :cond_5

    iget-object v4, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$c;->a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

    invoke-static {v4}, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->a(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)I

    move-result v4

    goto :goto_1

    :cond_5
    iget-object v4, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$c;->a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

    invoke-static {v4}, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->b(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)I

    move-result v4

    :goto_1
    int-to-long v4, v4

    cmp-long v6, v1, v4

    if-lez v6, :cond_6

    .line 280
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    .line 281
    iput v3, v1, Landroid/os/Message;->what:I

    .line 282
    iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 283
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$c;->a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->b(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 286
    :cond_6
    :goto_2
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    return-void
.end method
