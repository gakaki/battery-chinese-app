.class public Lio/dcloud/feature/ui/a;
.super Ljava/lang/Object;

# interfaces
.implements Lio/dcloud/common/DHInterface/ISysEventListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/dcloud/feature/ui/a$a;
    }
.end annotation


# instance fields
.field a:Lio/dcloud/common/DHInterface/IWebview;

.field b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/dcloud/feature/ui/c;",
            ">;"
        }
    .end annotation
.end field

.field c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/dcloud/feature/ui/c;",
            ">;"
        }
    .end annotation
.end field

.field d:Lio/dcloud/common/DHInterface/AbsMgr;

.field e:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lio/dcloud/feature/ui/b;",
            ">;"
        }
    .end annotation
.end field

.field f:Lio/dcloud/common/DHInterface/IApp;

.field g:Lio/dcloud/common/DHInterface/IActivityHandler;

.field h:Z

.field i:Z

.field j:Z

.field k:Landroid/content/SharedPreferences;

.field private l:Lio/dcloud/feature/ui/c;

.field private m:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field n:Z

.field o:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/dcloud/feature/ui/c;",
            ">;"
        }
    .end annotation
.end field

.field private p:Lio/dcloud/feature/ui/a$a;

.field q:Ljava/lang/StringBuffer;

.field r:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lio/dcloud/common/DHInterface/AbsMgr;Lio/dcloud/common/DHInterface/IApp;)V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/feature/ui/a;->a:Lio/dcloud/common/DHInterface/IWebview;

    iput-object v0, p0, Lio/dcloud/feature/ui/a;->b:Ljava/util/List;

    .line 10
    new-instance v1, Ljava/util/ArrayList;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v1, p0, Lio/dcloud/feature/ui/a;->c:Ljava/util/List;

    .line 12
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lio/dcloud/feature/ui/a;->e:Ljava/util/HashMap;

    iput-object v0, p0, Lio/dcloud/feature/ui/a;->f:Lio/dcloud/common/DHInterface/IApp;

    iput-object v0, p0, Lio/dcloud/feature/ui/a;->g:Lio/dcloud/common/DHInterface/IActivityHandler;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lio/dcloud/feature/ui/a;->h:Z

    iput-boolean v1, p0, Lio/dcloud/feature/ui/a;->i:Z

    iput-boolean v1, p0, Lio/dcloud/feature/ui/a;->j:Z

    .line 30
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lio/dcloud/feature/ui/a;->m:Ljava/util/List;

    iput-boolean v1, p0, Lio/dcloud/feature/ui/a;->n:Z

    iput-object v0, p0, Lio/dcloud/feature/ui/a;->o:Ljava/util/ArrayList;

    .line 542
    new-instance v0, Lio/dcloud/feature/ui/a$a;

    invoke-direct {v0, p0}, Lio/dcloud/feature/ui/a$a;-><init>(Lio/dcloud/feature/ui/a;)V

    iput-object v0, p0, Lio/dcloud/feature/ui/a;->p:Lio/dcloud/feature/ui/a$a;

    .line 644
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lio/dcloud/feature/ui/a;->q:Ljava/lang/StringBuffer;

    .line 648
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/dcloud/feature/ui/a;->r:Ljava/util/HashMap;

    .line 649
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "new AppWidgetMgr   "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "appid=="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p2}, Lio/dcloud/common/DHInterface/IApp;->obtainAppId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "IAN"

    invoke-static {v2, v0}, Lio/dcloud/common/adapter/util/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lio/dcloud/feature/ui/a;->d:Lio/dcloud/common/DHInterface/AbsMgr;

    iput-object p2, p0, Lio/dcloud/feature/ui/a;->f:Lio/dcloud/common/DHInterface/IApp;

    .line 653
    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object p1

    invoke-virtual {p1}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 654
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "pdr"

    .line 655
    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/ui/a;->k:Landroid/content/SharedPreferences;

    .line 657
    invoke-interface {p2}, Lio/dcloud/common/DHInterface/IAppInfo;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-static {p1}, Lio/src/dcloud/adapter/DCloudAdapterUtil;->getIActivityHandler(Landroid/app/Activity;)Lio/dcloud/common/DHInterface/IActivityHandler;

    move-result-object p1

    if-eqz p1, :cond_0

    iput-object p1, p0, Lio/dcloud/feature/ui/a;->g:Lio/dcloud/common/DHInterface/IActivityHandler;

    .line 661
    :cond_0
    sget-object p1, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onKeyUp:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    invoke-interface {p2, p0, p1}, Lio/dcloud/common/DHInterface/IApp;->registerSysEventListener(Lio/dcloud/common/DHInterface/ISysEventListener;Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;)V

    .line 662
    sget-object p1, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onKeyDown:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    invoke-interface {p2, p0, p1}, Lio/dcloud/common/DHInterface/IApp;->registerSysEventListener(Lio/dcloud/common/DHInterface/ISysEventListener;Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;)V

    .line 663
    sget-object p1, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onKeyLongPress:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    invoke-interface {p2, p0, p1}, Lio/dcloud/common/DHInterface/IApp;->registerSysEventListener(Lio/dcloud/common/DHInterface/ISysEventListener;Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;)V

    .line 664
    sget-object p1, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onWebAppSrcUpZip:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    invoke-interface {p2, p0, p1}, Lio/dcloud/common/DHInterface/IApp;->registerSysEventListener(Lio/dcloud/common/DHInterface/ISysEventListener;Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;)V

    return-void
.end method

