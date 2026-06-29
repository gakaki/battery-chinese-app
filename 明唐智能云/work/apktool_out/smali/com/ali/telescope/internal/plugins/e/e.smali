.class public Lcom/ali/telescope/internal/plugins/e/e;
.super Ljava/lang/Object;
.source "PageLoadMonitor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ali/telescope/internal/plugins/e/e$a;
    }
.end annotation


# instance fields
.field volatile E:Z

.field Q:I

.field a:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

.field a:Lcom/ali/telescope/internal/plugins/e/b;

.field a:Lcom/ali/telescope/internal/plugins/e/f;

.field a:Lcom/ali/telescope/internal/plugins/e/i;

.field b:Lcom/ali/telescope/internal/plugins/e/a;

.field d:Landroid/os/Handler;

.field n:S


# direct methods
.method public constructor <init>(Landroid/app/Application;Lcom/ali/telescope/internal/plugins/e/f;)V
    .locals 1

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 34
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/e/e;->E:Z

    const/16 v0, 0x3e8

    .line 39
    iput v0, p0, Lcom/ali/telescope/internal/plugins/e/e;->Q:I

    .line 46
    new-instance v0, Lcom/ali/telescope/internal/plugins/e/e$1;

    invoke-direct {v0, p0}, Lcom/ali/telescope/internal/plugins/e/e$1;-><init>(Lcom/ali/telescope/internal/plugins/e/e;)V

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/e/e;->d:Landroid/os/Handler;

    .line 69
    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/f;

    .line 71
    new-instance p2, Lcom/ali/telescope/internal/plugins/e/a;

    invoke-direct {p2, p1}, Lcom/ali/telescope/internal/plugins/e/a;-><init>(Landroid/app/Application;)V

    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/e/e;->b:Lcom/ali/telescope/internal/plugins/e/a;

    .line 72
    new-instance p1, Lcom/ali/telescope/internal/plugins/e/b;

    invoke-direct {p1}, Lcom/ali/telescope/internal/plugins/e/b;-><init>()V

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/b;

    .line 73
    iput-object p0, p1, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/e;

    .line 74
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->b:Lcom/ali/telescope/internal/plugins/e/a;

    iput-object p0, p1, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/e;

    .line 75
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->b:Lcom/ali/telescope/internal/plugins/e/a;

    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/b;

    iput-object p2, p1, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/b;

    return-void
.end method


# virtual methods
.method a(I)Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
    .locals 1

    .line 134
    new-instance v0, Lcom/ali/telescope/internal/plugins/e/e$a;

    invoke-direct {v0, p0, p1}, Lcom/ali/telescope/internal/plugins/e/e$a;-><init>(Lcom/ali/telescope/internal/plugins/e/e;I)V

    return-object v0
.end method

