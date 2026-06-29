.class Lcom/ali/telescope/internal/plugins/systemcompoment/h$b;
.super Landroid/os/Handler;
.source "SystemComponentPlugin.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/systemcompoment/h;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;


# direct methods
.method public constructor <init>(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)V
    .locals 0

    .line 294
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$b;->a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

    .line 295
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 11

    .line 300
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 301
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 302
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/ali/telescope/internal/plugins/systemcompoment/e;

    .line 303
    new-instance v0, Lcom/ali/telescope/internal/plugins/systemcompoment/i;

    iget-wide v3, p1, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->T:J

    iget-object v5, p1, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->className:Ljava/lang/String;

    iget v6, p1, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->what:I

    iget-wide v7, p1, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->U:J

    iget-wide v9, p1, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->T:J

    sub-long/2addr v7, v9

    long-to-int v7, v7

    iget-object v8, p1, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->c:Lorg/json/JSONObject;

    iget v9, p1, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->au:I

    move-object v2, v0

    invoke-direct/range {v2 .. v9}, Lcom/ali/telescope/internal/plugins/systemcompoment/i;-><init>(JLjava/lang/String;IILorg/json/JSONObject;I)V

    .line 305
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$b;->a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

    invoke-static {p1}, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->a(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)Lcom/ali/telescope/base/plugin/ITelescopeContext;

    move-result-object p1

    invoke-interface {p1}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->getBeanReport()Lcom/ali/telescope/base/report/IBeanReport;

    move-result-object p1

    invoke-interface {p1, v0}, Lcom/ali/telescope/base/report/IBeanReport;->send(Lcom/ali/telescope/base/report/IReportBean;)V

    .line 306
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$b;->a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

    invoke-static {p1}, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->c(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 307
    invoke-virtual {v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/i;->a()Lorg/json/JSONObject;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 308
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    const-string p1, "SystemComponent"

    invoke-static {p1, v0}, Lcom/ali/telescope/util/TelescopeLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
