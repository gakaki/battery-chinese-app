.class public final Lcom/amap/api/col/s/bu;
.super Ljava/lang/Object;
.source "WeatherSearchCore.java"

# interfaces
.implements Lcom/amap/api/services/interfaces/IWeatherSearch;


# instance fields
.field private a:Landroid/content/Context;

.field private b:Lcom/amap/api/services/weather/WeatherSearchQuery;

.field private c:Lcom/amap/api/services/weather/WeatherSearch$OnWeatherSearchListener;

.field private d:Lcom/amap/api/services/weather/LocalWeatherLiveResult;

.field private e:Lcom/amap/api/services/weather/LocalWeatherForecastResult;

.field private f:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput-object v0, p0, Lcom/amap/api/col/s/bu;->f:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 47
    invoke-static {v0}, Lcom/amap/api/col/s/m;->a(Z)Lcom/amap/api/col/s/ch;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/amap/api/col/s/cf;->a(Landroid/content/Context;Lcom/amap/api/col/s/ch;)Lcom/amap/api/col/s/cg;

    move-result-object v0

    .line 48
    iget-object v1, v0, Lcom/amap/api/col/s/cg;->a:Lcom/amap/api/col/s/cf$c;

    sget-object v2, Lcom/amap/api/col/s/cf$c;->a:Lcom/amap/api/col/s/cf$c;

    if-ne v1, v2, :cond_0

    .line 52
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/s/bu;->a:Landroid/content/Context;

    .line 53
    invoke-static {}, Lcom/amap/api/col/s/y;->a()Lcom/amap/api/col/s/y;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/s/bu;->f:Landroid/os/Handler;

    return-void

    .line 49
    :cond_0
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    iget-object v1, v0, Lcom/amap/api/col/s/cg;->b:Ljava/lang/String;

    const/4 v2, 0x1

    iget-object v3, v0, Lcom/amap/api/col/s/cg;->b:Ljava/lang/String;

    iget-object v0, v0, Lcom/amap/api/col/s/cg;->a:Lcom/amap/api/col/s/cf$c;

    invoke-virtual {v0}, Lcom/amap/api/col/s/cf$c;->a()I

    move-result v0

    invoke-direct {p1, v1, v2, v3, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    throw p1
.end method

.method static synthetic a(Lcom/amap/api/col/s/bu;Lcom/amap/api/services/weather/LocalWeatherForecastResult;)Lcom/amap/api/services/weather/LocalWeatherForecastResult;
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/amap/api/col/s/bu;->e:Lcom/amap/api/services/weather/LocalWeatherForecastResult;

    return-object p1
.end method

.method private a()Lcom/amap/api/services/weather/LocalWeatherLiveResult;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 141
    iget-object v0, p0, Lcom/amap/api/col/s/bu;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/s/w;->a(Landroid/content/Context;)Lcom/amap/api/col/s/w;

    .line 142
    iget-object v0, p0, Lcom/amap/api/col/s/bu;->b:Lcom/amap/api/services/weather/WeatherSearchQuery;

    if-eqz v0, :cond_0

    .line 145
    new-instance v1, Lcom/amap/api/col/s/bc;

    iget-object v2, p0, Lcom/amap/api/col/s/bu;->a:Landroid/content/Context;

    invoke-direct {v1, v2, v0}, Lcom/amap/api/col/s/bc;-><init>(Landroid/content/Context;Lcom/amap/api/services/weather/WeatherSearchQuery;)V

    .line 146
    invoke-virtual {v1}, Lcom/amap/api/col/s/bc;->c_()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/weather/WeatherSearchQuery;

    .line 147
    invoke-virtual {v1}, Lcom/amap/api/col/s/bc;->c()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/services/weather/LocalWeatherLive;

    .line 146
    invoke-static {v0, v1}, Lcom/amap/api/services/weather/LocalWeatherLiveResult;->createPagedResult(Lcom/amap/api/services/weather/WeatherSearchQuery;Lcom/amap/api/services/weather/LocalWeatherLive;)Lcom/amap/api/services/weather/LocalWeatherLiveResult;

    move-result-object v0

    return-object v0

    .line 143
    :cond_0
    new-instance v0, Lcom/amap/api/services/core/AMapException;

    const-string v1, "\u65e0\u6548\u7684\u53c2\u6570 - IllegalArgumentException"

    invoke-direct {v0, v1}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static synthetic a(Lcom/amap/api/col/s/bu;Lcom/amap/api/services/weather/LocalWeatherLiveResult;)Lcom/amap/api/services/weather/LocalWeatherLiveResult;
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/amap/api/col/s/bu;->d:Lcom/amap/api/services/weather/LocalWeatherLiveResult;

    return-object p1
.end method

.method static synthetic a(Lcom/amap/api/col/s/bu;)Lcom/amap/api/services/weather/WeatherSearchQuery;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/amap/api/col/s/bu;->b:Lcom/amap/api/services/weather/WeatherSearchQuery;

    return-object p0
.end method

.method private b()Lcom/amap/api/services/weather/LocalWeatherForecastResult;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 154
    iget-object v0, p0, Lcom/amap/api/col/s/bu;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/s/w;->a(Landroid/content/Context;)Lcom/amap/api/col/s/w;

    .line 155
    iget-object v0, p0, Lcom/amap/api/col/s/bu;->b:Lcom/amap/api/services/weather/WeatherSearchQuery;

    if-eqz v0, :cond_0

    .line 158
    new-instance v1, Lcom/amap/api/col/s/bb;

    iget-object v2, p0, Lcom/amap/api/col/s/bu;->a:Landroid/content/Context;

    invoke-direct {v1, v2, v0}, Lcom/amap/api/col/s/bb;-><init>(Landroid/content/Context;Lcom/amap/api/services/weather/WeatherSearchQuery;)V

    .line 159
    invoke-virtual {v1}, Lcom/amap/api/col/s/bb;->c_()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/weather/WeatherSearchQuery;

    .line 160
    invoke-virtual {v1}, Lcom/amap/api/col/s/bb;->c()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/services/weather/LocalWeatherForecast;

    .line 159
    invoke-static {v0, v1}, Lcom/amap/api/services/weather/LocalWeatherForecastResult;->createPagedResult(Lcom/amap/api/services/weather/WeatherSearchQuery;Lcom/amap/api/services/weather/LocalWeatherForecast;)Lcom/amap/api/services/weather/LocalWeatherForecastResult;

    move-result-object v0

    return-object v0

    .line 156
    :cond_0
    new-instance v0, Lcom/amap/api/services/core/AMapException;

    const-string v1, "\u65e0\u6548\u7684\u53c2\u6570 - IllegalArgumentException"

    invoke-direct {v0, v1}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static synthetic b(Lcom/amap/api/col/s/bu;)Lcom/amap/api/services/weather/LocalWeatherLiveResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 30
    invoke-direct {p0}, Lcom/amap/api/col/s/bu;->a()Lcom/amap/api/services/weather/LocalWeatherLiveResult;

    move-result-object p0

    return-object p0
.end method

.method static synthetic c(Lcom/amap/api/col/s/bu;)Lcom/amap/api/services/weather/WeatherSearch$OnWeatherSearchListener;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/amap/api/col/s/bu;->c:Lcom/amap/api/services/weather/WeatherSearch$OnWeatherSearchListener;

    return-object p0
.end method

.method static synthetic d(Lcom/amap/api/col/s/bu;)Lcom/amap/api/services/weather/LocalWeatherLiveResult;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/amap/api/col/s/bu;->d:Lcom/amap/api/services/weather/LocalWeatherLiveResult;

    return-object p0
.end method

.method static synthetic e(Lcom/amap/api/col/s/bu;)Landroid/os/Handler;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/amap/api/col/s/bu;->f:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic f(Lcom/amap/api/col/s/bu;)Lcom/amap/api/services/weather/LocalWeatherForecastResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 30
    invoke-direct {p0}, Lcom/amap/api/col/s/bu;->b()Lcom/amap/api/services/weather/LocalWeatherForecastResult;

    move-result-object p0

    return-object p0
.end method

.method static synthetic g(Lcom/amap/api/col/s/bu;)Lcom/amap/api/services/weather/LocalWeatherForecastResult;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/amap/api/col/s/bu;->e:Lcom/amap/api/services/weather/LocalWeatherForecastResult;

    return-object p0
.end method


# virtual methods
.method public final getQuery()Lcom/amap/api/services/weather/WeatherSearchQuery;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/amap/api/col/s/bu;->b:Lcom/amap/api/services/weather/WeatherSearchQuery;

    return-object v0
.end method

.method public final searchWeatherAsyn()V
    .locals 2

    .line 80
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/s/ax;->a()Lcom/amap/api/col/s/ax;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/s/bu$1;

    invoke-direct {v1, p0}, Lcom/amap/api/col/s/bu$1;-><init>(Lcom/amap/api/col/s/bu;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/s/ax;->a(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 134
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setOnWeatherSearchListener(Lcom/amap/api/services/weather/WeatherSearch$OnWeatherSearchListener;)V
    .locals 0

    .line 169
    iput-object p1, p0, Lcom/amap/api/col/s/bu;->c:Lcom/amap/api/services/weather/WeatherSearch$OnWeatherSearchListener;

    return-void
.end method

.method public final setQuery(Lcom/amap/api/services/weather/WeatherSearchQuery;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/amap/api/col/s/bu;->b:Lcom/amap/api/services/weather/WeatherSearchQuery;

    return-void
.end method
