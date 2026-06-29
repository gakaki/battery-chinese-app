.class public Lcom/taobao/monitor/impl/processor/pageload/c;
.super Lcom/taobao/monitor/impl/processor/a;
.source "PageLoadProcessor.java"

# interfaces
.implements Lcom/taobao/monitor/impl/data/h;
.implements Lcom/taobao/monitor/impl/processor/pageload/e$a;
.implements Lcom/taobao/monitor/impl/trace/b$a;
.implements Lcom/taobao/monitor/impl/trace/d$a;
.implements Lcom/taobao/monitor/impl/trace/e$a;
.implements Lcom/taobao/monitor/impl/trace/f$a;
.implements Lcom/taobao/monitor/impl/trace/i$a;
.implements Lcom/taobao/monitor/impl/trace/k;
.implements Lcom/taobao/monitor/impl/trace/m$a;
.implements Lcom/taobao/monitor/impl/trace/n$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/taobao/monitor/impl/processor/a;",
        "Lcom/taobao/monitor/impl/data/h<",
        "Landroid/app/Activity;",
        ">;",
        "Lcom/taobao/monitor/impl/processor/pageload/e$a;",
        "Lcom/taobao/monitor/impl/trace/b$a;",
        "Lcom/taobao/monitor/impl/trace/d$a;",
        "Lcom/taobao/monitor/impl/trace/e$a;",
        "Lcom/taobao/monitor/impl/trace/f$a;",
        "Lcom/taobao/monitor/impl/trace/i$a;",
        "Lcom/taobao/monitor/impl/trace/k;",
        "Lcom/taobao/monitor/impl/trace/m$a;",
        "Lcom/taobao/monitor/impl/trace/n$a;"
    }
.end annotation


# static fields
.field private static d:Ljava/util/List; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static g:Ljava/lang/String; = ""


# instance fields
.field private a:Lcom/ali/ha/fulltrace/event/FPSEvent;

.field private a:Lcom/taobao/monitor/impl/trace/IDispatcher;

.field private a:Lcom/taobao/monitor/procedure/IProcedure;

.field private b:Lcom/taobao/monitor/impl/trace/IDispatcher;

