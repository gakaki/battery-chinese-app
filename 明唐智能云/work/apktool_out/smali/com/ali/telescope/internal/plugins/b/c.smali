.class public Lcom/ali/telescope/internal/plugins/b/c;
.super Lcom/ali/telescope/base/plugin/Plugin;
.source "AppEventDetectPlugin.java"


# instance fields
.field a:Landroid/app/Application$ActivityLifecycleCallbacks;

.field private a:Lcom/ali/telescope/base/report/IBeanReport;

.field private b:Lcom/ali/telescope/base/plugin/INameConverter;

.field private b:Lcom/ali/telescope/base/plugin/ITelescopeContext;

.field private e:I

.field private f:Z

.field private mApplication:Landroid/app/Application;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Lcom/ali/telescope/base/plugin/Plugin;-><init>()V

    .line 86
    new-instance v0, Lcom/ali/telescope/internal/plugins/b/c$1;

    invoke-direct {v0, p0}, Lcom/ali/telescope/internal/plugins/b/c$1;-><init>(Lcom/ali/telescope/internal/plugins/b/c;)V

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/b/c;->a:Landroid/app/Application$ActivityLifecycleCallbacks;

    return-void
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/b/c;)I
    .locals 2

    .line 27
    iget v0, p0, Lcom/ali/telescope/internal/plugins/b/c;->e:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/ali/telescope/internal/plugins/b/c;->e:I

    return v0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/b/c;I)I
    .locals 0

    .line 27
    iput p1, p0, Lcom/ali/telescope/internal/plugins/b/c;->e:I

    return p1
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/b/c;)Lcom/ali/telescope/base/plugin/INameConverter;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/ali/telescope/internal/plugins/b/c;->b:Lcom/ali/telescope/base/plugin/INameConverter;

    return-object p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/b/c;)Lcom/ali/telescope/base/plugin/ITelescopeContext;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/ali/telescope/internal/plugins/b/c;->b:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    return-object p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/b/c;)Lcom/ali/telescope/base/report/IBeanReport;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/ali/telescope/internal/plugins/b/c;->a:Lcom/ali/telescope/base/report/IBeanReport;

    return-object p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/b/c;)Z
    .locals 0

    .line 27
    iget-boolean p0, p0, Lcom/ali/telescope/internal/plugins/b/c;->f:Z

    return p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/b/c;Z)Z
    .locals 0

    .line 27
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/b/c;->f:Z

    return p1
.end method

.method static synthetic b(Lcom/ali/telescope/internal/plugins/b/c;)I
    .locals 2

    .line 27
    iget v0, p0, Lcom/ali/telescope/internal/plugins/b/c;->e:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lcom/ali/telescope/internal/plugins/b/c;->e:I

    return v0
.end method

.method private b(Landroid/app/Application;)V
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/b/c;->a:Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-virtual {p1, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    return-void
.end method

.method static synthetic c(Lcom/ali/telescope/internal/plugins/b/c;)I
    .locals 0

    .line 27
    iget p0, p0, Lcom/ali/telescope/internal/plugins/b/c;->e:I

    return p0
.end method


# virtual methods
.method public onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V
    .locals 0

    const/4 p3, 0x0

    .line 51
    iput p3, p0, Lcom/ali/telescope/internal/plugins/b/c;->boundType:I

    .line 52
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/b/c;->mApplication:Landroid/app/Application;

    .line 53
    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/b/c;->b:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    .line 55
    invoke-interface {p2}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->getBeanReport()Lcom/ali/telescope/base/report/IBeanReport;

    move-result-object p3

    iput-object p3, p0, Lcom/ali/telescope/internal/plugins/b/c;->a:Lcom/ali/telescope/base/report/IBeanReport;

    .line 56
    invoke-interface {p2}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->getNameConverter()Lcom/ali/telescope/base/plugin/INameConverter;

    move-result-object p2

    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/b/c;->b:Lcom/ali/telescope/base/plugin/INameConverter;

    .line 57
    invoke-direct {p0, p1}, Lcom/ali/telescope/internal/plugins/b/c;->b(Landroid/app/Application;)V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 73
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/b/c;->mApplication:Landroid/app/Application;

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/b/c;->a:Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-virtual {v0, v1}, Landroid/app/Application;->unregisterActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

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
