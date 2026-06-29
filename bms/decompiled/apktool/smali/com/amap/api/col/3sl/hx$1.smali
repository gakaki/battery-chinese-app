.class final Lcom/amap/api/col/3sl/hx$1;
.super Ljava/lang/Object;
.source "WeatherSearchCore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/hx;->searchWeatherAsyn()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/hx;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/hx;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 10

    .line 83
    invoke-static {}, Lcom/amap/api/col/3sl/gb;->a()Lcom/amap/api/col/3sl/gb;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/gb;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xd

    .line 84
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 85
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    iget-object v2, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 86
    invoke-static {v2}, Lcom/amap/api/col/3sl/hx;->a(Lcom/amap/api/col/3sl/hx;)Lcom/amap/api/services/weather/WeatherSearchQuery;

    move-result-object v2

    const-string v3, "searchWeatherAsyn"

    const-string v4, "WeatherSearch"

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 92
    invoke-static {v2}, Lcom/amap/api/col/3sl/hx;->a(Lcom/amap/api/col/3sl/hx;)Lcom/amap/api/services/weather/WeatherSearchQuery;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/services/weather/WeatherSearchQuery;->getType()I

    move-result v2

    const/4 v5, 0x1

    const/16 v6, 0x3e8

    const-string v7, "searchWeatherAnsyThrowable"

    const-string v8, "errorCode"

    if-ne v2, v5, :cond_0

    const/16 v2, 0x515

    :try_start_0
    iget-object v5, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 94
    invoke-static {v5}, Lcom/amap/api/col/3sl/hx;->b(Lcom/amap/api/col/3sl/hx;)Lcom/amap/api/services/weather/LocalWeatherLiveResult;

    move-result-object v9

    invoke-static {v5, v9}, Lcom/amap/api/col/3sl/hx;->a(Lcom/amap/api/col/3sl/hx;Lcom/amap/api/services/weather/LocalWeatherLiveResult;)Lcom/amap/api/services/weather/LocalWeatherLiveResult;

    .line 95
    invoke-virtual {v1, v8, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 103
    new-instance v3, Lcom/amap/api/col/3sl/gb$o;

    invoke-direct {v3}, Lcom/amap/api/col/3sl/gb$o;-><init>()V

    .line 104
    iput v2, v0, Landroid/os/Message;->what:I

    iget-object v2, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 105
    invoke-static {v2}, Lcom/amap/api/col/3sl/hx;->c(Lcom/amap/api/col/3sl/hx;)Lcom/amap/api/services/weather/WeatherSearch$OnWeatherSearchListener;

    move-result-object v2

    iput-object v2, v3, Lcom/amap/api/col/3sl/gb$o;->b:Lcom/amap/api/services/weather/WeatherSearch$OnWeatherSearchListener;

    iget-object v2, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 106
    invoke-static {v2}, Lcom/amap/api/col/3sl/hx;->d(Lcom/amap/api/col/3sl/hx;)Lcom/amap/api/services/weather/LocalWeatherLiveResult;

    move-result-object v2

    iput-object v2, v3, Lcom/amap/api/col/3sl/gb$o;->a:Lcom/amap/api/services/weather/LocalWeatherLiveResult;

    .line 107
    iput-object v3, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 108
    invoke-virtual {v0, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 109
    invoke-static {v1}, Lcom/amap/api/col/3sl/hx;->e(Lcom/amap/api/col/3sl/hx;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catchall_0
    move-exception v3

    .line 100
    :try_start_1
    invoke-static {v3, v4, v7}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 103
    new-instance v3, Lcom/amap/api/col/3sl/gb$o;

    invoke-direct {v3}, Lcom/amap/api/col/3sl/gb$o;-><init>()V

    .line 104
    iput v2, v0, Landroid/os/Message;->what:I

    iget-object v2, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 105
    invoke-static {v2}, Lcom/amap/api/col/3sl/hx;->c(Lcom/amap/api/col/3sl/hx;)Lcom/amap/api/services/weather/WeatherSearch$OnWeatherSearchListener;

    move-result-object v2

    iput-object v2, v3, Lcom/amap/api/col/3sl/gb$o;->b:Lcom/amap/api/services/weather/WeatherSearch$OnWeatherSearchListener;

    iget-object v2, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 106
    invoke-static {v2}, Lcom/amap/api/col/3sl/hx;->d(Lcom/amap/api/col/3sl/hx;)Lcom/amap/api/services/weather/LocalWeatherLiveResult;

    move-result-object v2

    iput-object v2, v3, Lcom/amap/api/col/3sl/gb$o;->a:Lcom/amap/api/services/weather/LocalWeatherLiveResult;

    .line 107
    iput-object v3, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 108
    invoke-virtual {v0, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 109
    invoke-static {v1}, Lcom/amap/api/col/3sl/hx;->e(Lcom/amap/api/col/3sl/hx;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catch_0
    move-exception v5

    .line 97
    :try_start_2
    invoke-virtual {v5}, Lcom/amap/api/services/core/AMapException;->getErrorCode()I

    move-result v6

    invoke-virtual {v1, v8, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 98
    invoke-static {v5, v4, v3}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 103
    new-instance v3, Lcom/amap/api/col/3sl/gb$o;

    invoke-direct {v3}, Lcom/amap/api/col/3sl/gb$o;-><init>()V

    .line 104
    iput v2, v0, Landroid/os/Message;->what:I

    iget-object v2, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 105
    invoke-static {v2}, Lcom/amap/api/col/3sl/hx;->c(Lcom/amap/api/col/3sl/hx;)Lcom/amap/api/services/weather/WeatherSearch$OnWeatherSearchListener;

    move-result-object v2

    iput-object v2, v3, Lcom/amap/api/col/3sl/gb$o;->b:Lcom/amap/api/services/weather/WeatherSearch$OnWeatherSearchListener;

    iget-object v2, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 106
    invoke-static {v2}, Lcom/amap/api/col/3sl/hx;->d(Lcom/amap/api/col/3sl/hx;)Lcom/amap/api/services/weather/LocalWeatherLiveResult;

    move-result-object v2

    iput-object v2, v3, Lcom/amap/api/col/3sl/gb$o;->a:Lcom/amap/api/services/weather/LocalWeatherLiveResult;

    .line 107
    iput-object v3, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 108
    invoke-virtual {v0, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 109
    invoke-static {v1}, Lcom/amap/api/col/3sl/hx;->e(Lcom/amap/api/col/3sl/hx;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catchall_1
    move-exception v3

    .line 103
    new-instance v4, Lcom/amap/api/col/3sl/gb$o;

    invoke-direct {v4}, Lcom/amap/api/col/3sl/gb$o;-><init>()V

    .line 104
    iput v2, v0, Landroid/os/Message;->what:I

    iget-object v2, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 105
    invoke-static {v2}, Lcom/amap/api/col/3sl/hx;->c(Lcom/amap/api/col/3sl/hx;)Lcom/amap/api/services/weather/WeatherSearch$OnWeatherSearchListener;

    move-result-object v2

    iput-object v2, v4, Lcom/amap/api/col/3sl/gb$o;->b:Lcom/amap/api/services/weather/WeatherSearch$OnWeatherSearchListener;

    iget-object v2, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 106
    invoke-static {v2}, Lcom/amap/api/col/3sl/hx;->d(Lcom/amap/api/col/3sl/hx;)Lcom/amap/api/services/weather/LocalWeatherLiveResult;

    move-result-object v2

    iput-object v2, v4, Lcom/amap/api/col/3sl/gb$o;->a:Lcom/amap/api/services/weather/LocalWeatherLiveResult;

    .line 107
    iput-object v4, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 108
    invoke-virtual {v0, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 109
    invoke-static {v1}, Lcom/amap/api/col/3sl/hx;->e(Lcom/amap/api/col/3sl/hx;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 110
    throw v3

    :cond_0
    iget-object v2, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 111
    invoke-static {v2}, Lcom/amap/api/col/3sl/hx;->a(Lcom/amap/api/col/3sl/hx;)Lcom/amap/api/services/weather/WeatherSearchQuery;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/services/weather/WeatherSearchQuery;->getType()I

    move-result v2

    const/4 v5, 0x2

    if-ne v2, v5, :cond_1

    const/16 v2, 0x516

    :try_start_3
    iget-object v5, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 113
    invoke-static {v5}, Lcom/amap/api/col/3sl/hx;->f(Lcom/amap/api/col/3sl/hx;)Lcom/amap/api/services/weather/LocalWeatherForecastResult;

    move-result-object v9

    invoke-static {v5, v9}, Lcom/amap/api/col/3sl/hx;->a(Lcom/amap/api/col/3sl/hx;Lcom/amap/api/services/weather/LocalWeatherForecastResult;)Lcom/amap/api/services/weather/LocalWeatherForecastResult;

    .line 114
    invoke-virtual {v1, v8, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_3
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 122
    new-instance v3, Lcom/amap/api/col/3sl/gb$n;

    invoke-direct {v3}, Lcom/amap/api/col/3sl/gb$n;-><init>()V

    .line 123
    iput v2, v0, Landroid/os/Message;->what:I

    iget-object v2, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 124
    invoke-static {v2}, Lcom/amap/api/col/3sl/hx;->c(Lcom/amap/api/col/3sl/hx;)Lcom/amap/api/services/weather/WeatherSearch$OnWeatherSearchListener;

    move-result-object v2

    iput-object v2, v3, Lcom/amap/api/col/3sl/gb$n;->b:Lcom/amap/api/services/weather/WeatherSearch$OnWeatherSearchListener;

    iget-object v2, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 125
    invoke-static {v2}, Lcom/amap/api/col/3sl/hx;->g(Lcom/amap/api/col/3sl/hx;)Lcom/amap/api/services/weather/LocalWeatherForecastResult;

    move-result-object v2

    iput-object v2, v3, Lcom/amap/api/col/3sl/gb$n;->a:Lcom/amap/api/services/weather/LocalWeatherForecastResult;

    .line 126
    iput-object v3, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 127
    invoke-virtual {v0, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 128
    invoke-static {v1}, Lcom/amap/api/col/3sl/hx;->e(Lcom/amap/api/col/3sl/hx;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catchall_2
    move-exception v3

    .line 119
    :try_start_4
    invoke-static {v3, v4, v7}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 122
    new-instance v3, Lcom/amap/api/col/3sl/gb$n;

    invoke-direct {v3}, Lcom/amap/api/col/3sl/gb$n;-><init>()V

    .line 123
    iput v2, v0, Landroid/os/Message;->what:I

    iget-object v2, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 124
    invoke-static {v2}, Lcom/amap/api/col/3sl/hx;->c(Lcom/amap/api/col/3sl/hx;)Lcom/amap/api/services/weather/WeatherSearch$OnWeatherSearchListener;

    move-result-object v2

    iput-object v2, v3, Lcom/amap/api/col/3sl/gb$n;->b:Lcom/amap/api/services/weather/WeatherSearch$OnWeatherSearchListener;

    iget-object v2, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 125
    invoke-static {v2}, Lcom/amap/api/col/3sl/hx;->g(Lcom/amap/api/col/3sl/hx;)Lcom/amap/api/services/weather/LocalWeatherForecastResult;

    move-result-object v2

    iput-object v2, v3, Lcom/amap/api/col/3sl/gb$n;->a:Lcom/amap/api/services/weather/LocalWeatherForecastResult;

    .line 126
    iput-object v3, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 127
    invoke-virtual {v0, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 128
    invoke-static {v1}, Lcom/amap/api/col/3sl/hx;->e(Lcom/amap/api/col/3sl/hx;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catch_1
    move-exception v5

    .line 116
    :try_start_5
    invoke-virtual {v5}, Lcom/amap/api/services/core/AMapException;->getErrorCode()I

    move-result v6

    invoke-virtual {v1, v8, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 117
    invoke-static {v5, v4, v3}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 122
    new-instance v3, Lcom/amap/api/col/3sl/gb$n;

    invoke-direct {v3}, Lcom/amap/api/col/3sl/gb$n;-><init>()V

    .line 123
    iput v2, v0, Landroid/os/Message;->what:I

    iget-object v2, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 124
    invoke-static {v2}, Lcom/amap/api/col/3sl/hx;->c(Lcom/amap/api/col/3sl/hx;)Lcom/amap/api/services/weather/WeatherSearch$OnWeatherSearchListener;

    move-result-object v2

    iput-object v2, v3, Lcom/amap/api/col/3sl/gb$n;->b:Lcom/amap/api/services/weather/WeatherSearch$OnWeatherSearchListener;

    iget-object v2, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 125
    invoke-static {v2}, Lcom/amap/api/col/3sl/hx;->g(Lcom/amap/api/col/3sl/hx;)Lcom/amap/api/services/weather/LocalWeatherForecastResult;

    move-result-object v2

    iput-object v2, v3, Lcom/amap/api/col/3sl/gb$n;->a:Lcom/amap/api/services/weather/LocalWeatherForecastResult;

    .line 126
    iput-object v3, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 127
    invoke-virtual {v0, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 128
    invoke-static {v1}, Lcom/amap/api/col/3sl/hx;->e(Lcom/amap/api/col/3sl/hx;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catchall_3
    move-exception v3

    .line 122
    new-instance v4, Lcom/amap/api/col/3sl/gb$n;

    invoke-direct {v4}, Lcom/amap/api/col/3sl/gb$n;-><init>()V

    .line 123
    iput v2, v0, Landroid/os/Message;->what:I

    iget-object v2, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 124
    invoke-static {v2}, Lcom/amap/api/col/3sl/hx;->c(Lcom/amap/api/col/3sl/hx;)Lcom/amap/api/services/weather/WeatherSearch$OnWeatherSearchListener;

    move-result-object v2

    iput-object v2, v4, Lcom/amap/api/col/3sl/gb$n;->b:Lcom/amap/api/services/weather/WeatherSearch$OnWeatherSearchListener;

    iget-object v2, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 125
    invoke-static {v2}, Lcom/amap/api/col/3sl/hx;->g(Lcom/amap/api/col/3sl/hx;)Lcom/amap/api/services/weather/LocalWeatherForecastResult;

    move-result-object v2

    iput-object v2, v4, Lcom/amap/api/col/3sl/gb$n;->a:Lcom/amap/api/services/weather/LocalWeatherForecastResult;

    .line 126
    iput-object v4, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 127
    invoke-virtual {v0, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/hx$1;->a:Lcom/amap/api/col/3sl/hx;

    .line 128
    invoke-static {v1}, Lcom/amap/api/col/3sl/hx;->e(Lcom/amap/api/col/3sl/hx;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 129
    throw v3

    :cond_1
    return-void

    .line 88
    :cond_2
    :try_start_6
    new-instance v0, Lcom/amap/api/services/core/AMapException;

    const-string v1, "\u65e0\u6548\u7684\u53c2\u6570 - IllegalArgumentException"

    invoke-direct {v0, v1}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_6
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_6 .. :try_end_6} :catch_2

    :catch_2
    move-exception v0

    .line 90
    invoke-static {v0, v4, v3}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