.field private b:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private b:[J

.field private c:I

.field private c:Lcom/taobao/monitor/impl/trace/IDispatcher;

.field private c:[J

.field private d:Landroid/app/Activity;

.field private d:Lcom/taobao/monitor/impl/trace/IDispatcher;

.field private e:Lcom/taobao/monitor/impl/trace/IDispatcher;

.field private f:J

.field private f:Lcom/taobao/monitor/impl/trace/IDispatcher;

.field private g:J

.field private g:Lcom/taobao/monitor/impl/trace/IDispatcher;

.field private h:J

.field private h:Lcom/taobao/monitor/impl/trace/IDispatcher;

.field private i:Z

.field private l:I

.field private m:I

.field private n:I

.field private o:I

.field private o:Z

.field private p:I

.field private p:Z

.field private pageName:Ljava/lang/String;

.field private q:I

.field private q:Z

.field private r:I

.field private r:Z

.field private s:I

.field private s:Z

.field private t:I

.field private t:Z

.field private u:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 72
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    sput-object v0, Lcom/taobao/monitor/impl/processor/pageload/c;->d:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x0

    .line 114
    invoke-direct {p0, v0}, Lcom/taobao/monitor/impl/processor/a;-><init>(Z)V

    const/4 v1, 0x0

    .line 66
    iput-object v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->d:Landroid/app/Activity;

    const-wide/16 v1, -0x1

    .line 84
    iput-wide v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->g:J

    const-wide/16 v1, 0x0

    .line 85
    iput-wide v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->h:J

    const/4 v1, 0x2

    new-array v1, v1, [J

    .line 88
    iput-object v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->b:[J

    const/4 v1, 0x1

    .line 89
    iput-boolean v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->p:Z

    .line 90
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->b:Ljava/util/List;

    .line 91
    iput v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->c:I

    .line 92
    iput v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->l:I

    .line 106
    new-instance v2, Lcom/ali/ha/fulltrace/event/FPSEvent;

    invoke-direct {v2}, Lcom/ali/ha/fulltrace/event/FPSEvent;-><init>()V

    iput-object v2, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/ali/ha/fulltrace/event/FPSEvent;

    .line 107
    iput v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->m:I

    .line 109
    iput-boolean v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->q:Z

    .line 111
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->b:Ljava/util/HashMap;

    .line 311
    iput-boolean v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->o:Z

    .line 336
    iput-boolean v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->r:Z

    .line 358
    iput-boolean v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->s:Z

    .line 399
    iput-boolean v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->t:Z

    .line 419
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->i:Z

    return-void
.end method

.method private b(Landroid/app/Activity;)V
    .locals 3

    .line 184
    invoke-static {p1}, Lcom/taobao/monitor/impl/util/a;->b(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->pageName:Ljava/lang/String;

    .line 185
    sget-object v0, Lcom/taobao/monitor/impl/processor/pageload/c;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0xa

    if-ge v0, v1, :cond_0

    .line 186
    sget-object v0, Lcom/taobao/monitor/impl/processor/pageload/c;->d:Ljava/util/List;

    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->pageName:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 188
    :cond_0
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->pageName:Ljava/lang/String;

    const-string v2, "pageName"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 189
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {p1}, Lcom/taobao/monitor/impl/util/a;->a(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fullPageName"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 190
    sget-object v0, Lcom/taobao/monitor/impl/processor/pageload/c;->g:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 191
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-object v1, Lcom/taobao/monitor/impl/processor/pageload/c;->g:Ljava/lang/String;

    const-string v2, "fromPageName"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 193
    :cond_1
    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 195
    invoke-virtual {v0}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object v0

    .line 196
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 197
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v2, "schemaUrl"

    invoke-interface {v1, v2, v0}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 201
    :cond_2
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-boolean v1, Lcom/taobao/monitor/impl/data/GlobalStats;->isFirstLaunch:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "isFirstLaunch"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 202
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-object v1, Lcom/taobao/monitor/impl/data/GlobalStats;->activityStatusManager:Lcom/taobao/monitor/impl/data/GlobalStats$a;

    invoke-static {p1}, Lcom/taobao/monitor/impl/util/a;->a(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/taobao/monitor/impl/data/GlobalStats$a;->a(Ljava/lang/String;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v1, "isFirstLoad"

    invoke-interface {v0, v1, p1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 203
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-wide v0, Lcom/taobao/monitor/impl/data/GlobalStats;->jumpTime:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "jumpTime"

    invoke-interface {p1, v1, v0}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    const-wide/16 v0, -0x1

    .line 204
    sput-wide v0, Lcom/taobao/monitor/impl/data/GlobalStats;->jumpTime:J

    .line 206
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-wide v0, Lcom/taobao/monitor/impl/data/GlobalStats;->lastValidTime:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "lastValidTime"

    invoke-interface {p1, v1, v0}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 207
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-object v0, Lcom/taobao/monitor/impl/processor/pageload/c;->d:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "lastValidLinksPage"

    invoke-interface {p1, v1, v0}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 208
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-object v0, Lcom/taobao/monitor/impl/data/GlobalStats;->lastValidPage:Ljava/lang/String;

    const-string v1, "lastValidPage"

    invoke-interface {p1, v1, v0}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 211
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v0, "loadType"

    const-string v1, "push"

    invoke-interface {p1, v0, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method private p()V
    .locals 4

    .line 155
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    const-string v3, "procedureStartTime"

    invoke-interface {v0, v3, v1, v2}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 156
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "errorCode"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 157
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-object v1, Lcom/taobao/monitor/impl/data/GlobalStats;->installType:Ljava/lang/String;

    const-string v2, "installType"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 158
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v1, "leaveType"

    const-string v2, "other"

    invoke-interface {v0, v1, v2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method


# virtual methods
.method public a(Landroid/app/Activity;FJ)V
    .locals 1

    .line 352
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->d:Landroid/app/Activity;

    if-ne p1, v0, :cond_0

    .line 353
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    const-string v0, "onRenderPercent"

    invoke-interface {p1, v0, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 354
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "drawPercentTime"

    invoke-interface {p1, p3, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    :cond_0
    return-void
.end method

.method public a(Landroid/app/Activity;IIJ)V
    .locals 2

    .line 362
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->s:Z

    if-nez v0, :cond_0

    return-void

    .line 366
    :cond_0
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->d:Landroid/app/Activity;

    if-ne p1, v0, :cond_2

    const/4 p1, 0x2

    if-ne p2, p1, :cond_2

    .line 370
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->f:J

    sub-long v0, p4, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string v0, "interactiveDuration"

    invoke-interface {p1, v0, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 371
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->f:J

    sub-long v0, p4, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string v0, "loadDuration"

    invoke-interface {p1, v0, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 372
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string p3, "usableChangeType"

    invoke-interface {p1, p3, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 374
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p2, "interactiveTime"

    invoke-interface {p1, p2, p4, p5}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 377
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    const-string v0, "errorCode"

    invoke-interface {p1, v0, p3}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 378
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-object p3, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->b:[J

    aget-wide v0, p3, p2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    const-string v0, "totalRx"

    invoke-interface {p1, v0, p3}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 379
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-object p3, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->b:[J

    const/4 v0, 0x1

    aget-wide v0, p3, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    const-string v0, "totalTx"

    invoke-interface {p1, v0, p3}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 381
    iput-boolean p2, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->s:Z

    .line 383
    new-instance p1, Lcom/ali/ha/fulltrace/event/UsableEvent;

    invoke-direct {p1}, Lcom/ali/ha/fulltrace/event/UsableEvent;-><init>()V

    .line 384
    iget-wide v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->f:J

    sub-long/2addr p4, v0

    long-to-float p3, p4

    iput p3, p1, Lcom/ali/ha/fulltrace/event/UsableEvent;->duration:F

    .line 385
    invoke-static {}, Lcom/ali/ha/fulltrace/dump/DumpManager;->getInstance()Lcom/ali/ha/fulltrace/dump/DumpManager;

    move-result-object p3

    invoke-virtual {p3, p1}, Lcom/ali/ha/fulltrace/dump/DumpManager;->append(Lcom/ali/ha/fulltrace/IReportEvent;)V

    .line 388
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->b:Ljava/util/List;

    if-eqz p1, :cond_2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-eqz p1, :cond_2

    .line 389
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 390
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->b:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    .line 391
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    add-int/2addr p1, p3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    goto :goto_0

    .line 393
    :cond_1
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/ali/ha/fulltrace/event/FPSEvent;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object p3, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->b:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    div-int/2addr p1, p3

    int-to-float p1, p1

    iput p1, p2, Lcom/ali/ha/fulltrace/event/FPSEvent;->averageLoadFps:F

    .line 394
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->b:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iput p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->m:I

    :cond_2
    return-void
.end method

.method public a(Landroid/app/Activity;IJ)V
    .locals 2

    .line 403
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->t:Z

    if-nez v0, :cond_0

    return-void

    .line 406
    :cond_0
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->d:Landroid/app/Activity;

    if-ne p1, v0, :cond_1

    const/4 p1, 0x2

    if-ne p2, p1, :cond_1

    .line 409
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->f:J

    sub-long v0, p3, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string v0, "displayDuration"

    invoke-interface {p1, v0, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 410
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p2, "displayedTime"

    invoke-interface {p1, p2, p3, p4}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 412
    new-instance p1, Lcom/ali/ha/fulltrace/event/DisplayedEvent;

    invoke-direct {p1}, Lcom/ali/ha/fulltrace/event/DisplayedEvent;-><init>()V

    .line 413
    invoke-static {}, Lcom/ali/ha/fulltrace/dump/DumpManager;->getInstance()Lcom/ali/ha/fulltrace/dump/DumpManager;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/ali/ha/fulltrace/dump/DumpManager;->append(Lcom/ali/ha/fulltrace/IReportEvent;)V

    const/4 p1, 0x0

    .line 415
    iput-boolean p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->t:Z

    :cond_1
    return-void
.end method

.method public a(Landroid/app/Activity;J)V
    .locals 10

    const/4 p1, 0x1

    .line 217
    iput-boolean p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->q:Z

    .line 218
    iput-wide p2, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->g:J

    .line 220
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, p1}, Ljava/util/HashMap;-><init>(I)V

    .line 221
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "timestamp"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 222
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v2, "onActivityStarted"

    invoke-interface {v1, v2, v0}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 225
    invoke-static {}, Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;->instance()Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-virtual {v0, v1}, Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;->setCurrentActivityProcedure(Lcom/taobao/monitor/procedure/IProcedure;)V

    .line 226
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->pageName:Ljava/lang/String;

    sput-object v0, Lcom/taobao/monitor/impl/processor/pageload/c;->g:Ljava/lang/String;

    .line 228
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->p:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 229
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->p:Z

    .line 230
    invoke-static {}, Lcom/taobao/monitor/impl/data/f/a;->a()[J

    move-result-object v1

    .line 231
    iget-object v2, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->b:[J

    aget-wide v3, v2, v0

    aget-wide v5, v1, v0

    iget-object v7, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->c:[J

    aget-wide v8, v7, v0

    sub-long/2addr v5, v8

    add-long/2addr v3, v5

    aput-wide v3, v2, v0

    .line 232
    aget-wide v3, v2, p1

    aget-wide v0, v1, p1

    aget-wide v5, v7, p1

    sub-long/2addr v0, v5

    add-long/2addr v3, v0

    aput-wide v3, v2, p1

    .line 235
    :cond_0
    invoke-static {}, Lcom/taobao/monitor/impl/data/f/a;->a()[J

    move-result-object p1

    iput-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->c:[J

    .line 236
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->pageName:Ljava/lang/String;

    sput-object p1, Lcom/taobao/monitor/impl/data/GlobalStats;->lastValidPage:Ljava/lang/String;

    .line 237
    sput-wide p2, Lcom/taobao/monitor/impl/data/GlobalStats;->lastValidTime:J

    return-void
.end method

.method public a(Landroid/app/Activity;Landroid/os/Bundle;J)V
    .locals 1

    .line 163
    iput-wide p3, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->f:J

    .line 164
    invoke-virtual {p0}, Lcom/taobao/monitor/impl/processor/pageload/c;->n()V

    .line 165
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide p3, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->f:J

    const-string v0, "loadStartTime"

    invoke-interface {p2, v0, p3, p4}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 167
    new-instance p2, Ljava/util/HashMap;

    const/4 p3, 0x1

    invoke-direct {p2, p3}, Ljava/util/HashMap;-><init>(I)V

    .line 168
    iget-wide p3, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->f:J

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    const-string p4, "timestamp"

    invoke-virtual {p2, p4, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 169
    iget-object p3, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p4, "onActivityCreated"

    invoke-interface {p3, p4, p2}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 171
    iput-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->d:Landroid/app/Activity;

    .line 172
    invoke-static {}, Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;->instance()Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;

    move-result-object p2

    iget-object p3, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-virtual {p2, p3}, Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;->setCurrentActivityProcedure(Lcom/taobao/monitor/procedure/IProcedure;)V

    .line 174
    invoke-direct {p0, p1}, Lcom/taobao/monitor/impl/processor/pageload/c;->b(Landroid/app/Activity;)V

    .line 176
    invoke-static {}, Lcom/taobao/monitor/impl/data/f/a;->a()[J

    move-result-object p2

    iput-object p2, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->c:[J

    .line 178
    new-instance p2, Lcom/ali/ha/fulltrace/event/OpenPageEvent;

    invoke-direct {p2}, Lcom/ali/ha/fulltrace/event/OpenPageEvent;-><init>()V

    .line 179
    invoke-static {p1}, Lcom/taobao/monitor/impl/util/a;->b(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/ali/ha/fulltrace/event/OpenPageEvent;->pageName:Ljava/lang/String;

    .line 180
    invoke-static {}, Lcom/ali/ha/fulltrace/dump/DumpManager;->getInstance()Lcom/ali/ha/fulltrace/dump/DumpManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/ali/ha/fulltrace/dump/DumpManager;->append(Lcom/ali/ha/fulltrace/IReportEvent;)V

    return-void
.end method

.method public a(Landroid/app/Activity;Landroid/view/KeyEvent;J)V
    .locals 2

    .line 506
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->d:Landroid/app/Activity;

    if-ne p1, v0, :cond_2

    .line 507
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    .line 508
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    if-nez p1, :cond_2

    const/4 p1, 0x4

    const/4 v1, 0x3

    if-eq v0, p1, :cond_0

    if-ne v0, v1, :cond_2

    :cond_0
    const-string p1, "leaveType"

    if-ne v0, v1, :cond_1

    .line 514
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v1, "home"

    invoke-interface {v0, p1, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    goto :goto_0

    .line 516
    :cond_1
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v1, "back"

    invoke-interface {v0, p1, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 519
    :goto_0
    new-instance p1, Ljava/util/HashMap;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    .line 520
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    const-string p4, "timestamp"

    invoke-virtual {p1, p4, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 521
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string p3, "key"

    invoke-virtual {p1, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 522
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "keyEvent"

    invoke-interface {p2, p3, p1}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    :cond_2
    return-void
.end method

.method public a(Landroid/app/Activity;Landroid/view/MotionEvent;J)V
    .locals 2

    .line 315
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->d:Landroid/app/Activity;

    if-ne p1, p2, :cond_1

    .line 316
    iget-boolean p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->o:Z

    if-eqz p1, :cond_0

    .line 319
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p2, "firstInteractiveTime"

    invoke-interface {p1, p2, p3, p4}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 320
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->f:J

    sub-long v0, p3, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string v0, "firstInteractiveDuration"

    invoke-interface {p1, v0, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 321
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p2, "leaveType"

    const-string v0, "touch"

    invoke-interface {p1, p2, v0}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    const/4 p1, 0x0

    .line 322
    iput-boolean p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->o:Z

    .line 323
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v0, "errorCode"

    invoke-interface {p2, v0, p1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 328
    :cond_0
    sget-object p1, Lcom/taobao/monitor/impl/processor/pageload/c;->d:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 329
    sget-object p1, Lcom/taobao/monitor/impl/processor/pageload/c;->d:Ljava/util/List;

    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->pageName:Ljava/lang/String;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 330
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->pageName:Ljava/lang/String;

    sput-object p1, Lcom/taobao/monitor/impl/data/GlobalStats;->lastValidPage:Ljava/lang/String;

    .line 331
    sput-wide p3, Lcom/taobao/monitor/impl/data/GlobalStats;->lastValidTime:J

    :cond_1
    return-void
.end method

.method public a(Landroid/app/Activity;Landroidx/fragment/app/Fragment;Ljava/lang/String;J)V
    .locals 1

    if-nez p2, :cond_0

    return-void

    .line 562
    :cond_0
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->d:Landroid/app/Activity;

    if-eq p1, v0, :cond_1

    return-void

    .line 564
    :cond_1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    .line 565
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 567
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->b:Ljava/util/HashMap;

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    if-nez p2, :cond_2

    const/4 p2, 0x0

    .line 569
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    goto :goto_0

    .line 571
    :cond_2
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    add-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 573
    :goto_0
    iget-object p3, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->b:Ljava/util/HashMap;

    invoke-virtual {p3, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 574
    iget-object p3, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p3, p1, p4, p5}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;FJ)V
    .locals 0

    .line 54
    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/taobao/monitor/impl/processor/pageload/c;->a(Landroid/app/Activity;FJ)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;IIJ)V
    .locals 0

    .line 54
    check-cast p1, Landroid/app/Activity;

    invoke-virtual/range {p0 .. p5}, Lcom/taobao/monitor/impl/processor/pageload/c;->a(Landroid/app/Activity;IIJ)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;IJ)V
    .locals 0

    .line 54
    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/taobao/monitor/impl/processor/pageload/c;->a(Landroid/app/Activity;IJ)V

    return-void
.end method

.method public synthetic a(Ljava/lang/Object;J)V
    .locals 0

    .line 54
    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p0, p1, p2, p3}, Lcom/taobao/monitor/impl/processor/pageload/c;->f(Landroid/app/Activity;J)V

    return-void
.end method

.method public b(I)V
    .locals 2

    .line 465
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0xc8

    if-ge v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->q:Z

    if-eqz v0, :cond_0

    .line 466
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->b:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public b(Landroid/app/Activity;J)V
    .locals 1

    .line 244
    invoke-static {}, Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;->instance()Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;

    move-result-object p1

    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-virtual {p1, v0}, Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;->setCurrentActivityProcedure(Lcom/taobao/monitor/procedure/IProcedure;)V

    .line 245
    new-instance p1, Ljava/util/HashMap;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    .line 246
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "timestamp"

    invoke-virtual {p1, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 247
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "onActivityResumed"

    invoke-interface {p2, p3, p1}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method public c(I)V
    .locals 1

    .line 472
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->q:Z

    if-eqz v0, :cond_0

    .line 473
    iget v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->c:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->c:I

    .line 475
    new-instance p1, Lcom/ali/ha/fulltrace/event/JankEvent;

    invoke-direct {p1}, Lcom/ali/ha/fulltrace/event/JankEvent;-><init>()V

    .line 476
    invoke-static {}, Lcom/ali/ha/fulltrace/dump/DumpManager;->getInstance()Lcom/ali/ha/fulltrace/dump/DumpManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ali/ha/fulltrace/dump/DumpManager;->append(Lcom/ali/ha/fulltrace/IReportEvent;)V

    :cond_0
    return-void
.end method

.method public c(IJ)V
    .locals 2

    const-string v0, "timestamp"

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    .line 493
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 494
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 495
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "foreground2Background"

    invoke-interface {p2, p3, p1}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 496
    invoke-virtual {p0}, Lcom/taobao/monitor/impl/processor/pageload/c;->o()V

    goto :goto_0

    .line 498
    :cond_0
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 499
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 500
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "background2Foreground"

    invoke-interface {p2, p3, p1}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    :goto_0
    return-void
.end method

.method public c(Landroid/app/Activity;J)V
    .locals 1

    const/4 p1, 0x0

    .line 252
    iput-boolean p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->q:Z

    .line 253
    new-instance p1, Ljava/util/HashMap;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    .line 254
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "timestamp"

    invoke-virtual {p1, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 255
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "onActivityPaused"

    invoke-interface {p2, p3, p1}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method public d(I)V
    .locals 2

    .line 529
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->q:Z

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 531
    iget p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->n:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->n:I

    goto :goto_0

    :cond_0
    if-ne p1, v0, :cond_1

    .line 533
    iget p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->o:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->o:I

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    if-ne p1, v1, :cond_2

    .line 535
    iget p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->p:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->p:I

    goto :goto_0

    :cond_2
    const/4 v1, 0x3

    if-ne p1, v1, :cond_3

    .line 537
    iget p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->q:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->q:I

    :cond_3
    :goto_0
    return-void
.end method

.method public d(Landroid/app/Activity;J)V
    .locals 8

    .line 260
    iget-wide v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->h:J

    iget-wide v2, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->g:J

    sub-long v2, p2, v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->h:J

    .line 262
    new-instance p1, Ljava/util/HashMap;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    .line 263
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "timestamp"

    invoke-virtual {p1, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 264
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "onActivityStopped"

    invoke-interface {p2, p3, p1}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 266
    invoke-static {}, Lcom/taobao/monitor/impl/data/f/a;->a()[J

    move-result-object p1

    .line 267
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->b:[J

    const/4 p3, 0x0

    aget-wide v1, p2, p3

    aget-wide v3, p1, p3

    iget-object v5, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->c:[J

    aget-wide v6, v5, p3

    sub-long/2addr v3, v6

    add-long/2addr v1, v3

    aput-wide v1, p2, p3

    .line 268
    aget-wide v1, p2, v0

    aget-wide v3, p1, v0

    aget-wide v6, v5, v0

    sub-long/2addr v3, v6

    add-long/2addr v1, v3

    aput-wide v1, p2, v0

    .line 270
    iput-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->c:[J

    .line 273
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->b:Ljava/util/List;

    if-eqz p1, :cond_1

    iget p2, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->m:I

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-le p2, p1, :cond_1

    .line 274
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 275
    iget p2, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->m:I

    :goto_0
    iget-object p3, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->b:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    if-ge p2, p3, :cond_0

    .line 276
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object p3, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->b:Ljava/util/List;

    invoke-interface {p3, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    add-int/2addr p1, p3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 278
    :cond_0
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/ali/ha/fulltrace/event/FPSEvent;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object p3, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->b:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    iget v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->m:I

    sub-int/2addr p3, v0

    div-int/2addr p1, p3

    int-to-float p1, p1

    iput p1, p2, Lcom/ali/ha/fulltrace/event/FPSEvent;->averageUseFps:F

    .line 280
    :cond_1
    invoke-static {}, Lcom/ali/ha/fulltrace/dump/DumpManager;->getInstance()Lcom/ali/ha/fulltrace/dump/DumpManager;

    move-result-object p1

    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/ali/ha/fulltrace/event/FPSEvent;

    invoke-virtual {p1, p2}, Lcom/ali/ha/fulltrace/dump/DumpManager;->append(Lcom/ali/ha/fulltrace/IReportEvent;)V

    return-void
.end method

.method public e(I)V
    .locals 2

    .line 544
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->q:Z

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 546
    iget p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->r:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->r:I

    goto :goto_0

    :cond_0
    if-ne p1, v0, :cond_1

    .line 548
    iget p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->s:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->s:I

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    if-ne p1, v1, :cond_2

    .line 550
    iget p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->t:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->t:I

    goto :goto_0

    :cond_2
    const/4 v1, 0x3

    if-ne p1, v1, :cond_3

    .line 552
    iget p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->u:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->u:I

    :cond_3
    :goto_0
    return-void
.end method

.method public e(Landroid/app/Activity;J)V
    .locals 9

    .line 286
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 287
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "timestamp"

    invoke-virtual {v0, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 288
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "onActivityDestroyed"

    invoke-interface {p2, p3, v0}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 290
    invoke-static {}, Lcom/taobao/monitor/impl/data/f/a;->a()[J

    move-result-object p2

    .line 291
    iget-object p3, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->b:[J

    const/4 v0, 0x0

    aget-wide v2, p3, v0

    aget-wide v4, p2, v0

    iget-object v6, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->c:[J

    aget-wide v7, v6, v0

    sub-long/2addr v4, v7

    add-long/2addr v2, v4

    aput-wide v2, p3, v0

    .line 292
    aget-wide v2, p3, v1

    aget-wide v4, p2, v1

    aget-wide v7, v6, v1

    sub-long/2addr v4, v7

    add-long/2addr v2, v4

    aput-wide v2, p3, v1

    .line 294
    new-instance p2, Lcom/ali/ha/fulltrace/event/FinishLoadPageEvent;

    invoke-direct {p2}, Lcom/ali/ha/fulltrace/event/FinishLoadPageEvent;-><init>()V

    .line 295
    invoke-static {p1}, Lcom/taobao/monitor/impl/util/a;->b(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/ali/ha/fulltrace/event/FinishLoadPageEvent;->pageName:Ljava/lang/String;

    .line 296
    invoke-static {}, Lcom/ali/ha/fulltrace/dump/DumpManager;->getInstance()Lcom/ali/ha/fulltrace/dump/DumpManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/ali/ha/fulltrace/dump/DumpManager;->append(Lcom/ali/ha/fulltrace/IReportEvent;)V

    .line 297
    invoke-virtual {p0}, Lcom/taobao/monitor/impl/processor/pageload/c;->o()V

    return-void
.end method

.method public f(Landroid/app/Activity;J)V
    .locals 2

    .line 341
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->r:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->d:Landroid/app/Activity;

    if-ne p1, v0, :cond_0

    .line 343
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->f:J

    sub-long v0, p2, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "pageInitDuration"

    invoke-interface {p1, v1, v0}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 344
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v0, "renderStartTime"

    invoke-interface {p1, v0, p2, p3}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    const/4 p1, 0x0

    .line 345
    iput-boolean p1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->r:Z

    :cond_0
    return-void
.end method

.method public gc()V
    .locals 2

    .line 482
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->q:Z

    if-eqz v0, :cond_0

    .line 483
    iget v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->l:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->l:I

    .line 485
    new-instance v0, Lcom/ali/ha/fulltrace/event/GCEvent;

    invoke-direct {v0}, Lcom/ali/ha/fulltrace/event/GCEvent;-><init>()V

    .line 486
    invoke-static {}, Lcom/ali/ha/fulltrace/dump/DumpManager;->getInstance()Lcom/ali/ha/fulltrace/dump/DumpManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/ali/ha/fulltrace/dump/DumpManager;->append(Lcom/ali/ha/fulltrace/IReportEvent;)V

    :cond_0
    return-void
.end method

.method protected n()V
    .locals 5

    .line 119
    invoke-super {p0}, Lcom/taobao/monitor/impl/processor/a;->n()V

    .line 120
    new-instance v0, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    invoke-direct {v0}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;-><init>()V

    const/4 v1, 0x0

    .line 121
    invoke-virtual {v0, v1}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setIndependent(Z)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v0

    const/4 v2, 0x1

    .line 122
    invoke-virtual {v0, v2}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setUpload(Z)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v0

    .line 123
    invoke-virtual {v0, v2}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setParentNeedStats(Z)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v0

    const/4 v3, 0x0

    .line 124
    invoke-virtual {v0, v3}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setParent(Lcom/taobao/monitor/procedure/IProcedure;)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v0

    .line 125
    invoke-virtual {v0}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->build()Lcom/taobao/monitor/procedure/ProcedureConfig;

    move-result-object v0

    .line 127
    sget-object v3, Lcom/taobao/monitor/procedure/ProcedureFactoryProxy;->PROXY:Lcom/taobao/monitor/procedure/ProcedureFactoryProxy;

    const-string v4, "/pageLoad"

    invoke-static {v4}, Lcom/taobao/monitor/impl/util/TopicUtils;->getFullTopic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v0}, Lcom/taobao/monitor/procedure/ProcedureFactoryProxy;->createProcedure(Ljava/lang/String;Lcom/taobao/monitor/procedure/ProcedureConfig;)Lcom/taobao/monitor/procedure/IProcedure;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    .line 128
    invoke-interface {v0}, Lcom/taobao/monitor/procedure/IProcedure;->begin()Lcom/taobao/monitor/procedure/IProcedure;

    const-string v0, "ACTIVITY_EVENT_DISPATCHER"

    .line 130
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/pageload/c;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "APPLICATION_LOW_MEMORY_DISPATCHER"

    .line 131
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/pageload/c;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->b:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "ACTIVITY_USABLE_VISIBLE_DISPATCHER"

    .line 132
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/pageload/c;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->e:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "ACTIVITY_FPS_DISPATCHER"

    .line 133
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/pageload/c;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->c:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "APPLICATION_GC_DISPATCHER"

    .line 134
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/pageload/c;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->d:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "APPLICATION_BACKGROUND_CHANGED_DISPATCHER"

    .line 135
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/pageload/c;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->f:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "NETWORK_STAGE_DISPATCHER"

    .line 136
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/pageload/c;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->g:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "IMAGE_STAGE_DISPATCHER"

    .line 137
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/pageload/c;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->h:Lcom/taobao/monitor/impl/trace/IDispatcher;

    .line 139
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->d:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 140
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->b:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 141
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 142
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->e:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 143
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->c:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 144
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->f:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 145
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->g:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 146
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->h:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 147
    sget-object v0, Lcom/taobao/monitor/impl/trace/j;->b:Lcom/taobao/monitor/impl/trace/j;

    invoke-virtual {v0, p0}, Lcom/taobao/monitor/impl/trace/j;->addListener(Ljava/lang/Object;)V

    .line 149
    invoke-direct {p0}, Lcom/taobao/monitor/impl/processor/pageload/c;->p()V

    .line 150
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->b:[J

    const-wide/16 v3, 0x0

    aput-wide v3, v0, v1

    .line 151
    aput-wide v3, v0, v2

    return-void
.end method

.method protected o()V
    .locals 4

    .line 423
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->i:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 424
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->i:Z

    .line 425
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->h:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "totalVisibleDuration"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 426
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {}, Lcom/ali/alihadeviceevaluator/AliHAHardware;->getInstance()Lcom/ali/alihadeviceevaluator/AliHAHardware;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/alihadeviceevaluator/AliHAHardware;->getOutlineInfo()Lcom/ali/alihadeviceevaluator/AliHAHardware$OutlineInfo;

    move-result-object v1

    iget v1, v1, Lcom/ali/alihadeviceevaluator/AliHAHardware$OutlineInfo;->deviceLevel:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "deviceLevel"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 427
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {}, Lcom/ali/alihadeviceevaluator/AliHAHardware;->getInstance()Lcom/ali/alihadeviceevaluator/AliHAHardware;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/alihadeviceevaluator/AliHAHardware;->getOutlineInfo()Lcom/ali/alihadeviceevaluator/AliHAHardware$OutlineInfo;

    move-result-object v1

    iget v1, v1, Lcom/ali/alihadeviceevaluator/AliHAHardware$OutlineInfo;->runtimeLevel:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "runtimeLevel"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 428
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {}, Lcom/ali/alihadeviceevaluator/AliHAHardware;->getInstance()Lcom/ali/alihadeviceevaluator/AliHAHardware;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/alihadeviceevaluator/AliHAHardware;->getCpuInfo()Lcom/ali/alihadeviceevaluator/AliHAHardware$CPUInfo;

    move-result-object v1

    iget v1, v1, Lcom/ali/alihadeviceevaluator/AliHAHardware$CPUInfo;->cpuUsageOfDevcie:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "cpuUsageOfDevcie"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 429
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {}, Lcom/ali/alihadeviceevaluator/AliHAHardware;->getInstance()Lcom/ali/alihadeviceevaluator/AliHAHardware;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/alihadeviceevaluator/AliHAHardware;->getMemoryInfo()Lcom/ali/alihadeviceevaluator/AliHAHardware$MemoryInfo;

    move-result-object v1

    iget v1, v1, Lcom/ali/alihadeviceevaluator/AliHAHardware$MemoryInfo;->runtimeLevel:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "memoryRuntimeLevel"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 431
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    const-string v3, "procedureEndTime"

    invoke-interface {v0, v3, v1, v2}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 432
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->l:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "gcCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 433
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->b:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "fps"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 434
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->c:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "jankCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 436
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->n:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "image"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 437
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->n:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "imageOnRequest"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 438
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->o:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "imageSuccessCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 439
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->p:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "imageFailedCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 440
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->q:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "imageCanceledCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 441
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->r:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "network"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 442
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->r:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "networkOnRequest"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 443
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->s:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "networkSuccessCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 444
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->t:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "networkFailedCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 445
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->u:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "networkCanceledCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 447
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->b:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 448
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 449
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->e:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 450
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->c:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 451
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->d:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 452
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->f:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 453
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->h:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 454
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->g:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 455
    sget-object v0, Lcom/taobao/monitor/impl/trace/j;->b:Lcom/taobao/monitor/impl/trace/j;

    invoke-virtual {v0, p0}, Lcom/taobao/monitor/impl/trace/j;->removeListener(Ljava/lang/Object;)V

    .line 456
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-interface {v0}, Lcom/taobao/monitor/procedure/IProcedure;->end()Lcom/taobao/monitor/procedure/IProcedure;

    .line 458
    invoke-super {p0}, Lcom/taobao/monitor/impl/processor/a;->o()V

    :cond_0
    return-void
.end method

.method public onLowMemory()V
    .locals 3

    .line 302
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 303
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "timestamp"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 304
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/pageload/c;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v2, "onLowMemory"

    invoke-interface {v1, v2, v0}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 306
    new-instance v0, Lcom/ali/ha/fulltrace/event/ReceiverLowMemoryEvent;

    invoke-direct {v0}, Lcom/ali/ha/fulltrace/event/ReceiverLowMemoryEvent;-><init>()V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 307
    iput v1, v0, Lcom/ali/ha/fulltrace/event/ReceiverLowMemoryEvent;->level:F

    .line 308
    invoke-static {}, Lcom/ali/ha/fulltrace/dump/DumpManager;->getInstance()Lcom/ali/ha/fulltrace/dump/DumpManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/ali/ha/fulltrace/dump/DumpManager;->append(Lcom/ali/ha/fulltrace/IReportEvent;)V

    return-void
.end method