.method a(Landroid/app/Activity;)Ljava/lang/String;
    .locals 1

    .line 179
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/f;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/f;->b:Lcom/ali/telescope/base/plugin/INameConverter;

    invoke-static {p1, v0}, Lcom/ali/telescope/data/PageGetter;->getPageName(Landroid/app/Activity;Lcom/ali/telescope/base/plugin/INameConverter;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method a(JLandroid/app/Activity;)V
    .locals 6

    .line 104
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    if-nez v0, :cond_0

    .line 105
    new-instance v0, Lcom/ali/telescope/internal/plugins/e/i;

    invoke-direct {v0}, Lcom/ali/telescope/internal/plugins/e/i;-><init>()V

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    .line 108
    :cond_0
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/e;->b:Lcom/ali/telescope/internal/plugins/e/a;

    iget-wide v1, v1, Lcom/ali/telescope/internal/plugins/e/a;->e:J

    iput-wide v1, v0, Lcom/ali/telescope/internal/plugins/e/i;->A:J

    .line 109
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    invoke-virtual {p0, p3}, Lcom/ali/telescope/internal/plugins/e/e;->a(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/ali/telescope/internal/plugins/e/i;->e:Ljava/lang/String;

    .line 110
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    invoke-virtual {p0, p3}, Lcom/ali/telescope/internal/plugins/e/e;->getPageHashCode(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/ali/telescope/internal/plugins/e/i;->f:Ljava/lang/String;

    .line 111
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iput-wide p1, v0, Lcom/ali/telescope/internal/plugins/e/i;->x:J

    .line 112
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    const-wide/16 v0, 0x0

    iput-wide v0, p1, Lcom/ali/telescope/internal/plugins/e/i;->y:J

    .line 113
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    const/4 p2, 0x0

    iput-short p2, p1, Lcom/ali/telescope/internal/plugins/e/i;->t:S

    .line 114
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iput-wide v0, p1, Lcom/ali/telescope/internal/plugins/e/i;->z:J

    .line 115
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iput-short p2, p1, Lcom/ali/telescope/internal/plugins/e/i;->v:S

    .line 116
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iput-short p2, p1, Lcom/ali/telescope/internal/plugins/e/i;->s:S

    .line 117
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iput-short p2, p1, Lcom/ali/telescope/internal/plugins/e/i;->o:S

    .line 118
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iput-short p2, p1, Lcom/ali/telescope/internal/plugins/e/i;->q:S

    .line 119
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iput p2, p1, Lcom/ali/telescope/internal/plugins/e/i;->T:I

    .line 120
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iput-short p2, p1, Lcom/ali/telescope/internal/plugins/e/i;->u:S

    .line 121
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iput-short p2, p1, Lcom/ali/telescope/internal/plugins/e/i;->r:S

    .line 122
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iput p2, p1, Lcom/ali/telescope/internal/plugins/e/i;->W:I

    .line 123
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iput p2, p1, Lcom/ali/telescope/internal/plugins/e/i;->X:I

    .line 124
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iput-short p2, p1, Lcom/ali/telescope/internal/plugins/e/i;->p:S

    .line 125
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iput p2, p1, Lcom/ali/telescope/internal/plugins/e/i;->Y:I

    .line 128
    new-instance p1, Lcom/ali/telescope/internal/plugins/e/h;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iget-object v4, p2, Lcom/ali/telescope/internal/plugins/e/i;->e:Ljava/lang/String;

    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iget-object v5, p2, Lcom/ali/telescope/internal/plugins/e/i;->f:Ljava/lang/String;

    move-object v0, p1

    move-object v1, p3

    invoke-direct/range {v0 .. v5}, Lcom/ali/telescope/internal/plugins/e/h;-><init>(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;)V

    .line 129
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/f;

    iget-object p2, p2, Lcom/ali/telescope/internal/plugins/e/f;->b:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    invoke-interface {p2}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->getBeanReport()Lcom/ali/telescope/base/report/IBeanReport;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/ali/telescope/base/report/IBeanReport;->send(Lcom/ali/telescope/base/report/IReportBean;)V

    return-void
.end method

.method b(Landroid/app/Activity;)V
    .locals 2

    .line 87
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    if-nez v0, :cond_0

    .line 88
    new-instance v0, Lcom/ali/telescope/internal/plugins/e/i;

    invoke-direct {v0}, Lcom/ali/telescope/internal/plugins/e/i;-><init>()V

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    .line 90
    :cond_0
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iget-boolean v0, v0, Lcom/ali/telescope/internal/plugins/e/i;->F:Z

    if-nez v0, :cond_1

    .line 91
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/e;->b:Lcom/ali/telescope/internal/plugins/e/a;

    iget-wide v0, v0, Lcom/ali/telescope/internal/plugins/e/a;->g:J

    invoke-virtual {p0, v0, v1, p1}, Lcom/ali/telescope/internal/plugins/e/e;->a(JLandroid/app/Activity;)V

    .line 92
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/b;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/ali/telescope/internal/plugins/e/b;->b(Z)V

    :cond_1
    return-void
.end method

.method c(Landroid/app/Activity;)V
    .locals 6

    .line 138
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    if-nez p1, :cond_0

    .line 139
    new-instance p1, Lcom/ali/telescope/internal/plugins/e/i;

    invoke-direct {p1}, Lcom/ali/telescope/internal/plugins/e/i;-><init>()V

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    .line 142
    :cond_0
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    .line 143
    iget p1, p1, Lcom/ali/telescope/internal/plugins/e/i;->T:I

    const/4 v1, 0x1

    if-nez p1, :cond_2

    .line 144
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/b;

    invoke-virtual {p1, v1}, Lcom/ali/telescope/internal/plugins/e/b;->b(Z)V

    .line 145
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iget p1, p1, Lcom/ali/telescope/internal/plugins/e/i;->T:I

    if-gtz p1, :cond_1

    .line 147
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iput v0, p1, Lcom/ali/telescope/internal/plugins/e/i;->T:I

    .line 149
    :cond_1
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/b;

    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    invoke-virtual {p1, v2}, Lcom/ali/telescope/internal/plugins/e/b;->a(Lcom/ali/telescope/internal/plugins/e/i;)V

    .line 152
    :cond_2
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iget p1, p1, Lcom/ali/telescope/internal/plugins/e/i;->U:I

    if-gtz p1, :cond_3

    .line 153
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iput v0, p1, Lcom/ali/telescope/internal/plugins/e/i;->U:I

    .line 156
    :cond_3
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    const-wide/32 v4, 0xf4240

    div-long/2addr v2, v4

    iget-object v4, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iget-wide v4, v4, Lcom/ali/telescope/internal/plugins/e/i;->x:J

    sub-long/2addr v2, v4

    long-to-int v3, v2

    iput v3, p1, Lcom/ali/telescope/internal/plugins/e/i;->V:I

    .line 158
    new-instance p1, Lcom/ali/telescope/internal/plugins/e/g;

    invoke-direct {p1}, Lcom/ali/telescope/internal/plugins/e/g;-><init>()V

    .line 159
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iget-object v2, v2, Lcom/ali/telescope/internal/plugins/e/i;->e:Ljava/lang/String;

    iput-object v2, p1, Lcom/ali/telescope/internal/plugins/e/g;->e:Ljava/lang/String;

    .line 160
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iget-wide v2, v2, Lcom/ali/telescope/internal/plugins/e/i;->x:J

    iput-wide v2, p1, Lcom/ali/telescope/internal/plugins/e/g;->w:J

    .line 161
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iget v2, v2, Lcom/ali/telescope/internal/plugins/e/i;->T:I

    iput v2, p1, Lcom/ali/telescope/internal/plugins/e/g;->R:I

    .line 162
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iget v2, v2, Lcom/ali/telescope/internal/plugins/e/i;->V:I

    iput v2, p1, Lcom/ali/telescope/internal/plugins/e/g;->S:I

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "time cost"

    aput-object v3, v2, v0

    .line 163
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "pageName="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iget-object v4, v4, Lcom/ali/telescope/internal/plugins/e/i;->e:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v1

    const/4 v1, 0x2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "pageStartTime="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iget-wide v4, v4, Lcom/ali/telescope/internal/plugins/e/i;->x:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v1

    const/4 v1, 0x3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "stayTime="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iget v4, v4, Lcom/ali/telescope/internal/plugins/e/i;->V:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v1

    const-string v1, "pageload@PageLoadMonitor"

    invoke-static {v1, v2}, Lcom/ali/telescope/util/TelescopeLog;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 164
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/ali/telescope/internal/plugins/e/e$2;

    invoke-direct {v2, p0, p1}, Lcom/ali/telescope/internal/plugins/e/e$2;-><init>(Lcom/ali/telescope/internal/plugins/e/e;Lcom/ali/telescope/internal/plugins/e/g;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 174
    :cond_4
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iput-boolean v0, p1, Lcom/ali/telescope/internal/plugins/e/i;->F:Z

    .line 175
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iput v0, p1, Lcom/ali/telescope/internal/plugins/e/i;->T:I

    return-void
.end method

.method getPageHashCode(Landroid/app/Activity;)Ljava/lang/String;
    .locals 0

    .line 189
    invoke-static {p1}, Lcom/ali/telescope/data/PageGetter;->getPageHashCode(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method onActivityCreate(Landroid/app/Activity;)V
    .locals 2

    .line 79
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    if-nez v0, :cond_0

    .line 80
    new-instance v0, Lcom/ali/telescope/internal/plugins/e/i;

    invoke-direct {v0}, Lcom/ali/telescope/internal/plugins/e/i;-><init>()V

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    .line 82
    :cond_0
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/ali/telescope/internal/plugins/e/i;->F:Z

    .line 83
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/e;->b:Lcom/ali/telescope/internal/plugins/e/a;

    iget-wide v0, v0, Lcom/ali/telescope/internal/plugins/e/a;->e:J

    invoke-virtual {p0, v0, v1, p1}, Lcom/ali/telescope/internal/plugins/e/e;->a(JLandroid/app/Activity;)V

    return-void
.end method
