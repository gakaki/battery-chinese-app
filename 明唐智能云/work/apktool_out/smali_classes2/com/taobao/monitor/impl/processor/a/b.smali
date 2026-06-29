.class public Lcom/taobao/monitor/impl/processor/a/b;
.super Lcom/taobao/monitor/impl/processor/a;
.source "WeexProcessor.java"

# interfaces
.implements Lcom/taobao/monitor/impl/data/h;
.implements Lcom/taobao/monitor/impl/trace/d$a;
.implements Lcom/taobao/monitor/impl/trace/e$a;
.implements Lcom/taobao/monitor/impl/trace/f$a;
.implements Lcom/taobao/monitor/impl/trace/i$a;
.implements Lcom/taobao/monitor/impl/trace/m$a;
.implements Lcom/taobao/monitor/impl/trace/n$a;
.implements Lcom/taobao/monitor/performance/IWXApmAdapter;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/taobao/monitor/impl/processor/a;",
        "Lcom/taobao/monitor/impl/data/h<",
        "Landroid/app/Activity;",
        ">;",
        "Lcom/taobao/monitor/impl/trace/d$a;",
        "Lcom/taobao/monitor/impl/trace/e$a;",
        "Lcom/taobao/monitor/impl/trace/f$a;",
        "Lcom/taobao/monitor/impl/trace/i$a;",
        "Lcom/taobao/monitor/impl/trace/m$a;",
        "Lcom/taobao/monitor/impl/trace/n$a;",
        "Lcom/taobao/monitor/performance/IWXApmAdapter;"
    }
.end annotation


# instance fields
.field private a:Lcom/taobao/monitor/impl/trace/IDispatcher;

.field private a:Lcom/taobao/monitor/procedure/IProcedure;

.field private b:Lcom/taobao/monitor/impl/trace/IDispatcher;

.field private b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private c:I

.field private c:Lcom/taobao/monitor/impl/trace/IDispatcher;

.field private d:Lcom/taobao/monitor/impl/trace/IDispatcher;

.field private d:Z

.field private f:J

.field private f:Lcom/taobao/monitor/impl/trace/IDispatcher;

.field private i:Lcom/taobao/monitor/impl/trace/IDispatcher;

.field private l:I

.field private n:I

.field private o:I

.field private p:I

.field private q:I

.field private q:Z

.field private r:I

.field private r:Z

.field private s:I

.field private s:Z

.field private t:I

.field private t:Z

.field private final type:Ljava/lang/String;

