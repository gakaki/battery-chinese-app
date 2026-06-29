.class Lcom/taobao/monitor/impl/processor/fragmentload/d;
.super Lcom/taobao/monitor/impl/processor/a;
.source "FragmentProcessor.java"

# interfaces
.implements Lcom/taobao/monitor/impl/data/h;
.implements Lcom/taobao/monitor/impl/processor/fragmentload/a$a;
.implements Lcom/taobao/monitor/impl/trace/b$a;
.implements Lcom/taobao/monitor/impl/trace/d$a;
.implements Lcom/taobao/monitor/impl/trace/e$a;
.implements Lcom/taobao/monitor/impl/trace/f$a;
.implements Lcom/taobao/monitor/impl/trace/i$a;
.implements Lcom/taobao/monitor/impl/trace/m$a;
.implements Lcom/taobao/monitor/impl/trace/n$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/taobao/monitor/impl/processor/a;",
        "Lcom/taobao/monitor/impl/data/h<",
        "Landroidx/fragment/app/Fragment;",
        ">;",
        "Lcom/taobao/monitor/impl/processor/fragmentload/a$a;",
        "Lcom/taobao/monitor/impl/trace/b$a;",
        "Lcom/taobao/monitor/impl/trace/d$a;",
        "Lcom/taobao/monitor/impl/trace/e$a;",
        "Lcom/taobao/monitor/impl/trace/f$a;",
        "Lcom/taobao/monitor/impl/trace/i$a;",
        "Lcom/taobao/monitor/impl/trace/m$a;",
        "Lcom/taobao/monitor/impl/trace/n$a;"
    }
.end annotation


# instance fields
.field private a:Lcom/ali/ha/fulltrace/event/FPSEvent;

.field private a:Lcom/taobao/monitor/impl/trace/IDispatcher;

.field private a:Lcom/taobao/monitor/procedure/IProcedure;

.field private b:Landroidx/fragment/app/Fragment;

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

