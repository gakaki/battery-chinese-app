.class Lcom/ali/telescope/internal/plugins/systemcompoment/h$a;
.super Landroid/os/Handler;
.source "SystemComponentPlugin.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/systemcompoment/h;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;


# direct methods
.method public constructor <init>(Lcom/ali/telescope/internal/plugins/systemcompoment/h;Landroid/os/Looper;)V
    .locals 0

    .line 188
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$a;->a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

    .line 189
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 7

    .line 194
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 195
    iget v0, p1, Landroid/os/Message;->what:I

    .line 196
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/ali/telescope/internal/plugins/systemcompoment/e;

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 198
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$a;->a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->b(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 199
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 200
    iput v1, v0, Landroid/os/Message;->what:I

    .line 201
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 202
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$a;->a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

    invoke-static {p1}, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->a(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto/16 :goto_2

    :cond_0
    const/4 v2, 0x2

    if-ne v0, v2, :cond_4

    .line 206
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$a;->a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->b(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 207
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/4 v2, 0x3

    .line 208
    iput v2, v0, Landroid/os/Message;->what:I

    .line 209
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 210
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$a;->a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

    invoke-static {v2}, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->a(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_1

    .line 213
    :cond_1
    iget-wide v2, p1, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->U:J

    iget-wide v4, p1, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->T:J

    sub-long/2addr v2, v4

    .line 214
    iget v0, p1, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->what:I

    sget v4, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->av:I

    if-ne v0, v4, :cond_2

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$a;->a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->a(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)I

    move-result v0

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$a;->a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->b(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)I

    move-result v0

    :goto_0
    int-to-long v4, v0

    cmp-long v0, v2, v4

    if-lez v0, :cond_3

    .line 216
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 217
    iput v1, v0, Landroid/os/Message;->what:I

    .line 218
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 219
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$a;->a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

    invoke-static {v2}, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->b(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 222
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$a;->a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->c(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)Z

    move-result v0

    if-eqz v0, :cond_4

    new-array v0, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 223
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "msg.what : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->what:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " <"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->what:I

    invoke-static {v3}, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->a(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "> className: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p1, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->className:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " time cost: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p1, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->U:J

    iget-wide v5, p1, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->T:J

    sub-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    const-string p1, ""

    invoke-static {p1, v0}, Lcom/ali/telescope/util/TelescopeLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4
    :goto_2
    return-void
.end method