.field private u:I


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    .line 76
    invoke-direct {p0, v0}, Lcom/taobao/monitor/impl/processor/a;-><init>(Z)V

    .line 51
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/taobao/monitor/impl/processor/a/b;->b:Ljava/util/List;

    .line 52
    iput v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->c:I

    .line 53
    iput v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->l:I

    const/4 v1, 0x1

    .line 55
    iput-boolean v1, p0, Lcom/taobao/monitor/impl/processor/a/b;->q:Z

    .line 69
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->d:Z

    .line 281
    iput-boolean v1, p0, Lcom/taobao/monitor/impl/processor/a/b;->t:Z

    .line 297
    iput-boolean v1, p0, Lcom/taobao/monitor/impl/processor/a/b;->s:Z

    .line 318
    iput-boolean v1, p0, Lcom/taobao/monitor/impl/processor/a/b;->r:Z

    .line 77
    iput-object p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->type:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a(Landroid/app/Activity;FJ)V
    .locals 1

    .line 332
    iget-boolean p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->q:Z

    if-eqz p1, :cond_0

    .line 333
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    const-string v0, "onRenderPercent"

    invoke-interface {p1, v0, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 334
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "drawPercentTime"

    invoke-interface {p1, p3, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    :cond_0
    return-void
.end method

.method public a(Landroid/app/Activity;IIJ)V
    .locals 2

    .line 301
    iget-boolean p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->s:Z

    if-nez p1, :cond_0

    return-void

    .line 305
    :cond_0
    iget-boolean p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->q:Z

    if-eqz p1, :cond_1

    const/4 p1, 0x2

    if-ne p2, p1, :cond_1

    .line 309
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->f:J

    sub-long v0, p4, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string v0, "interactiveDuration"

    invoke-interface {p1, v0, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 310
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->f:J

    sub-long v0, p4, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string v0, "loadDuration"

    invoke-interface {p1, v0, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 311
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string p3, "usableChangeType"

    invoke-interface {p1, p3, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 312
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p2, "interactiveTime"

    invoke-interface {p1, p2, p4, p5}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    const/4 p1, 0x0

    .line 313
    iput-boolean p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->s:Z

    :cond_1
    return-void
.end method

.method public a(Landroid/app/Activity;IJ)V
    .locals 2

    .line 285
    iget-boolean p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->t:Z

    if-nez p1, :cond_0

    return-void

    .line 288
    :cond_0
    iget-boolean p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->q:Z

    if-eqz p1, :cond_1

    const/4 p1, 0x2

    if-ne p2, p1, :cond_1

    .line 291
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->f:J

    sub-long v0, p3, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string v0, "displayDuration"

    invoke-interface {p1, v0, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 292
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p2, "displayedTime"

    invoke-interface {p1, p2, p3, p4}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    const/4 p1, 0x0

    .line 293
    iput-boolean p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->t:Z

    :cond_1
    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;FJ)V
    .locals 0

    .line 31
    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/taobao/monitor/impl/processor/a/b;->a(Landroid/app/Activity;FJ)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;IIJ)V
    .locals 0

    .line 31
    check-cast p1, Landroid/app/Activity;

    invoke-virtual/range {p0 .. p5}, Lcom/taobao/monitor/impl/processor/a/b;->a(Landroid/app/Activity;IIJ)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;IJ)V
    .locals 0

    .line 31
    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/taobao/monitor/impl/processor/a/b;->a(Landroid/app/Activity;IJ)V

    return-void
.end method

.method public synthetic a(Ljava/lang/Object;J)V
    .locals 0

    .line 31
    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p0, p1, p2, p3}, Lcom/taobao/monitor/impl/processor/a/b;->f(Landroid/app/Activity;J)V

    return-void
.end method

.method public addBiz(Ljava/lang/String;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 180
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-interface {v0, p1, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addBiz(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method public addBizAbTest(Ljava/lang/String;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 185
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-interface {v0, p1, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addBizAbTest(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method public addBizStage(Ljava/lang/String;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 190
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-interface {v0, p1, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addBizStage(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method public addProperty(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 170
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-interface {v0, p1, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method public addStatistic(Ljava/lang/String;D)V
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method public b(I)V
    .locals 2

    .line 213
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0xc8

    if-ge v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->q:Z

    if-eqz v0, :cond_0

    .line 214
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->b:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public c(I)V
    .locals 1

    .line 220
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->q:Z

    if-eqz v0, :cond_0

    .line 221
    iget v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->c:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->c:I

    :cond_0
    return-void
.end method

.method public c(IJ)V
    .locals 2

    const-string v0, "timestamp"

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    .line 233
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 234
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 235
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "foreground2Background"

    invoke-interface {p2, p3, p1}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 237
    invoke-static {}, Lcom/taobao/monitor/impl/common/Global;->instance()Lcom/taobao/monitor/impl/common/Global;

    move-result-object p1

    invoke-virtual {p1}, Lcom/taobao/monitor/impl/common/Global;->handler()Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/taobao/monitor/impl/processor/a/b$1;

    invoke-direct {p2, p0}, Lcom/taobao/monitor/impl/processor/a/b$1;-><init>(Lcom/taobao/monitor/impl/processor/a/b;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 245
    :cond_0
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 246
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 247
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "background2Foreground"

    invoke-interface {p2, p3, p1}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    :goto_0
    return-void
.end method

.method public d(I)V
    .locals 2

    .line 253
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->q:Z

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 255
    iget p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->n:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->n:I

    goto :goto_0

    :cond_0
    if-ne p1, v0, :cond_1

    .line 257
    iget p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->o:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->o:I

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    if-ne p1, v1, :cond_2

    .line 259
    iget p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->p:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->p:I

    goto :goto_0

    :cond_2
    const/4 v1, 0x3

    if-ne p1, v1, :cond_3

    .line 261
    iget p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->q:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->q:I

    :cond_3
    :goto_0
    return-void
.end method

.method public e(I)V
    .locals 2

    .line 268
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->q:Z

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 270
    iget p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->r:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->r:I

    goto :goto_0

    :cond_0
    if-ne p1, v0, :cond_1

    .line 272
    iget p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->s:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->s:I

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    if-ne p1, v1, :cond_2

    .line 274
    iget p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->t:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->t:I

    goto :goto_0

    :cond_2
    const/4 v1, 0x3

    if-ne p1, v1, :cond_3

    .line 276
    iget p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->u:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->u:I

    :cond_3
    :goto_0
    return-void
.end method

.method public f(Landroid/app/Activity;J)V
    .locals 2

    .line 322
    iget-boolean p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->r:Z

    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->q:Z

    if-eqz p1, :cond_0

    .line 324
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->f:J

    sub-long v0, p2, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "pageInitDuration"

    invoke-interface {p1, v1, v0}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 325
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v0, "renderStartTime"

    invoke-interface {p1, v0, p2, p3}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    const/4 p1, 0x0

    .line 326
    iput-boolean p1, p0, Lcom/taobao/monitor/impl/processor/a/b;->r:Z

    :cond_0
    return-void
.end method

.method public gc()V
    .locals 1

    .line 227
    iget v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->l:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->l:I

    return-void
.end method

.method protected n()V
    .locals 4

    .line 86
    invoke-super {p0}, Lcom/taobao/monitor/impl/processor/a;->n()V

    .line 87
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->f:J

    .line 88
    new-instance v0, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    invoke-direct {v0}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;-><init>()V

    const/4 v1, 0x1

    .line 89
    invoke-virtual {v0, v1}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setIndependent(Z)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v0

    .line 90
    invoke-virtual {v0, v1}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setUpload(Z)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v0

    .line 91
    invoke-virtual {v0, v1}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setParentNeedStats(Z)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v0

    sget-object v1, Lcom/taobao/monitor/procedure/ProcedureManagerProxy;->PROXY:Lcom/taobao/monitor/procedure/ProcedureManagerProxy;

    .line 92
    invoke-virtual {v1}, Lcom/taobao/monitor/procedure/ProcedureManagerProxy;->getCurrentActivityProcedure()Lcom/taobao/monitor/procedure/IProcedure;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setParent(Lcom/taobao/monitor/procedure/IProcedure;)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v0

    .line 93
    invoke-virtual {v0}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->build()Lcom/taobao/monitor/procedure/ProcedureConfig;

    move-result-object v0

    .line 95
    sget-object v1, Lcom/taobao/monitor/procedure/ProcedureFactoryProxy;->PROXY:Lcom/taobao/monitor/procedure/ProcedureFactoryProxy;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/taobao/monitor/impl/processor/a/b;->type:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/taobao/monitor/impl/util/TopicUtils;->getFullTopic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/taobao/monitor/procedure/ProcedureFactoryProxy;->createProcedure(Ljava/lang/String;Lcom/taobao/monitor/procedure/ProcedureConfig;)Lcom/taobao/monitor/procedure/IProcedure;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    .line 96
    invoke-interface {v0}, Lcom/taobao/monitor/procedure/IProcedure;->begin()Lcom/taobao/monitor/procedure/IProcedure;

    .line 98
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    const-string v3, "procedureStartTime"

    invoke-interface {v0, v3, v1, v2}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    const-string v0, "ACTIVITY_EVENT_DISPATCHER"

    .line 100
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/a/b;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "APPLICATION_LOW_MEMORY_DISPATCHER"

    .line 101
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/a/b;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->b:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "ACTIVITY_FPS_DISPATCHER"

    .line 102
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/a/b;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->c:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "APPLICATION_GC_DISPATCHER"

    .line 103
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/a/b;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->d:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "APPLICATION_BACKGROUND_CHANGED_DISPATCHER"

    .line 104
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/a/b;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->f:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "ACTIVITY_USABLE_VISIBLE_DISPATCHER"

    .line 105
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/a/b;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->i:Lcom/taobao/monitor/impl/trace/IDispatcher;

    .line 107
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->d:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 108
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->b:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 109
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 110
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->c:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 111
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->f:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 112
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->i:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    return-void
.end method

.method protected o()V
    .locals 4

    .line 117
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->d:Z

    if-nez v0, :cond_0

    .line 118
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    const-string v3, "procedureEndTime"

    invoke-interface {v0, v3, v1, v2}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 119
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/a/b;->l:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "gcCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 120
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/a/b;->b:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "fps"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 121
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/a/b;->c:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "jankCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 123
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/a/b;->n:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "imgLoadCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 124
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/a/b;->o:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "imgLoadSuccessCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 125
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/a/b;->p:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "imgLoadFailCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 126
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/a/b;->q:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "imgLoadCancelCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 127
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/a/b;->r:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "networkRequestCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 128
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/a/b;->s:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "networkRequestSuccessCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 129
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/a/b;->t:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "networkRequestFailCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 130
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/a/b;->u:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "networkRequestCancelCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 132
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->b:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 133
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 134
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->c:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 135
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->d:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 136
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->f:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 137
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->i:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 138
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-interface {v0}, Lcom/taobao/monitor/procedure/IProcedure;->end()Lcom/taobao/monitor/procedure/IProcedure;

    .line 140
    invoke-super {p0}, Lcom/taobao/monitor/impl/processor/a;->o()V

    :cond_0
    const/4 v0, 0x1

    .line 142
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->d:Z

    return-void
.end method

.method public onEnd()V
    .locals 0

    .line 153
    invoke-virtual {p0}, Lcom/taobao/monitor/impl/processor/a/b;->o()V

    return-void
.end method

.method public onEvent(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 158
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 159
    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-interface {p2, p1, v0}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method public onLowMemory()V
    .locals 3

    .line 206
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 207
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "timestamp"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 208
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v2, "onLowMemory"

    invoke-interface {v1, v2, v0}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method public onStage(Ljava/lang/String;J)V
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-interface {v0, p1, p2, p3}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method public onStart()V
    .locals 1

    const/4 v0, 0x1

    .line 195
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->q:Z

    return-void
.end method

.method public onStart(Ljava/lang/String;)V
    .locals 2

    .line 147
    invoke-virtual {p0}, Lcom/taobao/monitor/impl/processor/a/b;->n()V

    .line 148
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v1, "instanceId"

    invoke-interface {v0, v1, p1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method public onStop()V
    .locals 1

    const/4 v0, 0x0

    .line 200
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/processor/a/b;->q:Z

    return-void
.end method