.field private b:[J

.field private c:I

.field private c:Lcom/taobao/monitor/impl/trace/IDispatcher;

.field private c:[J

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
.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x0

    .line 95
    invoke-direct {p0, v0}, Lcom/taobao/monitor/impl/processor/a;-><init>(Z)V

    const/4 v1, 0x0

    .line 55
    iput-object v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:Landroidx/fragment/app/Fragment;

    const-wide/16 v1, -0x1

    .line 68
    iput-wide v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->g:J

    const-wide/16 v1, 0x0

    .line 69
    iput-wide v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->h:J

    const/4 v1, 0x2

    new-array v1, v1, [J

    .line 72
    iput-object v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:[J

    const/4 v1, 0x1

    .line 73
    iput-boolean v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->p:Z

    .line 74
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:Ljava/util/List;

    .line 75
    iput v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->c:I

    .line 76
    iput v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->l:I

    .line 78
    new-instance v2, Lcom/ali/ha/fulltrace/event/FPSEvent;

    invoke-direct {v2}, Lcom/ali/ha/fulltrace/event/FPSEvent;-><init>()V

    iput-object v2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/ali/ha/fulltrace/event/FPSEvent;

    .line 79
    iput v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->m:I

    .line 80
    iput-boolean v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->q:Z

    .line 178
    iput-boolean v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->o:Z

    .line 201
    iput-boolean v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->r:Z

    .line 222
    iput-boolean v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->s:Z

    .line 261
    iput-boolean v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->t:Z

    .line 281
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->i:Z

    return-void
.end method

.method private o(Landroidx/fragment/app/Fragment;)V
    .locals 4

    .line 142
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->pageName:Ljava/lang/String;

    .line 143
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v2, "pageName"

    invoke-interface {v1, v2, v0}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 144
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "fullPageName"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 146
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 148
    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 150
    invoke-virtual {v1}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object v1

    .line 151
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 152
    iget-object v2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v3, "schemaUrl"

    invoke-interface {v2, v3, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 155
    :cond_0
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "activityName"

    invoke-interface {v1, v2, v0}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 159
    :cond_1
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "isInterpretiveExecution"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 161
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-boolean v1, Lcom/taobao/monitor/impl/data/GlobalStats;->isFirstLaunch:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "isFirstLaunch"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 162
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-object v1, Lcom/taobao/monitor/impl/data/GlobalStats;->activityStatusManager:Lcom/taobao/monitor/impl/data/GlobalStats$a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/taobao/monitor/impl/data/GlobalStats$a;->a(Ljava/lang/String;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v1, "isFirstLoad"

    invoke-interface {v0, v1, p1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 164
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-wide v0, Lcom/taobao/monitor/impl/data/GlobalStats;->lastValidTime:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "lastValidTime"

    invoke-interface {p1, v1, v0}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 165
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-object v0, Lcom/taobao/monitor/impl/data/GlobalStats;->lastValidPage:Ljava/lang/String;

    const-string v1, "lastValidPage"

    invoke-interface {p1, v1, v0}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 168
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v0, "loadType"

    const-string v1, "push"

    invoke-interface {p1, v0, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method private p()V
    .locals 4

    .line 135
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    const-string v3, "procedureStartTime"

    invoke-interface {v0, v3, v1, v2}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 136
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "errorCode"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 137
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-object v1, Lcom/taobao/monitor/impl/data/GlobalStats;->installType:Ljava/lang/String;

    const-string v2, "installType"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 138
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v1, "leaveType"

    const-string v2, "other"

    invoke-interface {v0, v1, v2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method


# virtual methods
.method public a(Landroid/app/Activity;Landroid/view/KeyEvent;J)V
    .locals 2

    .line 356
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:Landroidx/fragment/app/Fragment;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 360
    :try_start_0
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    :goto_0
    if-ne p1, v1, :cond_3

    .line 366
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    .line 367
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    if-nez p1, :cond_3

    const/4 p1, 0x4

    const/4 v1, 0x3

    if-eq v0, p1, :cond_1

    if-ne v0, v1, :cond_3

    :cond_1
    const-string p1, "leaveType"

    if-ne v0, v1, :cond_2

    .line 373
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v1, "home"

    invoke-interface {v0, p1, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    goto :goto_1

    .line 375
    :cond_2
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v1, "back"

    invoke-interface {v0, p1, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 378
    :goto_1
    new-instance p1, Ljava/util/HashMap;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    .line 379
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    const-string p4, "timestamp"

    invoke-virtual {p1, p4, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 380
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string p3, "key"

    invoke-virtual {p1, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 381
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "keyEvent"

    invoke-interface {p2, p3, p1}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    :cond_3
    return-void
.end method

.method public a(Landroid/app/Activity;Landroid/view/MotionEvent;J)V
    .locals 2

    .line 182
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:Landroidx/fragment/app/Fragment;

    if-nez p2, :cond_0

    return-void

    .line 185
    :cond_0
    :try_start_0
    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    if-ne p1, p2, :cond_1

    .line 186
    iget-boolean p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->o:Z

    if-eqz p1, :cond_1

    .line 189
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p2, "firstInteractiveTime"

    invoke-interface {p1, p2, p3, p4}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 190
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p2, "firstInteractiveDuration"

    iget-wide v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->f:J

    sub-long/2addr p3, v0

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 191
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p2, "leaveType"

    const-string p3, "touch"

    invoke-interface {p1, p2, p3}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 192
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p2, "errorCode"

    const/4 p3, 0x0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-interface {p1, p2, p4}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 193
    iput-boolean p3, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->o:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 197
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method public a(Landroidx/fragment/app/Fragment;FJ)V
    .locals 1

    .line 216
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:Landroidx/fragment/app/Fragment;

    if-ne p1, v0, :cond_0

    .line 217
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    const-string v0, "onRenderPercent"

    invoke-interface {p1, v0, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 218
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "drawPercentTime"

    invoke-interface {p1, p3, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    :cond_0
    return-void
.end method

.method public a(Landroidx/fragment/app/Fragment;IIJ)V
    .locals 2

    .line 226
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->s:Z

    if-nez v0, :cond_0

    return-void

    .line 230
    :cond_0
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:Landroidx/fragment/app/Fragment;

    if-ne p1, v0, :cond_2

    const/4 p1, 0x2

    if-ne p2, p1, :cond_2

    .line 233
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->f:J

    sub-long v0, p4, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string v0, "interactiveDuration"

    invoke-interface {p1, v0, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 234
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->f:J

    sub-long v0, p4, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string v0, "loadDuration"

    invoke-interface {p1, v0, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 235
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string p3, "usableChangeType"

    invoke-interface {p1, p3, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 237
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p2, "interactiveTime"

    invoke-interface {p1, p2, p4, p5}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 239
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    const-string v0, "errorCode"

    invoke-interface {p1, v0, p3}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 240
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-object p3, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:[J

    aget-wide v0, p3, p2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    const-string v0, "totalRx"

    invoke-interface {p1, v0, p3}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 241
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-object p3, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:[J

    const/4 v0, 0x1

    aget-wide v0, p3, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    const-string v0, "totalTx"

    invoke-interface {p1, v0, p3}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 243
    iput-boolean p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->s:Z

    .line 245
    new-instance p1, Lcom/ali/ha/fulltrace/event/UsableEvent;

    invoke-direct {p1}, Lcom/ali/ha/fulltrace/event/UsableEvent;-><init>()V

    .line 246
    iget-wide v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->f:J

    sub-long/2addr p4, v0

    long-to-float p3, p4

    iput p3, p1, Lcom/ali/ha/fulltrace/event/UsableEvent;->duration:F

    .line 247
    invoke-static {}, Lcom/ali/ha/fulltrace/dump/DumpManager;->getInstance()Lcom/ali/ha/fulltrace/dump/DumpManager;

    move-result-object p3

    invoke-virtual {p3, p1}, Lcom/ali/ha/fulltrace/dump/DumpManager;->append(Lcom/ali/ha/fulltrace/IReportEvent;)V

    .line 250
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:Ljava/util/List;

    if-eqz p1, :cond_2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-eqz p1, :cond_2

    .line 251
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 252
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    .line 253
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    add-int/2addr p1, p3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    goto :goto_0

    .line 255
    :cond_1
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/ali/ha/fulltrace/event/FPSEvent;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object p3, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    div-int/2addr p1, p3

    int-to-float p1, p1

    iput p1, p2, Lcom/ali/ha/fulltrace/event/FPSEvent;->averageLoadFps:F

    .line 256
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iput p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->m:I

    :cond_2
    return-void
.end method

.method public a(Landroidx/fragment/app/Fragment;IJ)V
    .locals 2

    .line 265
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->t:Z

    if-nez v0, :cond_0

    return-void

    .line 268
    :cond_0
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:Landroidx/fragment/app/Fragment;

    if-ne p1, v0, :cond_1

    const/4 p1, 0x2

    if-ne p2, p1, :cond_1

    .line 271
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->f:J

    sub-long v0, p3, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string v0, "displayDuration"

    invoke-interface {p1, v0, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 272
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p2, "displayedTime"

    invoke-interface {p1, p2, p3, p4}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 274
    new-instance p1, Lcom/ali/ha/fulltrace/event/DisplayedEvent;

    invoke-direct {p1}, Lcom/ali/ha/fulltrace/event/DisplayedEvent;-><init>()V

    .line 275
    invoke-static {}, Lcom/ali/ha/fulltrace/dump/DumpManager;->getInstance()Lcom/ali/ha/fulltrace/dump/DumpManager;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/ali/ha/fulltrace/dump/DumpManager;->append(Lcom/ali/ha/fulltrace/IReportEvent;)V

    const/4 p1, 0x0

    .line 277
    iput-boolean p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->t:Z

    :cond_1
    return-void
.end method

.method public a(Landroidx/fragment/app/Fragment;J)V
    .locals 3

    .line 388
    invoke-virtual {p0}, Lcom/taobao/monitor/impl/processor/fragmentload/d;->n()V

    .line 389
    invoke-static {}, Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;->instance()Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-virtual {v0, v1}, Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;->setCurrentFragmentProcedure(Lcom/taobao/monitor/procedure/IProcedure;)V

    .line 390
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v1, "loadStartTime"

    invoke-interface {v0, v1, p2, p3}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 392
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 393
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "timestamp"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 394
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v2, "onFragmentPreAttached"

    invoke-interface {v1, v2, v0}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 396
    iput-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:Landroidx/fragment/app/Fragment;

    .line 397
    iput-wide p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->f:J

    .line 398
    invoke-direct {p0, p1}, Lcom/taobao/monitor/impl/processor/fragmentload/d;->o(Landroidx/fragment/app/Fragment;)V

    .line 400
    invoke-static {}, Lcom/taobao/monitor/impl/data/f/a;->a()[J

    move-result-object p2

    iput-object p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->c:[J

    .line 402
    new-instance p2, Lcom/ali/ha/fulltrace/event/OpenPageEvent;

    invoke-direct {p2}, Lcom/ali/ha/fulltrace/event/OpenPageEvent;-><init>()V

    .line 403
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/ali/ha/fulltrace/event/OpenPageEvent;->pageName:Ljava/lang/String;

    .line 404
    invoke-static {}, Lcom/ali/ha/fulltrace/dump/DumpManager;->getInstance()Lcom/ali/ha/fulltrace/dump/DumpManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/ali/ha/fulltrace/dump/DumpManager;->append(Lcom/ali/ha/fulltrace/IReportEvent;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;FJ)V
    .locals 0

    .line 44
    check-cast p1, Landroidx/fragment/app/Fragment;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a(Landroidx/fragment/app/Fragment;FJ)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;IIJ)V
    .locals 0

    .line 44
    check-cast p1, Landroidx/fragment/app/Fragment;

    invoke-virtual/range {p0 .. p5}, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a(Landroidx/fragment/app/Fragment;IIJ)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;IJ)V
    .locals 0

    .line 44
    check-cast p1, Landroidx/fragment/app/Fragment;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a(Landroidx/fragment/app/Fragment;IJ)V

    return-void
.end method

.method public synthetic a(Ljava/lang/Object;J)V
    .locals 0

    .line 44
    check-cast p1, Landroidx/fragment/app/Fragment;

    invoke-virtual {p0, p1, p2, p3}, Lcom/taobao/monitor/impl/processor/fragmentload/d;->o(Landroidx/fragment/app/Fragment;J)V

    return-void
.end method

.method public b(I)V
    .locals 2

    .line 321
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0xc8

    if-ge v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->q:Z

    if-eqz v0, :cond_0

    .line 322
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public b(Landroidx/fragment/app/Fragment;J)V
    .locals 1

    .line 409
    new-instance p1, Ljava/util/HashMap;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    .line 410
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "timestamp"

    invoke-virtual {p1, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 411
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "onFragmentAttached"

    invoke-interface {p2, p3, p1}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method public c(I)V
    .locals 1

    .line 328
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->q:Z

    if-eqz v0, :cond_0

    .line 329
    iget v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->c:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->c:I

    :cond_0
    return-void
.end method

.method public c(IJ)V
    .locals 2

    const-string v0, "timestamp"

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    .line 343
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 344
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 345
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "foreground2Background"

    invoke-interface {p2, p3, p1}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 346
    invoke-virtual {p0}, Lcom/taobao/monitor/impl/processor/fragmentload/d;->o()V

    goto :goto_0

    .line 348
    :cond_0
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 349
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 350
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "background2Foreground"

    invoke-interface {p2, p3, p1}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    :goto_0
    return-void
.end method

.method public c(Landroidx/fragment/app/Fragment;J)V
    .locals 1

    .line 416
    new-instance p1, Ljava/util/HashMap;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    .line 417
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "timestamp"

    invoke-virtual {p1, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 418
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "onFragmentPreCreated"

    invoke-interface {p2, p3, p1}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method public d(I)V
    .locals 2

    .line 522
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->q:Z

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 524
    iget p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->n:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->n:I

    goto :goto_0

    :cond_0
    if-ne p1, v0, :cond_1

    .line 526
    iget p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->o:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->o:I

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    if-ne p1, v1, :cond_2

    .line 528
    iget p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->p:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->p:I

    goto :goto_0

    :cond_2
    const/4 v1, 0x3

    if-ne p1, v1, :cond_3

    .line 530
    iget p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->q:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->q:I

    :cond_3
    :goto_0
    return-void
.end method

.method public d(Landroidx/fragment/app/Fragment;J)V
    .locals 1

    .line 423
    new-instance p1, Ljava/util/HashMap;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    .line 424
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "timestamp"

    invoke-virtual {p1, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 425
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "onFragmentCreated"

    invoke-interface {p2, p3, p1}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method public e(I)V
    .locals 2

    .line 537
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->q:Z

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 539
    iget p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->r:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->r:I

    goto :goto_0

    :cond_0
    if-ne p1, v0, :cond_1

    .line 541
    iget p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->s:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->s:I

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    if-ne p1, v1, :cond_2

    .line 543
    iget p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->t:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->t:I

    goto :goto_0

    :cond_2
    const/4 v1, 0x3

    if-ne p1, v1, :cond_3

    .line 545
    iget p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->u:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->u:I

    :cond_3
    :goto_0
    return-void
.end method

.method public e(Landroidx/fragment/app/Fragment;J)V
    .locals 1

    .line 430
    new-instance p1, Ljava/util/HashMap;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    .line 431
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "timestamp"

    invoke-virtual {p1, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 432
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "onFragmentActivityCreated"

    invoke-interface {p2, p3, p1}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method public f(Landroidx/fragment/app/Fragment;J)V
    .locals 1

    .line 437
    new-instance p1, Ljava/util/HashMap;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    .line 438
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "timestamp"

    invoke-virtual {p1, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 439
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "onFragmentViewCreated"

    invoke-interface {p2, p3, p1}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method public g(Landroidx/fragment/app/Fragment;J)V
    .locals 10

    .line 444
    invoke-static {}, Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;->instance()Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;

    move-result-object p1

    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-virtual {p1, v0}, Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;->setCurrentFragmentProcedure(Lcom/taobao/monitor/procedure/IProcedure;)V

    const/4 p1, 0x1

    .line 445
    iput-boolean p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->q:Z

    .line 446
    iput-wide p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->g:J

    .line 448
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, p1}, Ljava/util/HashMap;-><init>(I)V

    .line 449
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "timestamp"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 450
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v2, "onFragmentStarted"

    invoke-interface {v1, v2, v0}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 452
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->p:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 453
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->p:Z

    .line 454
    invoke-static {}, Lcom/taobao/monitor/impl/data/f/a;->a()[J

    move-result-object v1

    .line 455
    iget-object v2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:[J

    aget-wide v3, v2, v0

    aget-wide v5, v1, v0

    iget-object v7, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->c:[J

    aget-wide v8, v7, v0

    sub-long/2addr v5, v8

    add-long/2addr v3, v5

    aput-wide v3, v2, v0

    .line 456
    aget-wide v3, v2, p1

    aget-wide v0, v1, p1

    aget-wide v5, v7, p1

    sub-long/2addr v0, v5

    add-long/2addr v3, v0

    aput-wide v3, v2, p1

    .line 459
    :cond_0
    invoke-static {}, Lcom/taobao/monitor/impl/data/f/a;->a()[J

    move-result-object p1

    iput-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->c:[J

    .line 460
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->pageName:Ljava/lang/String;

    sput-object p1, Lcom/taobao/monitor/impl/data/GlobalStats;->lastValidPage:Ljava/lang/String;

    .line 461
    sput-wide p2, Lcom/taobao/monitor/impl/data/GlobalStats;->lastValidTime:J

    return-void
.end method

.method public gc()V
    .locals 1

    .line 335
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->q:Z

    if-eqz v0, :cond_0

    .line 336
    iget v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->l:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->l:I

    :cond_0
    return-void
.end method

.method public h(Landroidx/fragment/app/Fragment;J)V
    .locals 1

    .line 466
    invoke-static {}, Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;->instance()Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;

    move-result-object p1

    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-virtual {p1, v0}, Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;->setCurrentFragmentProcedure(Lcom/taobao/monitor/procedure/IProcedure;)V

    .line 467
    new-instance p1, Ljava/util/HashMap;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    .line 468
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "timestamp"

    invoke-virtual {p1, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 469
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "onFragmentResumed"

    invoke-interface {p2, p3, p1}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method public i(Landroidx/fragment/app/Fragment;J)V
    .locals 1

    .line 474
    new-instance p1, Ljava/util/HashMap;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    .line 475
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "timestamp"

    invoke-virtual {p1, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 476
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "onFragmentPaused"

    invoke-interface {p2, p3, p1}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method public j(Landroidx/fragment/app/Fragment;J)V
    .locals 8

    const/4 p1, 0x0

    .line 481
    iput-boolean p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->q:Z

    .line 483
    iget-wide v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->h:J

    iget-wide v2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->g:J

    sub-long v2, p2, v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->h:J

    .line 485
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 486
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "timestamp"

    invoke-virtual {v0, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 487
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "onFragmentStopped"

    invoke-interface {p2, p3, v0}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 489
    invoke-static {}, Lcom/taobao/monitor/impl/data/f/a;->a()[J

    move-result-object p2

    .line 490
    iget-object p3, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:[J

    aget-wide v2, p3, p1

    aget-wide v4, p2, p1

    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->c:[J

    aget-wide v6, v0, p1

    sub-long/2addr v4, v6

    add-long/2addr v2, v4

    aput-wide v2, p3, p1

    .line 491
    aget-wide v2, p3, v1

    aget-wide v4, p2, v1

    aget-wide v6, v0, v1

    sub-long/2addr v4, v6

    add-long/2addr v2, v4

    aput-wide v2, p3, v1

    .line 493
    iput-object p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->c:[J

    .line 496
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:Ljava/util/List;

    if-eqz p2, :cond_1

    iget p3, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->m:I

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-le p3, p2, :cond_1

    .line 497
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 498
    iget p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->m:I

    :goto_0
    iget-object p3, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    if-ge p2, p3, :cond_0

    .line 499
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object p3, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:Ljava/util/List;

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

    .line 501
    :cond_0
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/ali/ha/fulltrace/event/FPSEvent;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object p3, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    iget v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->m:I

    sub-int/2addr p3, v0

    div-int/2addr p1, p3

    int-to-float p1, p1

    iput p1, p2, Lcom/ali/ha/fulltrace/event/FPSEvent;->averageUseFps:F

    .line 503
    :cond_1
    invoke-static {}, Lcom/ali/ha/fulltrace/dump/DumpManager;->getInstance()Lcom/ali/ha/fulltrace/dump/DumpManager;

    move-result-object p1

    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/ali/ha/fulltrace/event/FPSEvent;

    invoke-virtual {p1, p2}, Lcom/ali/ha/fulltrace/dump/DumpManager;->append(Lcom/ali/ha/fulltrace/IReportEvent;)V

    return-void
.end method

.method public k(Landroidx/fragment/app/Fragment;J)V
    .locals 1

    .line 508
    new-instance p1, Ljava/util/HashMap;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    .line 509
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "timestamp"

    invoke-virtual {p1, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 510
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "onFragmentSaveInstanceState"

    invoke-interface {p2, p3, p1}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method public l(Landroidx/fragment/app/Fragment;J)V
    .locals 1

    .line 515
    new-instance p1, Ljava/util/HashMap;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    .line 516
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "timestamp"

    invoke-virtual {p1, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 517
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "onFragmentViewDestroyed"

    invoke-interface {p2, p3, p1}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method public m(Landroidx/fragment/app/Fragment;J)V
    .locals 1

    .line 552
    new-instance p1, Ljava/util/HashMap;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    .line 553
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "timestamp"

    invoke-virtual {p1, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 554
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "onFragmentDestroyed"

    invoke-interface {p2, p3, p1}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method protected n()V
    .locals 5

    .line 100
    invoke-super {p0}, Lcom/taobao/monitor/impl/processor/a;->n()V

    .line 101
    new-instance v0, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    invoke-direct {v0}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;-><init>()V

    const/4 v1, 0x0

    .line 102
    invoke-virtual {v0, v1}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setIndependent(Z)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v0

    const/4 v2, 0x1

    .line 103
    invoke-virtual {v0, v2}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setUpload(Z)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v0

    .line 104
    invoke-virtual {v0, v2}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setParentNeedStats(Z)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v0

    const/4 v3, 0x0

    .line 105
    invoke-virtual {v0, v3}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setParent(Lcom/taobao/monitor/procedure/IProcedure;)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v0

    .line 106
    invoke-virtual {v0}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->build()Lcom/taobao/monitor/procedure/ProcedureConfig;

    move-result-object v0

    .line 108
    sget-object v3, Lcom/taobao/monitor/procedure/ProcedureFactoryProxy;->PROXY:Lcom/taobao/monitor/procedure/ProcedureFactoryProxy;

    const-string v4, "/pageLoad"

    invoke-static {v4}, Lcom/taobao/monitor/impl/util/TopicUtils;->getFullTopic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v0}, Lcom/taobao/monitor/procedure/ProcedureFactoryProxy;->createProcedure(Ljava/lang/String;Lcom/taobao/monitor/procedure/ProcedureConfig;)Lcom/taobao/monitor/procedure/IProcedure;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    .line 109
    invoke-interface {v0}, Lcom/taobao/monitor/procedure/IProcedure;->begin()Lcom/taobao/monitor/procedure/IProcedure;

    const-string v0, "ACTIVITY_EVENT_DISPATCHER"

    .line 111
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "APPLICATION_LOW_MEMORY_DISPATCHER"

    .line 112
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "FRAGMENT_USABLE_VISIBLE_DISPATCHER"

    .line 113
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->e:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "ACTIVITY_FPS_DISPATCHER"

    .line 114
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->c:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "APPLICATION_GC_DISPATCHER"

    .line 115
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->d:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "APPLICATION_BACKGROUND_CHANGED_DISPATCHER"

    .line 116
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->f:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "NETWORK_STAGE_DISPATCHER"

    .line 117
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->g:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "IMAGE_STAGE_DISPATCHER"

    .line 118
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->h:Lcom/taobao/monitor/impl/trace/IDispatcher;

    .line 120
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->d:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 121
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 122
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 123
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->e:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 124
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->c:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 125
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->f:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 126
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->g:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 127
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->h:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 129
    invoke-direct {p0}, Lcom/taobao/monitor/impl/processor/fragmentload/d;->p()V

    .line 130
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:[J

    const-wide/16 v3, 0x0

    aput-wide v3, v0, v1

    .line 131
    aput-wide v3, v0, v2

    return-void
.end method

.method public n(Landroidx/fragment/app/Fragment;J)V
    .locals 9

    .line 559
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 560
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "timestamp"

    invoke-virtual {v0, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 561
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "onFragmentDetached"

    invoke-interface {p2, p3, v0}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 563
    invoke-static {}, Lcom/taobao/monitor/impl/data/f/a;->a()[J

    move-result-object p2

    .line 564
    iget-object p3, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:[J

    const/4 v0, 0x0

    aget-wide v2, p3, v0

    aget-wide v4, p2, v0

    iget-object v6, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->c:[J

    aget-wide v7, v6, v0

    sub-long/2addr v4, v7

    add-long/2addr v2, v4

    aput-wide v2, p3, v0

    .line 565
    aget-wide v2, p3, v1

    aget-wide v4, p2, v1

    aget-wide v7, v6, v1

    sub-long/2addr v4, v7

    add-long/2addr v2, v4

    aput-wide v2, p3, v1

    .line 567
    new-instance p2, Lcom/ali/ha/fulltrace/event/FinishLoadPageEvent;

    invoke-direct {p2}, Lcom/ali/ha/fulltrace/event/FinishLoadPageEvent;-><init>()V

    .line 568
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/ali/ha/fulltrace/event/FinishLoadPageEvent;->pageName:Ljava/lang/String;

    .line 569
    invoke-static {}, Lcom/ali/ha/fulltrace/dump/DumpManager;->getInstance()Lcom/ali/ha/fulltrace/dump/DumpManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/ali/ha/fulltrace/dump/DumpManager;->append(Lcom/ali/ha/fulltrace/IReportEvent;)V

    .line 570
    invoke-virtual {p0}, Lcom/taobao/monitor/impl/processor/fragmentload/d;->o()V

    return-void
.end method

.method protected o()V
    .locals 4

    .line 285
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->i:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 286
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->i:Z

    .line 287
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->h:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "totalVisibleDuration"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 288
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    const-string v3, "procedureEndTime"

    invoke-interface {v0, v3, v1, v2}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 289
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->l:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "gcCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 290
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "fps"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 291
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->c:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "jankCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 293
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->n:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "image"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 294
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->n:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "imageOnRequest"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 295
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->o:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "imageSuccessCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 296
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->p:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "imageFailedCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 297
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->q:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "imageCanceledCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 298
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->r:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "network"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 299
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->r:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "networkOnRequest"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 300
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->s:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "networkSuccessCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 301
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->t:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "networkFailedCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 302
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->u:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "networkCanceledCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 304
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 305
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 306
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->e:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 307
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->c:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 308
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->d:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 309
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->f:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 310
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->h:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 311
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->g:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 312
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-interface {v0}, Lcom/taobao/monitor/procedure/IProcedure;->end()Lcom/taobao/monitor/procedure/IProcedure;

    .line 314
    invoke-super {p0}, Lcom/taobao/monitor/impl/processor/a;->o()V

    :cond_0
    return-void
.end method

.method public o(Landroidx/fragment/app/Fragment;J)V
    .locals 2

    .line 206
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->r:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->b:Landroidx/fragment/app/Fragment;

    if-ne p1, v0, :cond_0

    .line 208
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->f:J

    sub-long v0, p2, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "pageInitDuration"

    invoke-interface {p1, v1, v0}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 209
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v0, "renderStartTime"

    invoke-interface {p1, v0, p2, p3}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    const/4 p1, 0x0

    .line 210
    iput-boolean p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->r:Z

    :cond_0
    return-void
.end method

.method public onLowMemory()V
    .locals 3

    .line 173
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 174
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "timestamp"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/d;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v2, "onLowMemory"

    invoke-interface {v1, v2, v0}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method
