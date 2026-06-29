.class Lcom/taobao/monitor/impl/processor/fragmentload/b;
.super Lcom/taobao/monitor/impl/processor/a;
.source "FragmentPopProcessor.java"

# interfaces
.implements Lcom/taobao/monitor/impl/processor/fragmentload/a$b;
.implements Lcom/taobao/monitor/impl/trace/b$a;
.implements Lcom/taobao/monitor/impl/trace/e$a;
.implements Lcom/taobao/monitor/impl/trace/f$a;
.implements Lcom/taobao/monitor/impl/trace/i$a;


# instance fields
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

.field private d:Lcom/taobao/monitor/impl/trace/IDispatcher;

.field private f:J

.field private g:J

.field private h:J

.field private l:I

.field private o:Z

.field private pageName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x0

    .line 57
    invoke-direct {p0, v0}, Lcom/taobao/monitor/impl/processor/a;-><init>(Z)V

    const/4 v1, 0x0

    .line 39
    iput-object v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->b:Landroidx/fragment/app/Fragment;

    const-wide/16 v1, -0x1

    .line 48
    iput-wide v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->g:J

    const-wide/16 v1, 0x0

    .line 49
    iput-wide v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->h:J

    const/4 v1, 0x2

    new-array v1, v1, [J

    .line 51
    iput-object v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->b:[J

    .line 52
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->b:Ljava/util/List;

    .line 53
    iput v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->c:I

    .line 54
    iput v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->l:I

    const/4 v0, 0x1

    .line 188
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->o:Z

    return-void
.end method

.method private o(Landroidx/fragment/app/Fragment;)V
    .locals 3

    .line 94
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->pageName:Ljava/lang/String;

    .line 95
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v2, "pageName"

    invoke-interface {v1, v2, v0}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 96
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "fullPageName"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 98
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 100
    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 102
    invoke-virtual {v0}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object v0

    .line 103
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 104
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v2, "schemaUrl"

    invoke-interface {v1, v2, v0}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 110
    :cond_0
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "isInterpretiveExecution"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 112
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-boolean v1, Lcom/taobao/monitor/impl/data/GlobalStats;->isFirstLaunch:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "isFirstLaunch"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 113
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-object v1, Lcom/taobao/monitor/impl/data/GlobalStats;->activityStatusManager:Lcom/taobao/monitor/impl/data/GlobalStats$a;

    invoke-static {p1}, Lcom/taobao/monitor/impl/util/a;->a(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/taobao/monitor/impl/data/GlobalStats$a;->a(Ljava/lang/String;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v1, "isFirstLoad"

    invoke-interface {v0, v1, p1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 114
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-wide v0, Lcom/taobao/monitor/impl/data/GlobalStats;->jumpTime:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "jumpTime"

    invoke-interface {p1, v1, v0}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 116
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-wide v0, Lcom/taobao/monitor/impl/data/GlobalStats;->lastValidTime:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "lastValidTime"

    invoke-interface {p1, v1, v0}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 118
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-object v0, Lcom/taobao/monitor/impl/data/GlobalStats;->lastValidPage:Ljava/lang/String;

    const-string v1, "lastValidPage"

    invoke-interface {p1, v1, v0}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 120
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v0, "loadType"

    const-string v1, "pop"

    invoke-interface {p1, v0, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method private p()V
    .locals 4

    .line 87
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    const-string v3, "procedureStartTime"

    invoke-interface {v0, v3, v1, v2}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 88
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "errorCode"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 89
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-object v1, Lcom/taobao/monitor/impl/data/GlobalStats;->installType:Ljava/lang/String;

    const-string v2, "installType"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method


# virtual methods
.method public a(Landroid/app/Activity;Landroid/view/KeyEvent;J)V
    .locals 1

    .line 238
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    .line 239
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_1

    .line 241
    :cond_0
    new-instance p1, Ljava/util/HashMap;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    .line 242
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    const-string p4, "timestamp"

    invoke-virtual {p1, p4, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 243
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string p3, "key"

    invoke-virtual {p1, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 244
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "keyEvent"

    invoke-interface {p2, p3, p1}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    :cond_1
    return-void
.end method

.method public a(Landroid/app/Activity;Landroid/view/MotionEvent;J)V
    .locals 2

    .line 193
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->b:Landroidx/fragment/app/Fragment;

    if-nez p2, :cond_0

    return-void

    .line 194
    :cond_0
    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    if-ne p1, p2, :cond_1

    .line 195
    iget-boolean p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->o:Z

    if-eqz p1, :cond_1

    .line 197
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p2, "firstInteractiveTime"

    invoke-interface {p1, p2, p3, p4}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 198
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->f:J

    sub-long/2addr p3, v0

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "firstInteractiveDuration"

    invoke-interface {p1, p3, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    const/4 p1, 0x0

    .line 199
    iput-boolean p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->o:Z

    :cond_1
    return-void
.end method

.method public b(I)V
    .locals 2

    .line 221
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x3c

    if-ge v0, v1, :cond_0

    .line 222
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->b:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public c(I)V
    .locals 1

    .line 228
    iget v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->c:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->c:I

    return-void
.end method

.method public g(Landroidx/fragment/app/Fragment;)V
    .locals 5

    .line 125
    invoke-virtual {p0}, Lcom/taobao/monitor/impl/processor/fragmentload/b;->n()V

    .line 126
    invoke-direct {p0, p1}, Lcom/taobao/monitor/impl/processor/fragmentload/b;->o(Landroidx/fragment/app/Fragment;)V

    .line 127
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->f:J

    .line 129
    iput-wide v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->g:J

    .line 131
    new-instance p1, Ljava/util/HashMap;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    .line 132
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "timestamp"

    invoke-virtual {p1, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v2, "onFragmentStarted"

    invoke-interface {v1, v2, p1}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 135
    invoke-static {}, Lcom/taobao/monitor/impl/data/f/a;->a()[J

    move-result-object p1

    .line 136
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->b:[J

    const/4 v2, 0x0

    aget-wide v3, p1, v2

    aput-wide v3, v1, v2

    .line 137
    aget-wide v2, p1, v0

    aput-wide v2, v1, v0

    .line 139
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->f:J

    const-string v2, "loadStartTime"

    invoke-interface {p1, v2, v0, v1}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 142
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v0

    .line 143
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->f:J

    sub-long v2, v0, v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "pageInitDuration"

    invoke-interface {p1, v3, v2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 144
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v2, "renderStartTime"

    invoke-interface {p1, v2, v0, v1}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 148
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v0

    .line 149
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->f:J

    sub-long v2, v0, v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "interactiveDuration"

    invoke-interface {p1, v3, v2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 150
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->f:J

    sub-long v2, v0, v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "loadDuration"

    invoke-interface {p1, v3, v2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 152
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v2, "interactiveTime"

    invoke-interface {p1, v2, v0, v1}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 154
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v0

    .line 155
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v2, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->f:J

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "displayDuration"

    invoke-interface {p1, v1, v0}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 156
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->f:J

    const-string v2, "displayedTime"

    invoke-interface {p1, v2, v0, v1}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method public gc()V
    .locals 1

    .line 233
    iget v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->l:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->l:I

    return-void
.end method

.method public j(Landroidx/fragment/app/Fragment;)V
    .locals 7

    .line 162
    iget-wide v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->h:J

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->g:J

    sub-long/2addr v2, v4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->h:J

    .line 164
    new-instance p1, Ljava/util/HashMap;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    .line 165
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "timestamp"

    invoke-virtual {p1, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v2, "onFragmentStopped"

    invoke-interface {v1, v2, p1}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 168
    invoke-static {}, Lcom/taobao/monitor/impl/data/f/a;->a()[J

    move-result-object p1

    .line 169
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->b:[J

    const/4 v2, 0x0

    aget-wide v3, p1, v2

    aget-wide v5, v1, v2

    sub-long/2addr v3, v5

    aput-wide v3, v1, v2

    .line 170
    aget-wide v3, p1, v0

    aget-wide v5, v1, v0

    sub-long/2addr v3, v5

    aput-wide v3, v1, v0

    .line 172
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v3, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->h:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v3, "totalVisibleDuration"

    invoke-interface {p1, v3, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 174
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v3, "errorCode"

    invoke-interface {p1, v3, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 175
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->b:[J

    aget-wide v2, v1, v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "totalRx"

    invoke-interface {p1, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 176
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->b:[J

    aget-wide v0, v1, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "totalTx"

    invoke-interface {p1, v1, v0}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 178
    invoke-virtual {p0}, Lcom/taobao/monitor/impl/processor/fragmentload/b;->o()V

    return-void
.end method

.method protected n()V
    .locals 3

    .line 62
    invoke-super {p0}, Lcom/taobao/monitor/impl/processor/a;->n()V

    .line 63
    new-instance v0, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    invoke-direct {v0}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;-><init>()V

    const/4 v1, 0x0

    .line 64
    invoke-virtual {v0, v1}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setIndependent(Z)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v0

    const/4 v2, 0x1

    .line 65
    invoke-virtual {v0, v2}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setUpload(Z)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v0

    .line 66
    invoke-virtual {v0, v1}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setParentNeedStats(Z)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 67
    invoke-virtual {v0, v1}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setParent(Lcom/taobao/monitor/procedure/IProcedure;)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v0

    .line 68
    invoke-virtual {v0}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->build()Lcom/taobao/monitor/procedure/ProcedureConfig;

    move-result-object v0

    .line 70
    sget-object v1, Lcom/taobao/monitor/procedure/ProcedureFactoryProxy;->PROXY:Lcom/taobao/monitor/procedure/ProcedureFactoryProxy;

    const-string v2, "/pageLoad"

    invoke-static {v2}, Lcom/taobao/monitor/impl/util/TopicUtils;->getFullTopic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/taobao/monitor/procedure/ProcedureFactoryProxy;->createProcedure(Ljava/lang/String;Lcom/taobao/monitor/procedure/ProcedureConfig;)Lcom/taobao/monitor/procedure/IProcedure;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    .line 71
    invoke-interface {v0}, Lcom/taobao/monitor/procedure/IProcedure;->begin()Lcom/taobao/monitor/procedure/IProcedure;

    const-string v0, "ACTIVITY_EVENT_DISPATCHER"

    .line 73
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "APPLICATION_LOW_MEMORY_DISPATCHER"

    .line 74
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->b:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "ACTIVITY_FPS_DISPATCHER"

    .line 75
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->c:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "APPLICATION_GC_DISPATCHER"

    .line 76
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->d:Lcom/taobao/monitor/impl/trace/IDispatcher;

    .line 78
    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 79
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->b:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 80
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 81
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->c:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 83
    invoke-direct {p0}, Lcom/taobao/monitor/impl/processor/fragmentload/b;->p()V

    return-void
.end method

.method protected o()V
    .locals 4

    .line 206
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    const-string v3, "procedureEndTime"

    invoke-interface {v0, v3, v1, v2}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 207
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->l:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "gcCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 208
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->b:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "fps"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 209
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->c:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "jankCount"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 210
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->b:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 211
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 212
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->c:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 213
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->d:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 214
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-interface {v0}, Lcom/taobao/monitor/procedure/IProcedure;->end()Lcom/taobao/monitor/procedure/IProcedure;

    .line 215
    invoke-super {p0}, Lcom/taobao/monitor/impl/processor/a;->o()V

    return-void
.end method

.method public onLowMemory()V
    .locals 3

    .line 183
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 184
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "timestamp"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 185
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/fragmentload/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v2, "onLowMemory"

    invoke-interface {v1, v2, v0}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method
