.class public Lcom/ali/telescope/internal/plugins/e/a;
.super Ljava/lang/Object;
.source "ActivityLifecycleCallback.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ali/telescope/internal/plugins/e/a$a;,
        Lcom/ali/telescope/internal/plugins/e/a$c;,
        Lcom/ali/telescope/internal/plugins/e/a$b;
    }
.end annotation


# instance fields
.field volatile a:Landroid/app/Activity;

.field a:Landroid/view/GestureDetector;

.field volatile a:Landroid/view/View;

.field a:Landroid/view/ViewTreeObserver;

.field a:Lcom/ali/telescope/internal/plugins/e/a$b;

.field a:Lcom/ali/telescope/internal/plugins/e/b;

.field a:Lcom/ali/telescope/internal/plugins/e/e;

.field c:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field volatile c:S

.field d:S

.field e:J

.field f:J

.field g:J

.field h:J

.field i:J

.field j:J

.field k:J

.field mApplication:Landroid/app/Application;

.field p:I

.field q:I

.field r:I

.field r:Z

.field s:I

.field s:Z

.field t:Z

.field u:Z


# direct methods
.method public constructor <init>(Landroid/app/Application;)V
    .locals 1

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 41
    iput-short v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->c:S

    .line 42
    iput-short v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->d:S

    const/4 v0, 0x1

    .line 51
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->u:Z

    .line 58
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->c:Ljava/util/ArrayList;

    .line 68
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/a;->mApplication:Landroid/app/Application;

    .line 69
    invoke-virtual {p1, p0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/Window$Callback;Landroid/view/MotionEvent;Landroid/view/KeyEvent;)Z
    .locals 9

    const/4 v0, 0x0

    if-nez p2, :cond_0

    if-nez p3, :cond_0

    return v0

    .line 272
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    const-wide/32 v3, 0xf4240

    div-long/2addr v1, v3

    .line 273
    iget-object v5, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/b;

    if-eqz v5, :cond_1

    .line 274
    iget-object v5, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Landroid/view/GestureDetector;

    if-eqz v5, :cond_1

    if-eqz p2, :cond_1

    .line 275
    invoke-virtual {v5, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    :cond_1
    if-eqz p2, :cond_2

    .line 278
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v5

    goto :goto_0

    :cond_2
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v5

    :goto_0
    const/4 v6, 0x1

    if-eqz v5, :cond_3

    goto :goto_1

    .line 281
    :cond_3
    iput-boolean v6, p0, Lcom/ali/telescope/internal/plugins/e/a;->u:Z

    .line 282
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->t:Z

    :goto_1
    if-eqz p2, :cond_4

    .line 303
    invoke-interface {p1, p2}, Landroid/view/Window$Callback;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    goto :goto_2

    :cond_4
    if-eqz p3, :cond_5

    .line 305
    invoke-interface {p1, p3}, Landroid/view/Window$Callback;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    .line 307
    :cond_5
    :goto_2
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/e;

    if-eqz p1, :cond_6

    .line 310
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    div-long/2addr v7, v3

    sub-long/2addr v7, v1

    .line 312
    iget p1, p0, Lcom/ali/telescope/internal/plugins/e/a;->q:I

    add-int/2addr p1, v6

    iput p1, p0, Lcom/ali/telescope/internal/plugins/e/a;->q:I

    .line 313
    iget p1, p0, Lcom/ali/telescope/internal/plugins/e/a;->r:I

    int-to-long v1, p1

    add-long/2addr v1, v7

    long-to-int p1, v1

    iput p1, p0, Lcom/ali/telescope/internal/plugins/e/a;->r:I

    .line 314
    iget-wide v1, p0, Lcom/ali/telescope/internal/plugins/e/a;->k:J

    cmp-long p1, v1, v7

    if-gez p1, :cond_6

    .line 315
    iput-wide v7, p0, Lcom/ali/telescope/internal/plugins/e/a;->k:J

    :cond_6
    if-eq v5, v6, :cond_7

    const/4 p1, 0x2

    goto :goto_3

    :cond_7
    if-eqz v0, :cond_8

    .line 336
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/b;

    if-eqz p1, :cond_8

    iget-boolean p2, p0, Lcom/ali/telescope/internal/plugins/e/a;->t:Z

    if-nez p2, :cond_8

    .line 337
    invoke-virtual {p1}, Lcom/ali/telescope/internal/plugins/e/b;->k()V

    :cond_8
    :goto_3
    return v0
.end method

.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 6

    .line 76
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->e:J

    .line 77
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/e;

    if-nez p2, :cond_0

    return-void

    .line 81
    :cond_0
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/e/a;->c:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 83
    iget-boolean p2, p0, Lcom/ali/telescope/internal/plugins/e/a;->r:Z

    const/4 v0, 0x1

    if-eqz p2, :cond_1

    sget-boolean p2, Lcom/ali/telescope/internal/plugins/e/j;->H:Z

    if-eqz p2, :cond_7

    .line 85
    :cond_1
    :try_start_0
    new-instance p2, Landroid/view/GestureDetector;

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/a;->mApplication:Landroid/app/Application;

    new-instance v2, Lcom/ali/telescope/internal/plugins/e/a$a;

    invoke-direct {v2, p0}, Lcom/ali/telescope/internal/plugins/e/a$a;-><init>(Lcom/ali/telescope/internal/plugins/e/a;)V

    invoke-direct {p2, v1, v2}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Landroid/view/GestureDetector;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    .line 90
    :goto_0
    sget-wide v1, Lcom/ali/telescope/internal/plugins/e/j;->C:J

    const-wide/16 v3, 0x0

    const/4 p2, 0x0

    cmp-long v5, v1, v3

    if-ltz v5, :cond_2

    sget-boolean v1, Lcom/ali/telescope/internal/plugins/e/j;->H:Z

    if-eqz v1, :cond_4

    .line 92
    :cond_2
    sget-wide v1, Lcom/ali/telescope/internal/plugins/e/j;->C:J

    cmp-long v5, v1, v3

    if-lez v5, :cond_3

    .line 94
    iput-short p2, p0, Lcom/ali/telescope/internal/plugins/e/a;->d:S

    .line 95
    sput-boolean p2, Lcom/ali/telescope/internal/plugins/e/j;->G:Z

    .line 96
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iput-boolean v0, v1, Lcom/ali/telescope/internal/plugins/e/e;->E:Z

    .line 99
    :cond_3
    iget-wide v1, p0, Lcom/ali/telescope/internal/plugins/e/a;->e:J

    sput-wide v1, Lcom/ali/telescope/internal/plugins/e/j;->C:J

    .line 101
    sget-boolean v1, Lcom/ali/telescope/internal/plugins/e/j;->G:Z

    if-nez v1, :cond_4

    iget-wide v1, p0, Lcom/ali/telescope/internal/plugins/e/a;->e:J

    sget-wide v3, Lcom/ali/telescope/internal/plugins/e/j;->B:J

    sub-long/2addr v1, v3

    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iget v3, v3, Lcom/ali/telescope/internal/plugins/e/e;->Q:I

    int-to-long v3, v3

    cmp-long v5, v1, v3

    if-gtz v5, :cond_4

    .line 103
    sput-boolean v0, Lcom/ali/telescope/internal/plugins/e/j;->G:Z

    .line 106
    :cond_4
    iget-short v1, p0, Lcom/ali/telescope/internal/plugins/e/a;->d:S

    sget-short v2, Lcom/ali/telescope/internal/plugins/e/j;->w:S

    if-ge v1, v2, :cond_6

    .line 108
    sget-object v1, Lcom/ali/telescope/internal/plugins/e/j;->a:[Ljava/lang/String;

    iget-short v2, p0, Lcom/ali/telescope/internal/plugins/e/a;->d:S

    aget-object v1, v1, v2

    if-eqz v1, :cond_5

    .line 109
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 110
    iput-boolean p2, p0, Lcom/ali/telescope/internal/plugins/e/a;->r:Z

    goto :goto_1

    .line 112
    :cond_5
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->r:Z

    .line 113
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iput-boolean p2, v1, Lcom/ali/telescope/internal/plugins/e/e;->E:Z

    .line 116
    :cond_6
    :goto_1
    iget-short p2, p0, Lcom/ali/telescope/internal/plugins/e/a;->d:S

    add-int/2addr p2, v0

    int-to-short p2, p2

    iput-short p2, p0, Lcom/ali/telescope/internal/plugins/e/a;->d:S

    .line 117
    iget-boolean v1, p0, Lcom/ali/telescope/internal/plugins/e/a;->r:Z

    if-nez v1, :cond_7

    sget-short v1, Lcom/ali/telescope/internal/plugins/e/j;->w:S

    if-ne p2, v1, :cond_7

    .line 118
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->r:Z

    .line 123
    :cond_7
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->s:Z

    .line 125
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/e;

    invoke-virtual {p2, p1}, Lcom/ali/telescope/internal/plugins/e/e;->onActivityCreate(Landroid/app/Activity;)V

    .line 127
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/b;

    if-eqz p2, :cond_8

    .line 128
    invoke-virtual {p2, p1}, Lcom/ali/telescope/internal/plugins/e/b;->a(Landroid/app/Activity;)V

    :cond_8
    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 4

    .line 254
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->j:J

    .line 255
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->c:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 4

    .line 223
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->h:J

    const/4 v0, 0x0

    .line 224
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->s:Z

    .line 226
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/e;

    if-eqz v0, :cond_0

    .line 227
    invoke-virtual {v0, p1}, Lcom/ali/telescope/internal/plugins/e/e;->c(Landroid/app/Activity;)V

    .line 229
    :cond_0
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/b;

    if-eqz v0, :cond_1

    .line 230
    invoke-virtual {v0, p1}, Lcom/ali/telescope/internal/plugins/e/b;->onActivityPaused(Landroid/app/Activity;)V

    :cond_1
    const/4 p1, 0x0

    .line 232
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Landroid/app/Activity;

    .line 233
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Landroid/view/ViewTreeObserver;

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 4

    .line 136
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->g:J

    .line 137
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Landroid/app/Activity;

    .line 142
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Landroid/view/View;

    .line 144
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/e;

    if-eqz v0, :cond_0

    .line 145
    invoke-virtual {v0, p1}, Lcom/ali/telescope/internal/plugins/e/e;->b(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 4

    .line 153
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/e;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/b;

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 156
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->f:J

    .line 157
    iget-boolean v2, p0, Lcom/ali/telescope/internal/plugins/e/a;->s:Z

    if-eqz v2, :cond_1

    .line 158
    iget-wide v2, p0, Lcom/ali/telescope/internal/plugins/e/a;->e:J

    sub-long/2addr v0, v2

    long-to-int v1, v0

    iput v1, p0, Lcom/ali/telescope/internal/plugins/e/a;->p:I

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 160
    iput v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->p:I

    .line 163
    :goto_0
    iget-short v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->c:S

    add-int/lit8 v0, v0, 0x1

    int-to-short v0, v0

    iput-short v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->c:S

    .line 164
    instance-of v0, p1, Landroid/app/TabActivity;

    if-nez v0, :cond_7

    .line 166
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Landroid/view/View;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    nop

    .line 170
    :goto_1
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Landroid/view/View;

    if-eqz v0, :cond_7

    .line 171
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Landroid/view/ViewTreeObserver;

    if-eqz v0, :cond_4

    .line 174
    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 175
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/e;->a:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    if-eqz v0, :cond_3

    .line 176
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ali/telescope/data/DeviceInfoManager;->getApiLevel()I

    move-result v0

    const/16 v1, 0x10

    if-lt v0, v1, :cond_2

    .line 177
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Landroid/view/ViewTreeObserver;

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/b;

    iget-object v1, v1, Lcom/ali/telescope/internal/plugins/e/b;->a:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 178
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Landroid/view/ViewTreeObserver;

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object v1, v1, Lcom/ali/telescope/internal/plugins/e/e;->a:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    goto :goto_2

    .line 180
    :cond_2
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Landroid/view/ViewTreeObserver;

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/b;

    iget-object v1, v1, Lcom/ali/telescope/internal/plugins/e/b;->a:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 181
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Landroid/view/ViewTreeObserver;

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object v1, v1, Lcom/ali/telescope/internal/plugins/e/e;->a:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 183
    :goto_2
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Landroid/view/ViewTreeObserver;

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/a$b;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 185
    :cond_3
    iget v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->s:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->s:I

    .line 187
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/e;

    invoke-virtual {v1, v0}, Lcom/ali/telescope/internal/plugins/e/e;->a(I)Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    move-result-object v0

    iput-object v0, v1, Lcom/ali/telescope/internal/plugins/e/e;->a:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    .line 188
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/b;

    iget v1, p0, Lcom/ali/telescope/internal/plugins/e/a;->s:I

    invoke-virtual {v0, v1}, Lcom/ali/telescope/internal/plugins/e/b;->a(I)Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    move-result-object v1

    iput-object v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->a:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    .line 189
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Landroid/view/ViewTreeObserver;

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/b;

    iget-object v1, v1, Lcom/ali/telescope/internal/plugins/e/b;->a:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 190
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Landroid/view/ViewTreeObserver;

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object v1, v1, Lcom/ali/telescope/internal/plugins/e/e;->a:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 191
    new-instance v0, Lcom/ali/telescope/internal/plugins/e/a$b;

    iget v1, p0, Lcom/ali/telescope/internal/plugins/e/a;->s:I

    invoke-direct {v0, p0, v1}, Lcom/ali/telescope/internal/plugins/e/a$b;-><init>(Lcom/ali/telescope/internal/plugins/e/a;I)V

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/a$b;

    .line 192
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Landroid/view/ViewTreeObserver;

    invoke-virtual {v1, v0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 199
    :cond_4
    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->s:Z

    if-eqz v0, :cond_5

    .line 200
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 201
    invoke-virtual {v0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v1

    .line 202
    instance-of v2, v1, Lcom/ali/telescope/internal/plugins/e/a$c;

    if-nez v2, :cond_5

    .line 203
    new-instance v2, Lcom/ali/telescope/internal/plugins/e/a$c;

    invoke-direct {v2, p0, v1}, Lcom/ali/telescope/internal/plugins/e/a$c;-><init>(Lcom/ali/telescope/internal/plugins/e/a;Landroid/view/Window$Callback;)V

    invoke-virtual {v0, v2}, Landroid/view/Window;->setCallback(Landroid/view/Window$Callback;)V

    .line 207
    :cond_5
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    if-eqz v0, :cond_6

    .line 208
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/e;

    invoke-virtual {v1, p1}, Lcom/ali/telescope/internal/plugins/e/e;->a(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/ali/telescope/internal/plugins/e/i;->e:Ljava/lang/String;

    .line 209
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/e;

    invoke-virtual {v1, p1}, Lcom/ali/telescope/internal/plugins/e/e;->getPageHashCode(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/ali/telescope/internal/plugins/e/i;->f:Ljava/lang/String;

    .line 212
    :cond_6
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/b;

    if-eqz v0, :cond_7

    .line 213
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Landroid/view/View;

    invoke-virtual {v0, p1, v1}, Lcom/ali/telescope/internal/plugins/e/b;->a(Landroid/app/Activity;Landroid/view/View;)V

    nop

    :cond_7
    :goto_3
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 4

    .line 238
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/e/a;->i:J

    .line 239
    iget-short p1, p0, Lcom/ali/telescope/internal/plugins/e/a;->c:S

    add-int/lit8 p1, p1, -0x1

    int-to-short p1, p1

    iput-short p1, p0, Lcom/ali/telescope/internal/plugins/e/a;->c:S

    .line 240
    iget-short p1, p0, Lcom/ali/telescope/internal/plugins/e/a;->c:S

    if-gez p1, :cond_0

    const/4 p1, 0x0

    .line 241
    iput-short p1, p0, Lcom/ali/telescope/internal/plugins/e/a;->c:S

    .line 244
    :cond_0
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Lcom/ali/telescope/internal/plugins/e/e;

    if-eqz p1, :cond_1

    .line 245
    iget-short p1, p0, Lcom/ali/telescope/internal/plugins/e/a;->c:S

    if-nez p1, :cond_1

    const/4 p1, 0x0

    .line 247
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/a;->a:Landroid/view/View;

    :cond_1
    return-void
.end method