.method private a(Ljava/lang/String;Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;Ljava/lang/String;IZ)Z
    .locals 8

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p3, v0, v1

    .line 33
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v0, v3

    const-string/jumbo v2, "{keyType:\'%s\',keyCode:%d}"

    invoke-static {v2, v0}, Lio/dcloud/common/util/StringUtil;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lio/dcloud/feature/ui/a;->b:Ljava/util/List;

    if-eqz v2, :cond_9

    .line 35
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    .line 36
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "syncExecBaseEvent windowCount = "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "AppWidgetMgr"

    invoke-static {v5, v4}, Lio/dcloud/common/adapter/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    sub-int/2addr v2, v3

    move v4, v2

    :goto_0
    if-ltz v4, :cond_9

    iget-object v5, p0, Lio/dcloud/feature/ui/a;->b:Ljava/util/List;

    .line 38
    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/dcloud/feature/ui/c;

    if-eqz v5, :cond_8

    .line 39
    iget-object v6, v5, Lio/dcloud/feature/ui/b;->h:Lio/dcloud/feature/ui/c;

    if-nez v6, :cond_8

    invoke-virtual {v5}, Lio/dcloud/feature/ui/c;->p()Z

    move-result v6

    if-nez v6, :cond_0

    iget-boolean v6, v5, Lio/dcloud/feature/ui/c;->G:Z

    if-eqz v6, :cond_8

    :cond_0
    iget-object v6, v5, Lio/dcloud/feature/ui/c;->z:Lio/dcloud/common/DHInterface/IFrameView;

    invoke-interface {v6}, Lio/dcloud/common/DHInterface/IFrameView;->getFrameType()I

    move-result v6

    const/4 v7, 0x6

    if-eq v6, v7, :cond_8

    const-string v6, "back"

    if-ne v2, v4, :cond_1

    .line 41
    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 42
    invoke-virtual {v5, p1, v0, p5}, Lio/dcloud/feature/ui/c;->c(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_1

    return v3

    .line 46
    :cond_1
    invoke-virtual {v5, p1, v0, p5}, Lio/dcloud/feature/ui/c;->b(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_1

    .line 50
    :cond_2
    sget-boolean v7, Lio/dcloud/common/util/BaseInfo;->USE_ACTIVITY_HANDLE_KEYEVENT:Z

    if-nez v7, :cond_8

    if-eqz p3, :cond_8

    .line 52
    invoke-virtual {v5, p3}, Lio/dcloud/feature/ui/c;->b(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_7

    sget-object v7, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onKeyDown:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    if-ne p2, v7, :cond_8

    .line 54
    invoke-virtual {v5, v6}, Lio/dcloud/feature/ui/c;->b(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    const/4 v6, 0x4

    if-eq p4, v6, :cond_7

    :cond_3
    const-string v6, "menu"

    .line 55
    invoke-virtual {v5, v6}, Lio/dcloud/feature/ui/c;->b(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    const/16 v6, 0x52

    if-eq p4, v6, :cond_7

    :cond_4
    const-string v6, "volumedown"

    .line 56
    invoke-virtual {v5, v6}, Lio/dcloud/feature/ui/c;->b(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    const/16 v6, 0x19

    if-eq p4, v6, :cond_7

    :cond_5
    const-string v6, "volumeup"

    .line 57
    invoke-virtual {v5, v6}, Lio/dcloud/feature/ui/c;->b(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_6

    const/16 v6, 0x18

    if-eq p4, v6, :cond_7

    :cond_6
    const-string v6, "search"

    .line 58
    invoke-virtual {v5, v6}, Lio/dcloud/feature/ui/c;->b(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_8

    const/16 v5, 0x54

    if-ne p4, v5, :cond_8

    :cond_7
    :goto_1
    const/4 v1, 0x1

    goto :goto_2

    :cond_8
    add-int/lit8 v4, v4, -0x1

    goto/16 :goto_0

    :cond_9
    :goto_2
    return v1
.end method

.method private f()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->l:Lio/dcloud/feature/ui/c;

    .line 8
    invoke-virtual {p0, v0}, Lio/dcloud/feature/ui/a;->d(Lio/dcloud/feature/ui/c;)V

    return-void
.end method

.method private h()V
    .locals 4

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->c:Ljava/util/List;

    .line 1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/dcloud/feature/ui/c;

    .line 2
    iget-boolean v2, v1, Lio/dcloud/feature/ui/c;->E:Z

    if-eqz v2, :cond_0

    .line 3
    iget-object v2, v1, Lio/dcloud/feature/ui/c;->z:Lio/dcloud/common/DHInterface/IFrameView;

    invoke-interface {v2}, Lio/dcloud/common/DHInterface/IFrameView;->obtainWebView()Lio/dcloud/common/DHInterface/IWebview;

    move-result-object v2

    iget-object v3, v1, Lio/dcloud/feature/ui/c;->A:Ljava/lang/String;

    invoke-interface {v2, v3}, Lio/dcloud/common/DHInterface/IWebview;->loadUrl(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 4
    iput-boolean v2, v1, Lio/dcloud/feature/ui/c;->E:Z

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method a(Ljava/lang/String;)Lio/dcloud/feature/ui/b;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->e:Ljava/util/HashMap;

    .line 2
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/dcloud/feature/ui/b;

    return-object p1
.end method

.method a(I)Lio/dcloud/feature/ui/c;
    .locals 4

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->c:Ljava/util/List;

    .line 16
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    iget-object v2, p0, Lio/dcloud/feature/ui/a;->c:Ljava/util/List;

    .line 18
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/dcloud/feature/ui/c;

    .line 19
    iget-object v3, v2, Lio/dcloud/feature/ui/c;->z:Lio/dcloud/common/DHInterface/IFrameView;

    invoke-interface {v3}, Lio/dcloud/common/DHInterface/IFrameView;->getFrameType()I

    move-result v3

    if-ne v3, p1, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method a(Lio/dcloud/common/DHInterface/IFrameView;)Lio/dcloud/feature/ui/c;
    .locals 4

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->c:Ljava/util/List;

    .line 20
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    iget-object v2, p0, Lio/dcloud/feature/ui/a;->c:Ljava/util/List;

    .line 22
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/dcloud/feature/ui/c;

    .line 23
    iget-object v3, v2, Lio/dcloud/feature/ui/c;->z:Lio/dcloud/common/DHInterface/IFrameView;

    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method declared-synchronized a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/dcloud/feature/ui/c;
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lio/dcloud/feature/ui/a;->c:Ljava/util/List;

    .line 24
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    iget-object v2, p0, Lio/dcloud/feature/ui/a;->c:Ljava/util/List;

    .line 26
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/dcloud/feature/ui/c;

    .line 27
    iget-object v3, v2, Lio/dcloud/feature/ui/c;->z:Lio/dcloud/common/DHInterface/IFrameView;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 28
    invoke-virtual {v2}, Lio/dcloud/feature/ui/c;->m()Ljava/lang/String;

    move-result-object v4

    .line 29
    invoke-static {p1, v3}, Lio/dcloud/common/util/PdrUtil;->isEquals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    iget-object v3, v2, Lio/dcloud/feature/ui/b;->l:Ljava/lang/String;

    .line 30
    invoke-static {p2, v3}, Lio/dcloud/common/util/PdrUtil;->isEquals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 31
    invoke-static {p3, v4}, Lio/dcloud/common/util/PdrUtil;->isEquals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 32
    :cond_0
    invoke-virtual {v2}, Lio/dcloud/feature/ui/c;->r()Lio/dcloud/common/DHInterface/IWebview;

    move-result-object v3

    invoke-virtual {p0, v3}, Lio/dcloud/feature/ui/a;->a(Lio/dcloud/common/DHInterface/IWebview;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_1

    monitor-exit p0

    return-object v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    monitor-exit p0

    const/4 p1, 0x0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method a()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->c:Ljava/util/List;

    .line 3
    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method a(Lio/dcloud/common/DHInterface/IApp;Lio/dcloud/common/DHInterface/IWebview;)V
    .locals 3

    const-string v0, "plusrequire"

    .line 67
    invoke-interface {p2, v0}, Lio/dcloud/common/DHInterface/IWebview;->getWebviewProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "none"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "_www/__wap2app.js"

    .line 68
    invoke-interface {p1, v1, v0}, Lio/dcloud/common/DHInterface/IApp;->convert2AbsFullPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Lio/dcloud/common/DHInterface/IWebview;->appendPreloadJsFile(Ljava/lang/String;)V

    const-string v0, "_www/__wap2appconfig.js"

    .line 69
    invoke-interface {p1, v1, v0}, Lio/dcloud/common/DHInterface/IApp;->convert2AbsFullPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Lio/dcloud/common/DHInterface/IWebview;->appendPreloadJsFile(Ljava/lang/String;)V

    .line 71
    :cond_0
    invoke-interface {p2}, Lio/dcloud/common/DHInterface/IWebview;->obtainFullUrl()Ljava/lang/String;

    move-result-object v0

    const-string v2, "_www/server_index_append.js"

    invoke-interface {p1, v0, v2}, Lio/dcloud/common/DHInterface/IApp;->convert2AbsFullPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    .line 72
    invoke-interface {p2, v0, v2}, Lio/dcloud/common/DHInterface/IWebview;->setPreloadJsFile(Ljava/lang/String;Z)V

    const-string v0, "_www/server_index_append.css"

    .line 73
    invoke-interface {p1, v1, v0}, Lio/dcloud/common/DHInterface/IApp;->convert2AbsFullPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 74
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 75
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 76
    invoke-interface {p2, v0, v1}, Lio/dcloud/common/DHInterface/IWebview;->setCssFile(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string v0, "_www/__wap2app.css"

    .line 78
    invoke-interface {p1, v1, v0}, Lio/dcloud/common/DHInterface/IApp;->convert2AbsFullPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 79
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 80
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 81
    invoke-interface {p2, p1, v1}, Lio/dcloud/common/DHInterface/IWebview;->setCssFile(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method a(Ljava/lang/String;Lio/dcloud/feature/ui/b;)V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->e:Ljava/util/HashMap;

    .line 1
    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method a(Ljava/lang/String;Lio/dcloud/feature/ui/c;I)V
    .locals 1

    iget-object p1, p0, Lio/dcloud/feature/ui/a;->b:Ljava/util/List;

    if-nez p1, :cond_0

    .line 5
    new-instance p1, Ljava/util/ArrayList;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {p1}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/ui/a;->b:Ljava/util/List;

    :cond_0
    iget-object p1, p0, Lio/dcloud/feature/ui/a;->b:Ljava/util/List;

    .line 7
    invoke-interface {p1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lio/dcloud/feature/ui/a;->b:Ljava/util/List;

    .line 8
    invoke-interface {p1, p3, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    :cond_1
    iget-object p1, p0, Lio/dcloud/feature/ui/a;->c:Ljava/util/List;

    iget-object p2, p0, Lio/dcloud/feature/ui/a;->p:Lio/dcloud/feature/ui/a$a;

    .line 12
    invoke-static {p1, p2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    iget-object p1, p0, Lio/dcloud/feature/ui/a;->b:Ljava/util/List;

    iget-object p2, p0, Lio/dcloud/feature/ui/a;->p:Lio/dcloud/feature/ui/a$a;

    .line 13
    invoke-static {p1, p2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method

.method a(Lio/dcloud/common/DHInterface/IWebview;)Z
    .locals 3

    .line 14
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->obtainFrameView()Lio/dcloud/common/DHInterface/IFrameView;

    move-result-object v0

    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IFrameView;->getFrameType()I

    move-result v0

    const/4 v1, 0x6

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1

    .line 15
    invoke-virtual {p0, p1}, Lio/dcloud/feature/ui/a;->b(Lio/dcloud/common/DHInterface/IWebview;)Z

    move-result p1

    if-eqz p1, :cond_0

    return v2

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    return v2
.end method

.method a(Lio/dcloud/feature/ui/c;)Z
    .locals 3

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->f:Lio/dcloud/common/DHInterface/IApp;

    .line 59
    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IApp;->obtainAppId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/dcloud/feature/ui/a;->c(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 60
    iput-boolean v1, p1, Lio/dcloud/feature/ui/c;->E:Z

    .line 62
    :cond_0
    iget-boolean v0, p1, Lio/dcloud/feature/ui/c;->E:Z

    if-eqz v0, :cond_1

    iget-object v0, p1, Lio/dcloud/feature/ui/c;->A:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lio/dcloud/feature/ui/a;->b(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 63
    invoke-virtual {p1}, Lio/dcloud/feature/ui/c;->r()Lio/dcloud/common/DHInterface/IWebview;

    move-result-object v0

    iget-object v2, p1, Lio/dcloud/feature/ui/c;->A:Ljava/lang/String;

    invoke-interface {v0, v2}, Lio/dcloud/common/DHInterface/IWebview;->loadUrl(Ljava/lang/String;)V

    .line 64
    iput-boolean v1, p1, Lio/dcloud/feature/ui/c;->E:Z

    .line 66
    :cond_1
    iget-boolean p1, p1, Lio/dcloud/feature/ui/c;->E:Z

    return p1
.end method

.method declared-synchronized b()Ljava/lang/String;
    .locals 6

    monitor-enter p0

    .line 3
    :try_start_0
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lio/dcloud/feature/ui/a;->c:Ljava/util/List;

    .line 5
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/dcloud/feature/ui/c;

    .line 7
    invoke-virtual {v3}, Lio/dcloud/feature/ui/c;->r()Lio/dcloud/common/DHInterface/IWebview;

    move-result-object v5

    invoke-virtual {p0, v5}, Lio/dcloud/feature/ui/a;->a(Lio/dcloud/common/DHInterface/IWebview;)Z

    move-result v5

    if-nez v5, :cond_0

    invoke-virtual {v3}, Lio/dcloud/feature/ui/c;->p()Z

    move-result v5

    if-nez v5, :cond_0

    .line 8
    invoke-virtual {v3}, Lio/dcloud/feature/ui/c;->h()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    if-eqz v2, :cond_2

    .line 13
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    sub-int/2addr v1, v4

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuffer;->delete(II)Ljava/lang/StringBuffer;

    :cond_2
    const-string v1, "]"

    .line 14
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 15
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method public b(Lio/dcloud/common/DHInterface/IFrameView;)V
    .locals 3

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->d:Lio/dcloud/common/DHInterface/AbsMgr;

    .line 1
    sget-object v1, Lio/dcloud/common/DHInterface/IMgr$MgrType;->WindowMgr:Lio/dcloud/common/DHInterface/IMgr$MgrType;

    const/16 v2, 0x8

    invoke-interface {v0, v1, v2, p1}, Lio/dcloud/common/DHInterface/IMgr;->processEvent(Lio/dcloud/common/DHInterface/IMgr$MgrType;ILjava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method b(Lio/dcloud/feature/ui/c;)V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->b:Ljava/util/List;

    .line 16
    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->c:Ljava/util/List;

    .line 17
    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method b(Lio/dcloud/common/DHInterface/IWebview;)Z
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->a:Lio/dcloud/common/DHInterface/IWebview;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public b(Ljava/lang/String;)Z
    .locals 3

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->g:Lio/dcloud/common/DHInterface/IActivityHandler;

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    if-eqz p1, :cond_3

    .line 19
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/dcloud/common/util/PdrUtil;->isNetPath(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->f:Lio/dcloud/common/DHInterface/IApp;

    .line 20
    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IApp;->obtainAppId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/dcloud/feature/ui/a;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->f:Lio/dcloud/common/DHInterface/IApp;

    .line 22
    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IApp;->obtainAppId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/dcloud/common/util/BaseInfo;->isWap2AppAppid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "file://"

    .line 23
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    .line 24
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 26
    :cond_0
    invoke-static {p1}, Lio/dcloud/common/util/PdrUtil;->stripAnchor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/dcloud/common/util/PdrUtil;->stripQuery(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->f:Lio/dcloud/common/DHInterface/IApp;

    .line 27
    invoke-interface {v0, p1}, Lio/dcloud/common/DHInterface/IApp;->convert2RelPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "_www"

    .line 28
    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x5

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    :cond_1
    iget-object v2, p0, Lio/dcloud/feature/ui/a;->f:Lio/dcloud/common/DHInterface/IApp;

    .line 29
    invoke-static {v2, v0}, Lio/dcloud/common/util/BaseInfo;->containsInTemplate(Lio/dcloud/common/DHInterface/IApp;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 30
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 35
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "hasFile = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ";filePath="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/dcloud/common/adapter/util/Logger;->d(Ljava/lang/String;)V

    :cond_3
    return v1
.end method

.method c(Lio/dcloud/feature/ui/c;)I
    .locals 4

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->b:Ljava/util/List;

    .line 2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v1, v0, -0x1

    :goto_0
    if-ltz v1, :cond_1

    iget-object v2, p0, Lio/dcloud/feature/ui/a;->b:Ljava/util/List;

    .line 5
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/dcloud/feature/ui/c;

    .line 6
    iget v2, v2, Lio/dcloud/feature/ui/c;->F:I

    .line 7
    iget v3, p1, Lio/dcloud/feature/ui/c;->F:I

    if-gt v2, v3, :cond_0

    add-int/lit8 v0, v1, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_1
    :goto_1
    return v0
.end method

.method c()Lio/dcloud/feature/ui/c;
    .locals 1

    const/4 v0, 0x2

    .line 9
    invoke-virtual {p0, v0}, Lio/dcloud/feature/ui/a;->a(I)Lio/dcloud/feature/ui/c;

    move-result-object v0

    return-object v0
.end method

.method public c(Lio/dcloud/common/DHInterface/IFrameView;)V
    .locals 3

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->d:Lio/dcloud/common/DHInterface/AbsMgr;

    .line 1
    sget-object v1, Lio/dcloud/common/DHInterface/IMgr$MgrType;->WindowMgr:Lio/dcloud/common/DHInterface/IMgr$MgrType;

    const/16 v2, 0x16

    invoke-interface {v0, v1, v2, p1}, Lio/dcloud/common/DHInterface/IMgr;->processEvent(Lio/dcloud/common/DHInterface/IMgr$MgrType;ILjava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method c(Lio/dcloud/common/DHInterface/IWebview;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/feature/ui/a;->a:Lio/dcloud/common/DHInterface/IWebview;

    return-void
.end method

.method c(Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method d()Lio/dcloud/feature/ui/c;
    .locals 1

    const/4 v0, 0x3

    .line 1
    invoke-virtual {p0, v0}, Lio/dcloud/feature/ui/a;->a(I)Lio/dcloud/feature/ui/c;

    move-result-object v0

    return-object v0
.end method

.method d(Lio/dcloud/feature/ui/c;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    .line 2
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AppWidgetMgr.hideMaskLayer "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lio/dcloud/feature/ui/c;->A:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/dcloud/common/adapter/util/Logger;->d(Ljava/lang/String;)V

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->d:Lio/dcloud/common/DHInterface/AbsMgr;

    .line 3
    sget-object v1, Lio/dcloud/common/DHInterface/IMgr$MgrType;->WindowMgr:Lio/dcloud/common/DHInterface/IMgr$MgrType;

    iget-object v2, p1, Lio/dcloud/feature/ui/c;->z:Lio/dcloud/common/DHInterface/IFrameView;

    const/16 v3, 0x1e

    invoke-interface {v0, v1, v3, v2}, Lio/dcloud/common/DHInterface/IMgr;->processEvent(Lio/dcloud/common/DHInterface/IMgr$MgrType;ILjava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x0

    .line 4
    iput-boolean v0, p1, Lio/dcloud/feature/ui/c;->D:Z

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->o:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    .line 5
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method declared-synchronized e()Ljava/lang/String;
    .locals 6

    monitor-enter p0

    .line 3
    :try_start_0
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lio/dcloud/feature/ui/a;->c:Ljava/util/List;

    .line 5
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/dcloud/feature/ui/c;

    .line 7
    invoke-virtual {v3}, Lio/dcloud/feature/ui/c;->o()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v3}, Lio/dcloud/feature/ui/c;->p()Z

    move-result v5

    if-nez v5, :cond_0

    .line 8
    invoke-virtual {v3}, Lio/dcloud/feature/ui/c;->h()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    if-eqz v2, :cond_2

    .line 13
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    sub-int/2addr v1, v4

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuffer;->delete(II)Ljava/lang/StringBuffer;

    :cond_2
    const-string v1, "]"

    .line 14
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 15
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method e(Lio/dcloud/feature/ui/c;)V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->c:Ljava/util/List;

    .line 1
    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->c:Ljava/util/List;

    .line 2
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method f(Lio/dcloud/feature/ui/c;)V
    .locals 3

    .line 1
    iget-boolean v0, p1, Lio/dcloud/feature/ui/c;->D:Z

    if-nez v0, :cond_1

    .line 2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AppWidgetMgr.showMaskLayer "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lio/dcloud/feature/ui/c;->A:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/dcloud/common/adapter/util/Logger;->d(Ljava/lang/String;)V

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->o:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 4
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/dcloud/feature/ui/a;->o:Ljava/util/ArrayList;

    :cond_0
    const/4 v0, 0x1

    .line 5
    iput-boolean v0, p1, Lio/dcloud/feature/ui/c;->D:Z

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->o:Ljava/util/ArrayList;

    .line 6
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->d:Lio/dcloud/common/DHInterface/AbsMgr;

    .line 7
    sget-object v1, Lio/dcloud/common/DHInterface/IMgr$MgrType;->WindowMgr:Lio/dcloud/common/DHInterface/IMgr$MgrType;

    iget-object p1, p1, Lio/dcloud/feature/ui/c;->z:Lio/dcloud/common/DHInterface/IFrameView;

    const/16 v2, 0x1d

    invoke-interface {v0, v1, v2, p1}, Lio/dcloud/common/DHInterface/IMgr;->processEvent(Lio/dcloud/common/DHInterface/IMgr$MgrType;ILjava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method g()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/feature/ui/a;->a:Lio/dcloud/common/DHInterface/IWebview;

    return-void
.end method

.method g(Lio/dcloud/feature/ui/c;)V
    .locals 3

    const-string v0, "Map_Path"

    const-string v1, "sortNWindowByZIndex beign"

    .line 1
    invoke-static {v0, v1}, Lio/dcloud/common/adapter/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->c:Ljava/util/List;

    iget-object v1, p0, Lio/dcloud/feature/ui/a;->p:Lio/dcloud/feature/ui/a$a;

    .line 2
    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->b:Ljava/util/List;

    iget-object v1, p0, Lio/dcloud/feature/ui/a;->p:Lio/dcloud/feature/ui/a$a;

    .line 3
    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->d:Lio/dcloud/common/DHInterface/AbsMgr;

    .line 4
    sget-object v1, Lio/dcloud/common/DHInterface/IMgr$MgrType;->WindowMgr:Lio/dcloud/common/DHInterface/IMgr$MgrType;

    iget-object p1, p1, Lio/dcloud/feature/ui/c;->z:Lio/dcloud/common/DHInterface/IFrameView;

    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IFrameView;->obtainWebAppRootView()Lio/dcloud/common/DHInterface/IWebAppRootView;

    move-result-object p1

    const/16 v2, 0x1a

    invoke-interface {v0, v1, v2, p1}, Lio/dcloud/common/DHInterface/IMgr;->processEvent(Lio/dcloud/common/DHInterface/IMgr$MgrType;ILjava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method i()V
    .locals 8

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->d:Lio/dcloud/common/DHInterface/AbsMgr;

    .line 1
    sget-object v1, Lio/dcloud/common/DHInterface/IMgr$MgrType;->WindowMgr:Lio/dcloud/common/DHInterface/IMgr$MgrType;

    iget-object v2, p0, Lio/dcloud/feature/ui/a;->f:Lio/dcloud/common/DHInterface/IApp;

    const/16 v3, 0x2c

    invoke-interface {v0, v1, v3, v2}, Lio/dcloud/common/DHInterface/IMgr;->processEvent(Lio/dcloud/common/DHInterface/IMgr$MgrType;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/dcloud/common/DHInterface/IFrameView;

    .line 2
    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IFrameView;->getFrameType()I

    move-result v1

    const/4 v2, 0x5

    const/4 v3, 0x4

    const/4 v4, 0x1

    const/4 v5, 0x2

    if-eq v1, v5, :cond_0

    if-eq v1, v3, :cond_0

    if-eq v1, v2, :cond_0

    .line 5
    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IFrameView;->obtainApp()Lio/dcloud/common/DHInterface/IApp;

    move-result-object v0

    invoke-interface {v0, v4}, Lio/dcloud/common/DHInterface/IApp;->setNeedRefreshApp(Z)V

    goto :goto_3

    .line 7
    :cond_0
    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IFrameView;->obtainApp()Lio/dcloud/common/DHInterface/IApp;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lio/dcloud/common/DHInterface/IApp;->setNeedRefreshApp(Z)V

    iget-object v0, p0, Lio/dcloud/feature/ui/a;->c:Ljava/util/List;

    .line 8
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 9
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    sub-int/2addr v0, v4

    :goto_0
    if-ltz v0, :cond_4

    iget-object v6, p0, Lio/dcloud/feature/ui/a;->c:Ljava/util/List;

    .line 11
    invoke-interface {v6, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lio/dcloud/feature/ui/c;

    .line 12
    iget-object v7, v6, Lio/dcloud/feature/ui/c;->z:Lio/dcloud/common/DHInterface/IFrameView;

    invoke-interface {v7}, Lio/dcloud/common/DHInterface/IFrameView;->getFrameType()I

    move-result v7

    if-ne v7, v5, :cond_1

    .line 14
    iget-object v7, v6, Lio/dcloud/feature/ui/c;->z:Lio/dcloud/common/DHInterface/IFrameView;

    invoke-interface {v7}, Lio/dcloud/common/DHInterface/IFrameView;->obtainApp()Lio/dcloud/common/DHInterface/IApp;

    move-result-object v7

    iget-object v6, v6, Lio/dcloud/feature/ui/c;->z:Lio/dcloud/common/DHInterface/IFrameView;

    invoke-interface {v6}, Lio/dcloud/common/DHInterface/IFrameView;->obtainWebView()Lio/dcloud/common/DHInterface/IWebview;

    move-result-object v6

    invoke-virtual {p0, v7, v6}, Lio/dcloud/feature/ui/a;->a(Lio/dcloud/common/DHInterface/IApp;Lio/dcloud/common/DHInterface/IWebview;)V

    goto :goto_2

    :cond_1
    if-eq v7, v3, :cond_3

    if-ne v7, v2, :cond_2

    goto :goto_1

    .line 18
    :cond_2
    iget-object v7, v6, Lio/dcloud/feature/ui/c;->z:Lio/dcloud/common/DHInterface/IFrameView;

    invoke-interface {v7}, Lio/dcloud/common/DHInterface/IFrameView;->obtainWebView()Lio/dcloud/common/DHInterface/IWebview;

    move-result-object v7

    invoke-virtual {v6, v7, v1, v6}, Lio/dcloud/feature/ui/c;->b(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONArray;Lio/dcloud/feature/ui/c;)V

    goto :goto_2

    .line 19
    :cond_3
    :goto_1
    invoke-virtual {v6, v6, v4}, Lio/dcloud/feature/ui/c;->a(Lio/dcloud/feature/ui/c;Z)V

    :goto_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_4
    :goto_3
    return-void
.end method

.method public onExecute(Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;Ljava/lang/Object;)Z
    .locals 11

    .line 1
    sget-boolean v0, Lio/dcloud/common/util/BaseInfo;->sDoingAnimation:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 3
    :cond_0
    sget-object v0, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onKeyUp:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    const/4 v2, 0x0

    if-eq p1, v0, :cond_4

    sget-object v3, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onKeyDown:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    if-eq p1, v3, :cond_4

    sget-object v3, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onKeyLongPress:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    if-ne p1, v3, :cond_1

    goto :goto_1

    .line 78
    :cond_1
    sget-object p2, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onStop:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    if-ne p1, p2, :cond_2

    iget-object p1, p0, Lio/dcloud/feature/ui/a;->c:Ljava/util/List;

    .line 79
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_16

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/dcloud/feature/ui/c;

    .line 80
    invoke-virtual {p2}, Lio/dcloud/feature/ui/c;->d()Lio/dcloud/common/adapter/ui/AdaFrameItem;

    move-result-object v0

    invoke-virtual {v0}, Lio/dcloud/common/adapter/ui/AdaFrameItem;->onDispose()Z

    .line 81
    invoke-virtual {p2}, Lio/dcloud/feature/ui/c;->d()Lio/dcloud/common/adapter/ui/AdaFrameItem;

    move-result-object p2

    invoke-virtual {p2}, Lio/dcloud/common/adapter/ui/AdaFrameItem;->dispose()V

    goto :goto_0

    .line 84
    :cond_2
    sget-object p2, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onWebAppSrcUpZip:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    if-ne p1, p2, :cond_3

    .line 86
    invoke-direct {p0}, Lio/dcloud/feature/ui/a;->f()V

    .line 87
    invoke-direct {p0}, Lio/dcloud/feature/ui/a;->h()V

    :cond_3
    const/4 v1, 0x0

    goto/16 :goto_9

    .line 88
    :cond_4
    :goto_1
    check-cast p2, [Ljava/lang/Object;

    .line 89
    aget-object p2, p2, v2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    const/16 v9, 0x19

    const/16 v10, 0x18

    if-ne p1, v0, :cond_10

    const/4 v3, 0x4

    if-ne p2, v3, :cond_c

    .line 93
    invoke-virtual {p0}, Lio/dcloud/feature/ui/a;->d()Lio/dcloud/feature/ui/c;

    move-result-object v3

    const/4 v4, 0x2

    if-eqz v3, :cond_5

    .line 96
    iget-object v5, v3, Lio/dcloud/feature/ui/c;->z:Lio/dcloud/common/DHInterface/IFrameView;

    new-array v6, v4, [Ljava/lang/Object;

    const-string v7, "back"

    aput-object v7, v6, v2

    .line 97
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v6, v1

    const-string/jumbo v8, "{keyType:\'%s\',keyCode:%d}"

    invoke-static {v8, v6}, Lio/dcloud/common/util/StringUtil;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 98
    invoke-virtual {v3, v7, v6, v2}, Lio/dcloud/feature/ui/c;->b(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_6

    iget-object v6, p0, Lio/dcloud/feature/ui/a;->c:Ljava/util/List;

    .line 99
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ne v6, v1, :cond_6

    iget-object v2, p0, Lio/dcloud/feature/ui/a;->d:Lio/dcloud/common/DHInterface/AbsMgr;

    .line 100
    sget-object v6, Lio/dcloud/common/DHInterface/IMgr$MgrType;->WindowMgr:Lio/dcloud/common/DHInterface/IMgr$MgrType;

    iget-object v7, p0, Lio/dcloud/feature/ui/a;->f:Lio/dcloud/common/DHInterface/IApp;

    const/16 v8, 0x14

    invoke-interface {v2, v6, v8, v7}, Lio/dcloud/common/DHInterface/IMgr;->processEvent(Lio/dcloud/common/DHInterface/IMgr$MgrType;ILjava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x1

    goto :goto_2

    :cond_5
    iget-object v5, p0, Lio/dcloud/feature/ui/a;->d:Lio/dcloud/common/DHInterface/AbsMgr;

    .line 104
    sget-object v6, Lio/dcloud/common/DHInterface/IMgr$MgrType;->WindowMgr:Lio/dcloud/common/DHInterface/IMgr$MgrType;

    iget-object v7, p0, Lio/dcloud/feature/ui/a;->f:Lio/dcloud/common/DHInterface/IApp;

    const/16 v8, 0x2b

    invoke-interface {v5, v6, v8, v7}, Lio/dcloud/common/DHInterface/IMgr;->processEvent(Lio/dcloud/common/DHInterface/IMgr$MgrType;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/dcloud/common/DHInterface/IFrameView;

    :cond_6
    :goto_2
    if-nez v2, :cond_b

    if-eqz v5, :cond_b

    .line 107
    invoke-interface {v5}, Lio/dcloud/common/DHInterface/IFrameView;->obtainWebView()Lio/dcloud/common/DHInterface/IWebview;

    move-result-object v6

    .line 108
    invoke-interface {v6}, Lio/dcloud/common/DHInterface/IWebview;->canGoBack()Z

    move-result v7

    if-eqz v7, :cond_7

    const/4 v2, -0x1

    .line 109
    invoke-interface {v6, v2}, Lio/dcloud/common/DHInterface/IWebview;->goBackOrForward(I)V

    const/4 v2, 0x1

    goto :goto_3

    :cond_7
    if-eqz v3, :cond_8

    .line 112
    invoke-virtual {p0, v3}, Lio/dcloud/feature/ui/a;->b(Lio/dcloud/feature/ui/c;)V

    .line 113
    invoke-virtual {v3}, Lio/dcloud/feature/ui/c;->e()V

    :cond_8
    :goto_3
    if-nez v2, :cond_b

    iget-object v2, p0, Lio/dcloud/feature/ui/a;->c:Ljava/util/List;

    iget-object v3, p0, Lio/dcloud/feature/ui/a;->p:Lio/dcloud/feature/ui/a$a;

    .line 116
    invoke-static {v2, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    iget-object v2, p0, Lio/dcloud/feature/ui/a;->b:Ljava/util/List;

    iget-object v3, p0, Lio/dcloud/feature/ui/a;->p:Lio/dcloud/feature/ui/a$a;

    .line 117
    invoke-static {v2, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    iget-object v2, p0, Lio/dcloud/feature/ui/a;->d:Lio/dcloud/common/DHInterface/AbsMgr;

    .line 118
    sget-object v3, Lio/dcloud/common/DHInterface/IMgr$MgrType;->WindowMgr:Lio/dcloud/common/DHInterface/IMgr$MgrType;

    iget-object v6, p0, Lio/dcloud/feature/ui/a;->f:Lio/dcloud/common/DHInterface/IApp;

    invoke-interface {v6}, Lio/dcloud/common/DHInterface/IAppInfo;->obtainWebAppRootView()Lio/dcloud/common/DHInterface/IWebAppRootView;

    move-result-object v6

    const/16 v7, 0x1a

    invoke-interface {v2, v3, v7, v6}, Lio/dcloud/common/DHInterface/IMgr;->processEvent(Lio/dcloud/common/DHInterface/IMgr$MgrType;ILjava/lang/Object;)Ljava/lang/Object;

    .line 119
    move-object v2, v5

    check-cast v2, Lio/dcloud/common/adapter/ui/AdaFrameItem;

    invoke-virtual {v2}, Lio/dcloud/common/adapter/ui/AdaFrameItem;->getAnimOptions()Lio/dcloud/common/adapter/util/AnimOptions;

    move-result-object v2

    const-string v6, "0"

    .line 122
    invoke-static {v6}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_9

    .line 123
    iget v7, v2, Lio/dcloud/common/adapter/util/AnimOptions;->duration_close:I

    invoke-static {v6, v7}, Lio/dcloud/common/util/PdrUtil;->parseInt(Ljava/lang/String;I)I

    move-result v6

    iput v6, v2, Lio/dcloud/common/adapter/util/AnimOptions;->duration_close:I

    goto :goto_4

    .line 125
    :cond_9
    iget v6, v2, Lio/dcloud/common/adapter/util/AnimOptions;->duration_show:I

    iput v6, v2, Lio/dcloud/common/adapter/util/AnimOptions;->duration_close:I

    .line 127
    :goto_4
    iput-byte v1, v2, Lio/dcloud/common/adapter/util/AnimOptions;->mOption:B

    const-string v6, "none"

    .line 129
    invoke-static {v6}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a

    const-string v6, "auto"

    :cond_a
    invoke-virtual {v2, v6}, Lio/dcloud/common/adapter/util/AnimOptions;->setCloseAnimType(Ljava/lang/String;)V

    iget-object v2, p0, Lio/dcloud/feature/ui/a;->d:Lio/dcloud/common/DHInterface/AbsMgr;

    .line 131
    invoke-interface {v2, v3, v4, v5}, Lio/dcloud/common/DHInterface/IMgr;->processEvent(Lio/dcloud/common/DHInterface/IMgr$MgrType;ILjava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x1

    :cond_b
    if-nez v2, :cond_10

    const-string v4, "back"

    const-string v6, "back"

    const/4 v8, 0x0

    move-object v3, p0

    move-object v5, p1

    move v7, p2

    .line 138
    invoke-direct/range {v3 .. v8}, Lio/dcloud/feature/ui/a;->a(Ljava/lang/String;Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;Ljava/lang/String;IZ)Z

    move-result v2

    goto :goto_5

    :cond_c
    const/16 v3, 0x52

    if-ne p2, v3, :cond_d

    const-string v4, "menu"

    const-string v6, "menu"

    const/4 v8, 0x0

    move-object v3, p0

    move-object v5, p1

    move v7, p2

    .line 141
    invoke-direct/range {v3 .. v8}, Lio/dcloud/feature/ui/a;->a(Ljava/lang/String;Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;Ljava/lang/String;IZ)Z

    move-result v2

    goto :goto_5

    :cond_d
    if-ne p2, v10, :cond_e

    const-string v4, "volumeup"

    const-string v6, "volumeup"

    const/4 v8, 0x0

    move-object v3, p0

    move-object v5, p1

    move v7, p2

    .line 143
    invoke-direct/range {v3 .. v8}, Lio/dcloud/feature/ui/a;->a(Ljava/lang/String;Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;Ljava/lang/String;IZ)Z

    move-result v2

    goto :goto_5

    :cond_e
    if-ne p2, v9, :cond_f

    const-string v4, "volumedown"

    const-string v6, "volumedown"

    const/4 v8, 0x0

    move-object v3, p0

    move-object v5, p1

    move v7, p2

    .line 145
    invoke-direct/range {v3 .. v8}, Lio/dcloud/feature/ui/a;->a(Ljava/lang/String;Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;Ljava/lang/String;IZ)Z

    move-result v2

    goto :goto_5

    :cond_f
    const/16 v3, 0x54

    if-ne p2, v3, :cond_10

    const-string v4, "search"

    const-string v6, "search"

    const/4 v8, 0x0

    move-object v3, p0

    move-object v5, p1

    move v7, p2

    .line 147
    invoke-direct/range {v3 .. v8}, Lio/dcloud/feature/ui/a;->a(Ljava/lang/String;Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;Ljava/lang/String;IZ)Z

    move-result v2

    :cond_10
    :goto_5
    if-ne p1, v0, :cond_11

    const-string v0, "keyup"

    :goto_6
    move-object v6, v0

    goto :goto_7

    .line 151
    :cond_11
    sget-object v0, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onKeyDown:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    if-ne p1, v0, :cond_12

    const-string v0, "keydown"

    goto :goto_6

    .line 152
    :cond_12
    sget-object v0, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onKeyLongPress:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    if-ne p1, v0, :cond_13

    const-string v0, "longpressed"

    goto :goto_6

    :cond_13
    const/4 v0, 0x0

    goto :goto_6

    .line 154
    :goto_7
    sget-boolean v0, Lio/dcloud/common/adapter/util/DeviceInfo;->isVolumeButtonEnabled:Z

    if-nez v0, :cond_14

    if-eq p2, v10, :cond_15

    if-ne p2, v9, :cond_14

    goto :goto_8

    :cond_14
    move v1, v2

    :cond_15
    :goto_8
    const/4 v8, 0x0

    move-object v3, p0

    move-object v4, v6

    move-object v5, p1

    move v7, p2

    .line 160
    invoke-direct/range {v3 .. v8}, Lio/dcloud/feature/ui/a;->a(Ljava/lang/String;Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;Ljava/lang/String;IZ)Z

    move-result p1

    or-int/2addr v1, p1

    :cond_16
    :goto_9
    return v1
.end method
