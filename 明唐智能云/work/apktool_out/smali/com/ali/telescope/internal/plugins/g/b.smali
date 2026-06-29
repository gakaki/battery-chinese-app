.class public Lcom/ali/telescope/internal/plugins/g/b;
.super Lcom/ali/telescope/base/plugin/Plugin;
.source "SmoothPlugin.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ali/telescope/internal/plugins/g/b$c;,
        Lcom/ali/telescope/internal/plugins/g/b$d;,
        Lcom/ali/telescope/internal/plugins/g/b$a;,
        Lcom/ali/telescope/internal/plugins/g/b$e;,
        Lcom/ali/telescope/internal/plugins/g/b$b;
    }
.end annotation


# instance fields
.field E:J

.field F:J

.field G:J

.field H:J

.field I:J

.field J:J

.field K:J

.field K:Z

.field L:Z

.field M:Z

.field N:I

.field N:Z

.field O:I

.field O:Z

.field P:I

.field volatile a:Landroid/view/View;

.field a:Landroid/view/ViewTreeObserver;

.field a:Lcom/ali/telescope/internal/plugins/g/b$a;

.field a:Lcom/ali/telescope/internal/plugins/g/b$b;

.field a:[S

.field ah:I

.field ai:I

.field aj:I

.field ak:I

.field al:I

.field am:I

.field an:I

.field ao:I

.field ap:I

.field application:Landroid/app/Application;

.field aq:I

.field ar:I

.field b:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public b:[I

.field volatile c:Landroid/view/View;

.field c:Lcom/ali/telescope/base/plugin/ITelescopeContext;

.field c:Ljava/lang/Class;

.field d:Landroid/graphics/Rect;

.field d:Ljava/lang/Class;

.field d:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/ali/telescope/internal/plugins/g/b$d;",
            ">;"
        }
    .end annotation
.end field

.field e:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/ali/telescope/internal/plugins/g/b$d;",
            ">;"
        }
    .end annotation
.end field

.field k:J

.field k:Ljava/lang/String;

.field private l:Ljava/lang/String;

.field private m:Ljava/lang/String;

.field m:S

.field q:I

.field r:I

.field r:J

.field s:I

.field s:J

.field t:J

.field t:Z

.field u:J

