.class public Lcom/mtxny/ibms/BaseApplication;
.super Landroidx/multidex/MultiDexApplication;
.source "BaseApplication.java"


# static fields
.field public static instance:Lcom/mtxny/ibms/BaseApplication;

.field public static mActivitys:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 132
    new-instance v0, Lcom/mtxny/ibms/BaseApplication$1;

    invoke-direct {v0}, Lcom/mtxny/ibms/BaseApplication$1;-><init>()V

    invoke-static {v0}, Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;->setDefaultRefreshHeaderCreater(Lcom/scwang/smartrefresh/layout/api/DefaultRefreshHeaderCreater;)V

    .line 140
    new-instance v0, Lcom/mtxny/ibms/BaseApplication$2;

    invoke-direct {v0}, Lcom/mtxny/ibms/BaseApplication$2;-><init>()V

    invoke-static {v0}, Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;->setDefaultRefreshFooterCreater(Lcom/scwang/smartrefresh/layout/api/DefaultRefreshFooterCreater;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Landroidx/multidex/MultiDexApplication;-><init>()V

    return-void
.end method

.method private initCloudChannel(Landroid/content/Context;)V
    .locals 12

    .line 156
    :try_start_0
    invoke-static {p1}, Lcom/alibaba/sdk/android/push/noonesdk/PushServiceFactory;->init(Landroid/content/Context;)V

    .line 157
    invoke-static {}, Lcom/alibaba/sdk/android/push/noonesdk/PushServiceFactory;->getCloudPushService()Lcom/alibaba/sdk/android/push/CloudPushService;

    move-result-object v0

    const/4 v1, 0x2

    .line 158
    invoke-interface {v0, v1}, Lcom/alibaba/sdk/android/push/CloudPushService;->setLogLevel(I)V

    .line 159
    new-instance v2, Lcom/mtxny/ibms/BaseApplication$3;

    invoke-direct {v2, p0}, Lcom/mtxny/ibms/BaseApplication$3;-><init>(Lcom/mtxny/ibms/BaseApplication;)V

    invoke-interface {v0, p1, v2}, Lcom/alibaba/sdk/android/push/CloudPushService;->register(Landroid/content/Context;Lcom/alibaba/sdk/android/push/CommonCallback;)V

    .line 171
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v2, Lcom/mtxny/ibms/BaseApplication$4;

    invoke-direct {v2, p0, v0}, Lcom/mtxny/ibms/BaseApplication$4;-><init>(Lcom/mtxny/ibms/BaseApplication;Lcom/alibaba/sdk/android/push/CloudPushService;)V

    const-wide/16 v3, 0x3e8

    invoke-virtual {p1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 179
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-lt p1, v0, :cond_0

    const-string p1, "notification"

    .line 180
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/BaseApplication;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/NotificationManager;

    const-string v0, "1"

    const-string v2, "notification channel"

    const-string v3, "notification description"

    .line 188
    new-instance v4, Landroid/app/NotificationChannel;

    const/4 v5, 0x4

    invoke-direct {v4, v0, v2, v5}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 190
    invoke-virtual {v4, v3}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 192
    invoke-virtual {v4, v0}, Landroid/app/NotificationChannel;->enableLights(Z)V

    const/high16 v2, -0x10000

    .line 193
    invoke-virtual {v4, v2}, Landroid/app/NotificationChannel;->setLightColor(I)V

    .line 195
    invoke-virtual {v4, v0}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    const/16 v2, 0x9

    new-array v2, v2, [J

    const/4 v3, 0x0

    const-wide/16 v6, 0x64

    aput-wide v6, v2, v3

    const-wide/16 v6, 0xc8

    aput-wide v6, v2, v0

    const-wide/16 v8, 0x12c

    aput-wide v8, v2, v1

    const/4 v0, 0x3

    const-wide/16 v10, 0x190

    aput-wide v10, v2, v0

    const-wide/16 v0, 0x1f4

    aput-wide v0, v2, v5

    const/4 v0, 0x5

    aput-wide v10, v2, v0

    const/4 v0, 0x6

    aput-wide v8, v2, v0

    const/4 v0, 0x7

    aput-wide v6, v2, v0

    const/16 v0, 0x8

    aput-wide v10, v2, v0

    .line 196
    invoke-virtual {v4, v2}, Landroid/app/NotificationChannel;->setVibrationPattern([J)V

    .line 198
    invoke-virtual {p1, v4}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 201
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private initOkhttp()V
    .locals 0

    return-void
.end method


# virtual methods
.method public addActivity(Landroid/app/Activity;)V
    .locals 1

    .line 87
    sget-object v0, Lcom/mtxny/ibms/BaseApplication;->mActivitys:Ljava/util/List;

    if-nez v0, :cond_0

    .line 88
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/mtxny/ibms/BaseApplication;->mActivitys:Ljava/util/List;

    .line 90
    :cond_0
    sget-object v0, Lcom/mtxny/ibms/BaseApplication;->mActivitys:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public getActivitys()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation

    .line 116
    sget-object v0, Lcom/mtxny/ibms/BaseApplication;->mActivitys:Ljava/util/List;

    if-nez v0, :cond_0

    .line 117
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/mtxny/ibms/BaseApplication;->mActivitys:Ljava/util/List;

    .line 119
    :cond_0
    sget-object v0, Lcom/mtxny/ibms/BaseApplication;->mActivitys:Ljava/util/List;

    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 127
    iget-object v0, p0, Lcom/mtxny/ibms/BaseApplication;->mContext:Landroid/content/Context;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/mtxny/ibms/BaseApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/BaseApplication;->mContext:Landroid/content/Context;

    :cond_0
    return-object v0
.end method

.method public onCreate()V
    .locals 5

    .line 54
    invoke-super {p0}, Landroidx/multidex/MultiDexApplication;->onCreate()V

    .line 55
    sput-object p0, Lcom/mtxny/ibms/BaseApplication;->instance:Lcom/mtxny/ibms/BaseApplication;

    .line 57
    invoke-direct {p0}, Lcom/mtxny/ibms/BaseApplication;->initOkhttp()V

    .line 58
    invoke-direct {p0, p0}, Lcom/mtxny/ibms/BaseApplication;->initCloudChannel(Landroid/content/Context;)V

    .line 62
    invoke-virtual {p0}, Lcom/mtxny/ibms/BaseApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "mingtang"

    const-string v2, "6057f7b8b8c8d45c13a8b5cf"

    invoke-static {v0, v2, v1}, Lcom/umeng/commonsdk/UMConfigure;->preInit(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    invoke-virtual {p0}, Lcom/mtxny/ibms/BaseApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v3, 0x1

    const-string v4, ""

    invoke-static {v0, v2, v1, v3, v4}, Lcom/umeng/commonsdk/UMConfigure;->init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 66
    sget-object v0, Lcom/umeng/analytics/MobclickAgent$PageMode;->AUTO:Lcom/umeng/analytics/MobclickAgent$PageMode;

    invoke-static {v0}, Lcom/umeng/analytics/MobclickAgent;->setPageCollectionMode(Lcom/umeng/analytics/MobclickAgent$PageMode;)V

    .line 68
    invoke-virtual {p0}, Lcom/mtxny/ibms/BaseApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "2882303761520173091"

    const-string v2, "5262017375091"

    invoke-static {v0, v1, v2}, Lcom/alibaba/sdk/android/push/register/MiPushRegister;->register(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 69
    invoke-static {p0}, Lcom/alibaba/sdk/android/push/huawei/HuaWeiRegister;->register(Landroid/app/Application;)Z

    .line 70
    invoke-virtual {p0}, Lcom/mtxny/ibms/BaseApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "a424771a8fed4459887ea657a1424f08"

    const-string v2, "18dc9f8b50c64dd0a0cc9543f806c5bd"

    invoke-static {v0, v1, v2}, Lcom/alibaba/sdk/android/push/register/OppoRegister;->register(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 71
    invoke-virtual {p0}, Lcom/mtxny/ibms/BaseApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/alibaba/sdk/android/push/register/VivoRegister;->register(Landroid/content/Context;)Z

    const-string v0, "test"

    const-string v1, "-----BaseApplication onCreate----"

    .line 73
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    new-instance v0, Lren/yale/android/cachewebviewlib/WebViewCacheInterceptor$Builder;

    invoke-direct {v0, p0}, Lren/yale/android/cachewebviewlib/WebViewCacheInterceptor$Builder;-><init>(Landroid/content/Context;)V

    .line 75
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Lcom/mtxny/ibms/BaseApplication;->getCacheDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "cache_path_name"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lren/yale/android/cachewebviewlib/WebViewCacheInterceptor$Builder;->setCachePath(Ljava/io/File;)Lren/yale/android/cachewebviewlib/WebViewCacheInterceptor$Builder;

    move-result-object v1

    const-wide/32 v2, 0x6400000

    .line 76
    invoke-virtual {v1, v2, v3}, Lren/yale/android/cachewebviewlib/WebViewCacheInterceptor$Builder;->setCacheSize(J)Lren/yale/android/cachewebviewlib/WebViewCacheInterceptor$Builder;

    move-result-object v1

    const-wide/16 v2, 0x14

    .line 77
    invoke-virtual {v1, v2, v3}, Lren/yale/android/cachewebviewlib/WebViewCacheInterceptor$Builder;->setConnectTimeoutSecond(J)Lren/yale/android/cachewebviewlib/WebViewCacheInterceptor$Builder;

    move-result-object v1

    .line 78
    invoke-virtual {v1, v2, v3}, Lren/yale/android/cachewebviewlib/WebViewCacheInterceptor$Builder;->setReadTimeoutSecond(J)Lren/yale/android/cachewebviewlib/WebViewCacheInterceptor$Builder;

    move-result-object v1

    sget-object v2, Lren/yale/android/cachewebviewlib/CacheType;->FORCE:Lren/yale/android/cachewebviewlib/CacheType;

    .line 79
    invoke-virtual {v1, v2}, Lren/yale/android/cachewebviewlib/WebViewCacheInterceptor$Builder;->setCacheType(Lren/yale/android/cachewebviewlib/CacheType;)Lren/yale/android/cachewebviewlib/WebViewCacheInterceptor$Builder;

    .line 80
    invoke-static {}, Lren/yale/android/cachewebviewlib/WebViewCacheInterceptorInst;->getInstance()Lren/yale/android/cachewebviewlib/WebViewCacheInterceptorInst;

    move-result-object v1

    invoke-virtual {v1, v0}, Lren/yale/android/cachewebviewlib/WebViewCacheInterceptorInst;->init(Lren/yale/android/cachewebviewlib/WebViewCacheInterceptor$Builder;)V

    return-void
.end method

.method public removeActivity(Ljava/lang/String;)V
    .locals 2

    .line 94
    sget-object v0, Lcom/mtxny/ibms/BaseApplication;->mActivitys:Ljava/util/List;

    if-nez v0, :cond_0

    .line 95
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/mtxny/ibms/BaseApplication;->mActivitys:Ljava/util/List;

    .line 97
    :cond_0
    sget-object v0, Lcom/mtxny/ibms/BaseApplication;->mActivitys:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_2

    .line 98
    sget-object v1, Lcom/mtxny/ibms/BaseApplication;->mActivitys:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 99
    sget-object v1, Lcom/mtxny/ibms/BaseApplication;->mActivitys:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->finish()V

    .line 100
    sget-object v1, Lcom/mtxny/ibms/BaseApplication;->mActivitys:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public removeAllActivity()V
    .locals 2

    .line 106
    sget-object v0, Lcom/mtxny/ibms/BaseApplication;->mActivitys:Ljava/util/List;

    if-nez v0, :cond_0

    .line 107
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/mtxny/ibms/BaseApplication;->mActivitys:Ljava/util/List;

    .line 109
    :cond_0
    sget-object v0, Lcom/mtxny/ibms/BaseApplication;->mActivitys:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    .line 110
    invoke-virtual {v1}, Landroid/app/Activity;->finish()V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 112
    sput-object v0, Lcom/mtxny/ibms/BaseApplication;->mActivitys:Ljava/util/List;

    return-void
.end method