.field u:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 49
    invoke-direct {p0}, Lcom/ali/telescope/base/plugin/Plugin;-><init>()V

    const-wide/16 v0, 0x0

    .line 52
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->t:J

    .line 53
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->E:J

    .line 54
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->u:J

    const/4 v0, 0x0

    .line 82
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->N:Z

    .line 86
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->d:Landroid/graphics/Rect;

    .line 136
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->b:Ljava/util/WeakHashMap;

    .line 141
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x14

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->d:Ljava/util/ArrayList;

    .line 142
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->e:Ljava/util/ArrayList;

    const/16 v0, 0x10

    .line 144
    iput v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->ar:I

    const/4 v0, 0x1

    .line 148
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->u:Z

    new-array v0, v1, [I

    .line 160
    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->b:[I

    return-void
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/g/b;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->l:Ljava/lang/String;

    return-object p1
.end method

.method public static a(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    const/16 v0, 0x2e

    .line 601
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-gez v0, :cond_1

    const/16 v0, 0x24

    .line 603
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    :cond_1
    if-gez v0, :cond_2

    return-object p0

    :cond_2
    add-int/lit8 v0, v0, 0x1

    .line 608
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic b(Lcom/ali/telescope/internal/plugins/g/b;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->m:Ljava/lang/String;

    return-object p1
.end method

.method private o()V
    .locals 5

    .line 334
    iget v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->ao:I

    if-eqz v0, :cond_6

    iget v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->am:I

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 335
    :cond_0
    new-instance v0, Lcom/ali/telescope/internal/plugins/g/a;

    invoke-direct {v0}, Lcom/ali/telescope/internal/plugins/g/a;-><init>()V

    .line 336
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/g/b;->l:Ljava/lang/String;

    iput-object v1, v0, Lcom/ali/telescope/internal/plugins/g/a;->e:Ljava/lang/String;

    .line 337
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/g/b;->m:Ljava/lang/String;

    iput-object v1, v0, Lcom/ali/telescope/internal/plugins/g/a;->f:Ljava/lang/String;

    .line 338
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/ali/telescope/internal/plugins/g/a;->time:J

    .line 339
    iget v1, p0, Lcom/ali/telescope/internal/plugins/g/b;->ao:I

    const/4 v2, 0x0

    if-nez v1, :cond_1

    const/4 v3, 0x0

    goto :goto_0

    :cond_1
    iget v3, p0, Lcom/ali/telescope/internal/plugins/g/b;->am:I

    mul-int/lit16 v3, v3, 0x3e8

    div-int/2addr v3, v1

    :goto_0
    const/16 v1, 0x3c

    if-lt v3, v1, :cond_4

    .line 341
    iget v3, p0, Lcom/ali/telescope/internal/plugins/g/b;->P:I

    if-ltz v3, :cond_2

    .line 342
    iget v4, p0, Lcom/ali/telescope/internal/plugins/g/b;->am:I

    mul-int/lit16 v4, v4, 0x3e8

    div-int/2addr v4, v1

    iput v4, p0, Lcom/ali/telescope/internal/plugins/g/b;->ao:I

    add-int/2addr v4, v3

    .line 343
    iput v4, p0, Lcom/ali/telescope/internal/plugins/g/b;->ao:I

    .line 345
    :cond_2
    iget v1, p0, Lcom/ali/telescope/internal/plugins/g/b;->ao:I

    if-nez v1, :cond_3

    const/4 v3, 0x0

    goto :goto_1

    :cond_3
    iget v3, p0, Lcom/ali/telescope/internal/plugins/g/b;->am:I

    mul-int/lit16 v3, v3, 0x3e8

    div-int/2addr v3, v1

    .line 347
    :cond_4
    :goto_1
    iput v3, v0, Lcom/ali/telescope/internal/plugins/g/a;->ab:I

    .line 348
    iget v1, p0, Lcom/ali/telescope/internal/plugins/g/b;->aq:I

    iput v1, v0, Lcom/ali/telescope/internal/plugins/g/a;->ac:I

    .line 350
    iget v1, p0, Lcom/ali/telescope/internal/plugins/g/b;->ao:I

    if-lez v1, :cond_5

    const v3, 0x927c0

    if-ge v1, v3, :cond_5

    .line 351
    iget v1, p0, Lcom/ali/telescope/internal/plugins/g/b;->am:I

    iput v1, v0, Lcom/ali/telescope/internal/plugins/g/a;->ad:I

    .line 352
    iget v1, p0, Lcom/ali/telescope/internal/plugins/g/b;->ao:I

    iput v1, v0, Lcom/ali/telescope/internal/plugins/g/a;->ae:I

    .line 353
    iget v1, p0, Lcom/ali/telescope/internal/plugins/g/b;->ap:I

    iput v1, v0, Lcom/ali/telescope/internal/plugins/g/a;->ag:I

    .line 354
    iget v1, p0, Lcom/ali/telescope/internal/plugins/g/b;->an:I

    iput v1, v0, Lcom/ali/telescope/internal/plugins/g/a;->af:I

    :cond_5
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    .line 356
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "avgSm : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lcom/ali/telescope/internal/plugins/g/a;->ab:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", dragFlingCount : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lcom/ali/telescope/internal/plugins/g/a;->ac:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", activityTotalSmCount : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lcom/ali/telescope/internal/plugins/g/a;->ad:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", activityTotalSmUsedTime : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lcom/ali/telescope/internal/plugins/g/a;->ae:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", activityTotalBadSmUsedTime : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lcom/ali/telescope/internal/plugins/g/a;->ag:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", activityTotalBadSmCount : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lcom/ali/telescope/internal/plugins/g/a;->ag:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const-string v2, "SmoothPlugin"

    invoke-static {v2, v1}, Lcom/ali/telescope/util/TelescopeLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 362
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/g/b;->c:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    invoke-interface {v1}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->getBeanReport()Lcom/ali/telescope/base/report/IBeanReport;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/ali/telescope/base/report/IBeanReport;->send(Lcom/ali/telescope/base/report/IReportBean;)V

    :cond_6
    :goto_2
    return-void
.end method


# virtual methods
.method a(IJJLandroid/view/View;I)V
    .locals 5

    const-wide/16 v0, 0x0

    cmp-long p7, p2, v0

    if-eqz p7, :cond_5

    const-wide/32 v0, 0xea60

    cmp-long p7, p2, v0

    if-gez p7, :cond_5

    if-nez p1, :cond_0

    goto/16 :goto_1

    :cond_0
    mul-int/lit16 p7, p1, 0x3e8

    int-to-long v0, p7

    .line 770
    div-long v2, v0, p2

    long-to-int v3, v2

    const/16 v2, 0x3c

    if-lt v3, v2, :cond_1

    .line 773
    iget v3, p0, Lcom/ali/telescope/internal/plugins/g/b;->P:I

    if-ltz v3, :cond_1

    .line 774
    div-int/2addr p7, v2

    int-to-long p2, p7

    int-to-long v3, v3

    add-long/2addr p2, v3

    .line 778
    :cond_1
    div-long/2addr v0, p2

    long-to-int p7, v0

    if-le p7, v2, :cond_2

    goto :goto_0

    :cond_2
    move v2, p7

    .line 782
    :goto_0
    iget p7, p0, Lcom/ali/telescope/internal/plugins/g/b;->am:I

    add-int/2addr p7, p1

    iput p7, p0, Lcom/ali/telescope/internal/plugins/g/b;->am:I

    .line 783
    iget p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->ao:I

    int-to-long v0, p1

    add-long/2addr v0, p2

    long-to-int p1, v0

    iput p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->ao:I

    .line 784
    iget p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->aq:I

    const/4 p7, 0x1

    add-int/2addr p1, p7

    iput p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->aq:I

    .line 785
    iget p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->ap:I

    iget v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->P:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->ap:I

    .line 786
    iget p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->an:I

    iget v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->N:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->an:I

    .line 789
    sget p1, Lcom/ali/telescope/util/TelescopeLog;->sLogLevel:I

    const/4 v0, 0x3

    if-ne p1, v0, :cond_4

    .line 790
    new-instance p1, Lcom/ali/telescope/internal/plugins/g/b$d;

    invoke-direct {p1}, Lcom/ali/telescope/internal/plugins/g/b$d;-><init>()V

    .line 791
    iget v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->ak:I

    iput v0, p1, Lcom/ali/telescope/internal/plugins/g/b$d;->index:I

    const/4 v0, 0x0

    .line 792
    iput-short v0, p1, Lcom/ali/telescope/internal/plugins/g/b$d;->x:S

    .line 793
    iput-short v0, p1, Lcom/ali/telescope/internal/plugins/g/b$d;->y:S

    .line 794
    iput-short v0, p1, Lcom/ali/telescope/internal/plugins/g/b$d;->z:S

    long-to-int p5, p4

    int-to-short p4, p5

    .line 796
    iput-short p4, p1, Lcom/ali/telescope/internal/plugins/g/b$d;->A:S

    .line 797
    iget-wide p4, p0, Lcom/ali/telescope/internal/plugins/g/b;->K:J

    long-to-int p5, p4

    int-to-short p4, p5

    iput-short p4, p1, Lcom/ali/telescope/internal/plugins/g/b$d;->F:S

    long-to-int p4, p2

    int-to-short p4, p4

    .line 798
    iput-short p4, p1, Lcom/ali/telescope/internal/plugins/g/b$d;->B:S

    int-to-short p4, v2

    .line 799
    iput-short p4, p1, Lcom/ali/telescope/internal/plugins/g/b$d;->C:S

    .line 800
    iget p4, p0, Lcom/ali/telescope/internal/plugins/g/b;->N:I

    int-to-short p4, p4

    iput-short p4, p1, Lcom/ali/telescope/internal/plugins/g/b$d;->E:S

    .line 801
    iget p4, p0, Lcom/ali/telescope/internal/plugins/g/b;->O:I

    int-to-short p4, p4

    iput-short p4, p1, Lcom/ali/telescope/internal/plugins/g/b$d;->D:S

    .line 802
    iget p4, p0, Lcom/ali/telescope/internal/plugins/g/b;->P:I

    int-to-short p4, p4

    iput-short p4, p1, Lcom/ali/telescope/internal/plugins/g/b$d;->G:S

    if-eqz p6, :cond_3

    .line 805
    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Lcom/ali/telescope/internal/plugins/g/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    iput-object p4, p1, Lcom/ali/telescope/internal/plugins/g/b$d;->n:Ljava/lang/String;

    :cond_3
    new-array p4, p7, [Ljava/lang/String;

    .line 808
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string p6, "fling TotalTime="

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, ", SM="

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", TotalSmCount="

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/ali/telescope/internal/plugins/g/b;->O:I

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", BadSmCount="

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/ali/telescope/internal/plugins/g/b;->N:I

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", MaxSMInterval="

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide p2, p0, Lcom/ali/telescope/internal/plugins/g/b;->K:J

    invoke-virtual {p5, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    aput-object p2, p4, v0

    const-string p2, "SmoothPlugin"

    invoke-static {p2, p4}, Lcom/ali/telescope/util/TelescopeLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 813
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/g/b;->d:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 818
    :cond_4
    iget p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->ak:I

    add-int/2addr p1, p7

    iput p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->ak:I

    :cond_5
    :goto_1
    return-void
.end method

.method protected a(Landroid/app/Activity;)V
    .locals 0

    :try_start_0
    const-string p1, "androidx.viewpager.widget.ViewPager"

    .line 293
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->c:Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :try_start_1
    const-string p1, "androidx.recyclerview.widget.RecyclerView"

    .line 298
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->d:Ljava/lang/Class;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    return-void
.end method

.method a(Landroid/view/MotionEvent;)V
    .locals 7

    .line 510
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    .line 511
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    .line 512
    iget-boolean v1, p0, Lcom/ali/telescope/internal/plugins/g/b;->M:Z

    if-eqz v1, :cond_0

    return-void

    .line 516
    :cond_0
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/g/b;->b:Ljava/util/WeakHashMap;

    invoke-virtual {v1}, Ljava/util/WeakHashMap;->size()I

    move-result v1

    if-lez v1, :cond_4

    .line 518
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/g/b;->b:Ljava/util/WeakHashMap;

    invoke-virtual {v1}, Ljava/util/WeakHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    .line 519
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, -0x1

    const/4 v3, -0x1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    if-eqz v4, :cond_1

    .line 521
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    if-nez v5, :cond_2

    goto :goto_0

    .line 525
    :cond_2
    iget-object v6, p0, Lcom/ali/telescope/internal/plugins/g/b;->d:Landroid/graphics/Rect;

    invoke-virtual {v5, v6}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 527
    iget-object v6, p0, Lcom/ali/telescope/internal/plugins/g/b;->d:Landroid/graphics/Rect;

    invoke-virtual {v6, v0, p1}, Landroid/graphics/Rect;->contains(II)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 528
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-eq v3, v2, :cond_3

    if-ge v3, v4, :cond_1

    .line 530
    :cond_3
    iput-object v5, p0, Lcom/ali/telescope/internal/plugins/g/b;->c:Landroid/view/View;

    move v3, v4

    goto :goto_0

    :cond_4
    return-void
.end method

.method protected a(Landroid/view/MotionEvent;J)V
    .locals 0

    const/4 p2, 0x1

    .line 423
    iput-boolean p2, p0, Lcom/ali/telescope/internal/plugins/g/b;->K:Z

    .line 424
    invoke-virtual {p0, p1}, Lcom/ali/telescope/internal/plugins/g/b;->a(Landroid/view/MotionEvent;)V

    return-void
.end method

.method a(Landroid/view/MotionEvent;JLandroid/view/View;)V
    .locals 6

    .line 378
    iget-boolean p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->L:Z

    if-eqz p1, :cond_0

    .line 380
    invoke-virtual {p0}, Lcom/ali/telescope/internal/plugins/g/b;->q()V

    :cond_0
    const/4 p1, 0x1

    .line 382
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->O:Z

    .line 383
    iput-wide p2, p0, Lcom/ali/telescope/internal/plugins/g/b;->H:J

    const/4 p2, 0x0

    .line 384
    iput p2, p0, Lcom/ali/telescope/internal/plugins/g/b;->ah:I

    .line 385
    iput p2, p0, Lcom/ali/telescope/internal/plugins/g/b;->ai:I

    const-wide/16 v0, 0x0

    .line 386
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->I:J

    .line 387
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->J:J

    .line 388
    iget-wide v2, p0, Lcom/ali/telescope/internal/plugins/g/b;->F:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/ali/telescope/internal/plugins/g/b;->F:J

    .line 389
    iput-boolean p2, p0, Lcom/ali/telescope/internal/plugins/g/b;->L:Z

    .line 390
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->t:J

    .line 391
    iget-object p3, p0, Lcom/ali/telescope/internal/plugins/g/b;->a:[S

    if-eqz p3, :cond_2

    const/4 p3, 0x0

    .line 392
    :goto_0
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/g/b;->a:[S

    array-length v3, v2

    if-ge p3, v3, :cond_1

    .line 393
    aput-short p2, v2, p3

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 395
    :cond_1
    iput-short p2, p0, Lcom/ali/telescope/internal/plugins/g/b;->m:S

    .line 396
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    const-wide/32 v4, 0xf4240

    div-long/2addr v2, v4

    iput-wide v2, p0, Lcom/ali/telescope/internal/plugins/g/b;->s:J

    .line 398
    :cond_2
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->u:J

    .line 399
    iput-boolean p2, p0, Lcom/ali/telescope/internal/plugins/g/b;->K:Z

    .line 400
    iput p2, p0, Lcom/ali/telescope/internal/plugins/g/b;->O:I

    .line 401
    iput p2, p0, Lcom/ali/telescope/internal/plugins/g/b;->P:I

    .line 402
    iput p2, p0, Lcom/ali/telescope/internal/plugins/g/b;->N:I

    .line 403
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->K:J

    .line 406
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x10

    if-lt p3, v0, :cond_3

    .line 407
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p3

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->a:Lcom/ali/telescope/internal/plugins/g/b$a;

    invoke-virtual {p3, v0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 410
    :cond_3
    iget-boolean p3, p0, Lcom/ali/telescope/internal/plugins/g/b;->N:Z

    if-nez p3, :cond_4

    if-eqz p4, :cond_4

    .line 411
    iput p2, p0, Lcom/ali/telescope/internal/plugins/g/b;->aj:I

    .line 413
    invoke-virtual {p0, p4, p2}, Lcom/ali/telescope/internal/plugins/g/b;->a(Landroid/view/View;I)V

    .line 414
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->N:Z

    :cond_4
    return-void
.end method

.method a(Landroid/view/View;I)V
    .locals 4

    .line 550
    invoke-virtual {p0, p1}, Lcom/ali/telescope/internal/plugins/g/b;->a(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 551
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->b:Ljava/util/WeakHashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 555
    :cond_0
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 557
    check-cast p1, Landroid/view/ViewGroup;

    .line 558
    iget v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->aj:I

    if-ge v0, p2, :cond_1

    .line 559
    iput p2, p0, Lcom/ali/telescope/internal/plugins/g/b;->aj:I

    .line 562
    :cond_1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 564
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    add-int/lit8 v3, p2, 0x1

    invoke-virtual {p0, v2, v3}, Lcom/ali/telescope/internal/plugins/g/b;->a(Landroid/view/View;I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method protected a(Landroid/view/View;)Z
    .locals 3

    .line 578
    instance-of v0, p1, Landroid/widget/AbsListView;

    const/4 v1, 0x1

    if-nez v0, :cond_3

    instance-of v0, p1, Landroid/widget/ScrollView;

    if-nez v0, :cond_3

    instance-of v0, p1, Landroid/widget/HorizontalScrollView;

    if-nez v0, :cond_3

    instance-of v0, p1, Lcom/ali/telescope/internal/plugins/g/b$e;

    if-nez v0, :cond_3

    instance-of v0, p1, Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 583
    :cond_0
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->c:Ljava/lang/Class;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 587
    :cond_1
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->d:Ljava/lang/Class;

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p1

    if-eqz p1, :cond_2

    return v1

    :cond_2
    const/4 p1, 0x0

    return p1

    :cond_3
    :goto_0
    return v1
.end method

.method public a(Landroid/view/Window$Callback;Landroid/view/MotionEvent;Landroid/view/KeyEvent;)Z
    .locals 9

    const/4 v0, 0x0

    if-nez p2, :cond_0

    if-nez p3, :cond_0

    return v0

    .line 637
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    const-wide/32 v3, 0xf4240

    div-long/2addr v1, v3

    if-eqz p2, :cond_1

    .line 639
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v5

    goto :goto_0

    :cond_1
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v5

    :goto_0
    const/4 v6, 0x1

    if-eqz v5, :cond_2

    goto :goto_1

    .line 642
    :cond_2
    iput-boolean v6, p0, Lcom/ali/telescope/internal/plugins/g/b;->u:Z

    .line 643
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->t:Z

    .line 645
    iget-object v7, p0, Lcom/ali/telescope/internal/plugins/g/b;->a:Landroid/view/View;

    invoke-virtual {p0, p2, v1, v2, v7}, Lcom/ali/telescope/internal/plugins/g/b;->a(Landroid/view/MotionEvent;JLandroid/view/View;)V

    .line 646
    iput v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->q:I

    .line 647
    iput v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->r:I

    const-wide/16 v7, 0x0

    .line 648
    iput-wide v7, p0, Lcom/ali/telescope/internal/plugins/g/b;->k:J

    :goto_1
    if-eqz p2, :cond_3

    .line 654
    invoke-interface {p1, p2}, Landroid/view/Window$Callback;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    goto :goto_2

    :cond_3
    if-eqz p3, :cond_4

    .line 656
    invoke-interface {p1, p3}, Landroid/view/Window$Callback;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    goto :goto_2

    :cond_4
    const/4 p1, 0x0

    .line 659
    :goto_2
    iput-wide v1, p0, Lcom/ali/telescope/internal/plugins/g/b;->G:J

    .line 660
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    div-long/2addr v7, v3

    sub-long/2addr v7, v1

    .line 662
    iget p3, p0, Lcom/ali/telescope/internal/plugins/g/b;->q:I

    add-int/2addr p3, v6

    iput p3, p0, Lcom/ali/telescope/internal/plugins/g/b;->q:I

    .line 663
    iget p3, p0, Lcom/ali/telescope/internal/plugins/g/b;->r:I

    int-to-long v3, p3

    add-long/2addr v3, v7

    long-to-int p3, v3

    iput p3, p0, Lcom/ali/telescope/internal/plugins/g/b;->r:I

    .line 664
    iget-wide v3, p0, Lcom/ali/telescope/internal/plugins/g/b;->k:J

    cmp-long p3, v3, v7

    if-gez p3, :cond_5

    .line 665
    iput-wide v7, p0, Lcom/ali/telescope/internal/plugins/g/b;->k:J

    :cond_5
    if-eq v5, v6, :cond_7

    const/4 p3, 0x2

    if-eq v5, p3, :cond_6

    const/4 p2, 0x3

    if-eq v5, p2, :cond_7

    goto :goto_3

    :cond_6
    if-eqz p2, :cond_9

    .line 673
    iget-boolean p3, p0, Lcom/ali/telescope/internal/plugins/g/b;->u:Z

    if-eqz p3, :cond_9

    .line 674
    iget-boolean p3, p0, Lcom/ali/telescope/internal/plugins/g/b;->t:Z

    if-eqz p3, :cond_9

    .line 675
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->u:Z

    .line 676
    invoke-virtual {p0, p2, v1, v2}, Lcom/ali/telescope/internal/plugins/g/b;->a(Landroid/view/MotionEvent;J)V

    goto :goto_3

    .line 684
    :cond_7
    iget-boolean p2, p0, Lcom/ali/telescope/internal/plugins/g/b;->O:Z

    if-nez p2, :cond_8

    iget-boolean p2, p0, Lcom/ali/telescope/internal/plugins/g/b;->L:Z

    if-eqz p2, :cond_9

    .line 685
    :cond_8
    invoke-virtual {p0, v1, v2}, Lcom/ali/telescope/internal/plugins/g/b;->b(J)V

    :cond_9
    :goto_3
    return p1
.end method

.method b(J)V
    .locals 0

    .line 446
    invoke-virtual {p0}, Lcom/ali/telescope/internal/plugins/g/b;->p()V

    return-void
.end method

.method c(J)V
    .locals 0

    .line 624
    iget-boolean p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->O:Z

    if-eqz p1, :cond_0

    .line 625
    iget p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->ah:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->ah:I

    .line 627
    :cond_0
    iget-boolean p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->L:Z

    if-eqz p1, :cond_1

    .line 628
    iget p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->ai:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->ai:I

    :cond_1
    return-void
.end method

.method public isPaused()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected onActivityPaused(Landroid/app/Activity;)V
    .locals 3

    .line 306
    invoke-direct {p0}, Lcom/ali/telescope/internal/plugins/g/b;->o()V

    const/4 p1, 0x0

    .line 309
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->k:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 310
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->t:J

    .line 311
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->s:J

    .line 312
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->u:J

    const/4 v2, 0x0

    .line 313
    iput-boolean v2, p0, Lcom/ali/telescope/internal/plugins/g/b;->K:Z

    .line 314
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->F:J

    .line 315
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->c:Landroid/view/View;

    .line 316
    iput v2, p0, Lcom/ali/telescope/internal/plugins/g/b;->am:I

    .line 317
    iput v2, p0, Lcom/ali/telescope/internal/plugins/g/b;->an:I

    .line 318
    iput v2, p0, Lcom/ali/telescope/internal/plugins/g/b;->ao:I

    .line 319
    iput v2, p0, Lcom/ali/telescope/internal/plugins/g/b;->aq:I

    .line 321
    iput v2, p0, Lcom/ali/telescope/internal/plugins/g/b;->ap:I

    .line 322
    iput v2, p0, Lcom/ali/telescope/internal/plugins/g/b;->ai:I

    .line 323
    iput v2, p0, Lcom/ali/telescope/internal/plugins/g/b;->ah:I

    .line 324
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->J:J

    .line 325
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->K:J

    .line 326
    iput v2, p0, Lcom/ali/telescope/internal/plugins/g/b;->N:I

    .line 327
    iput v2, p0, Lcom/ali/telescope/internal/plugins/g/b;->O:I

    .line 328
    iput v2, p0, Lcom/ali/telescope/internal/plugins/g/b;->P:I

    const/4 p1, 0x1

    .line 329
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->M:Z

    .line 330
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->b:Ljava/util/WeakHashMap;

    invoke-virtual {p1}, Ljava/util/WeakHashMap;->clear()V

    return-void
.end method

.method protected onActivityStarted(Landroid/app/Activity;)V
    .locals 1

    .line 367
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x10

    if-lt p1, v0, :cond_0

    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->a:Lcom/ali/telescope/internal/plugins/g/b$a;

    if-nez p1, :cond_0

    .line 368
    new-instance p1, Lcom/ali/telescope/internal/plugins/g/b$a;

    invoke-direct {p1, p0}, Lcom/ali/telescope/internal/plugins/g/b$a;-><init>(Lcom/ali/telescope/internal/plugins/g/b;)V

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->a:Lcom/ali/telescope/internal/plugins/g/b$a;

    :cond_0
    const/4 p1, 0x0

    .line 370
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->M:Z

    .line 371
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->N:Z

    .line 372
    iput p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->al:I

    .line 373
    iput p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->ak:I

    return-void
.end method

.method public onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V
    .locals 0

    .line 190
    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/g/b;->c:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    .line 191
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/g/b;->application:Landroid/app/Application;

    .line 193
    new-instance p3, Lcom/ali/telescope/internal/plugins/g/b$1;

    invoke-direct {p3, p0, p2}, Lcom/ali/telescope/internal/plugins/g/b$1;-><init>(Lcom/ali/telescope/internal/plugins/g/b;Lcom/ali/telescope/base/plugin/ITelescopeContext;)V

    invoke-virtual {p1, p3}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    return-void
.end method

.method public onDestroy()V
    .locals 0

    return-void
.end method

.method public onEvent(ILcom/ali/telescope/base/event/Event;)V
    .locals 0

    return-void
.end method

.method public onPause(II)V
    .locals 0

    return-void
.end method

.method public onResume(II)V
    .locals 0

    return-void
.end method

.method p()V
    .locals 8

    .line 453
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x10

    if-ge v0, v1, :cond_0

    return-void

    :cond_0
    const-string v0, "SmoothPlugin"

    const-string v1, "startSmCalculate"

    .line 456
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 458
    iput v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->O:I

    .line 459
    iput v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->P:I

    .line 460
    iput v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->N:I

    const-wide/16 v1, 0x0

    .line 461
    iput-wide v1, p0, Lcom/ali/telescope/internal/plugins/g/b;->K:J

    .line 462
    iget-wide v3, p0, Lcom/ali/telescope/internal/plugins/g/b;->r:J

    iput-wide v3, p0, Lcom/ali/telescope/internal/plugins/g/b;->t:J

    .line 463
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    const-wide/32 v5, 0xf4240

    div-long/2addr v3, v5

    iput-wide v3, p0, Lcom/ali/telescope/internal/plugins/g/b;->E:J

    .line 464
    iget-wide v5, p0, Lcom/ali/telescope/internal/plugins/g/b;->t:J

    cmp-long v7, v5, v1

    if-nez v7, :cond_1

    .line 465
    iput-wide v3, p0, Lcom/ali/telescope/internal/plugins/g/b;->t:J

    .line 476
    :cond_1
    iput-wide v1, p0, Lcom/ali/telescope/internal/plugins/g/b;->u:J

    const/4 v3, 0x1

    .line 477
    iput-boolean v3, p0, Lcom/ali/telescope/internal/plugins/g/b;->L:Z

    .line 478
    iput v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->ai:I

    .line 479
    iput-wide v1, p0, Lcom/ali/telescope/internal/plugins/g/b;->I:J

    .line 480
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/g/b;->a:Lcom/ali/telescope/internal/plugins/g/b$a;

    iput v0, v1, Lcom/ali/telescope/internal/plugins/g/b$a;->as:I

    .line 486
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/g/b;->a:Lcom/ali/telescope/internal/plugins/g/b$a;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method

.method q()V
    .locals 2

    .line 491
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x10

    if-ge v0, v1, :cond_0

    return-void

    .line 494
    :cond_0
    invoke-virtual {p0}, Lcom/ali/telescope/internal/plugins/g/b;->r()V

    const-string v0, "SmoothPlugin"

    const-string v1, "stopSmoothSmCalculate"

    .line 495
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 499
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->L:Z

    .line 500
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->a:Lcom/ali/telescope/internal/plugins/g/b$a;

    if-eqz v0, :cond_1

    .line 501
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/g/b;->a:Lcom/ali/telescope/internal/plugins/g/b$a;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    :cond_1
    return-void
.end method

.method r()V
    .locals 12

    .line 613
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->c:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->c:Landroid/view/View;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/g/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->k:Ljava/lang/String;

    .line 614
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->u:J

    iget-wide v2, p0, Lcom/ali/telescope/internal/plugins/g/b;->t:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0xf4240

    div-long v6, v0, v2

    iput-wide v6, p0, Lcom/ali/telescope/internal/plugins/g/b;->J:J

    .line 616
    iget v5, p0, Lcom/ali/telescope/internal/plugins/g/b;->O:I

    iget-wide v8, p0, Lcom/ali/telescope/internal/plugins/g/b;->K:J

    iget-object v10, p0, Lcom/ali/telescope/internal/plugins/g/b;->c:Landroid/view/View;

    iget v11, p0, Lcom/ali/telescope/internal/plugins/g/b;->N:I

    move-object v4, p0

    invoke-virtual/range {v4 .. v11}, Lcom/ali/telescope/internal/plugins/g/b;->a(IJJLandroid/view/View;I)V

    const/4 v0, 0x0

    .line 620
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/g/b;->L:Z

    return-void
.end method
