.class public Lcom/amap/api/services/core/ServiceSettings;
.super Ljava/lang/Object;
.source "ServiceSettings.java"


# static fields
.field public static final CHINESE:Ljava/lang/String; = "zh-CN"

.field public static final ENGLISH:Ljava/lang/String; = "en"

.field public static final HTTP:I = 0x1

.field public static final HTTPS:I = 0x2

.field private static c:Lcom/amap/api/services/core/ServiceSettings;


# instance fields
.field private a:Ljava/lang/String;

.field private b:I

.field private d:I

.field private e:I


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "zh-CN"

    .line 44
    iput-object v0, p0, Lcom/amap/api/services/core/ServiceSettings;->a:Ljava/lang/String;

    const/4 v0, 0x1

    .line 45
    iput v0, p0, Lcom/amap/api/services/core/ServiceSettings;->b:I

    const/16 v0, 0x4e20

    .line 50
    iput v0, p0, Lcom/amap/api/services/core/ServiceSettings;->d:I

    .line 51
    iput v0, p0, Lcom/amap/api/services/core/ServiceSettings;->e:I

    return-void
.end method

.method public static getInstance()Lcom/amap/api/services/core/ServiceSettings;
    .locals 1

    .line 113
    sget-object v0, Lcom/amap/api/services/core/ServiceSettings;->c:Lcom/amap/api/services/core/ServiceSettings;

    if-nez v0, :cond_0

    .line 114
    new-instance v0, Lcom/amap/api/services/core/ServiceSettings;

    invoke-direct {v0}, Lcom/amap/api/services/core/ServiceSettings;-><init>()V

    sput-object v0, Lcom/amap/api/services/core/ServiceSettings;->c:Lcom/amap/api/services/core/ServiceSettings;

    .line 116
    :cond_0
    sget-object v0, Lcom/amap/api/services/core/ServiceSettings;->c:Lcom/amap/api/services/core/ServiceSettings;

    return-object v0
.end method

.method public static declared-synchronized updatePrivacyAgree(Landroid/content/Context;Z)V
    .locals 2

    const-class v0, Lcom/amap/api/services/core/ServiceSettings;

    monitor-enter v0

    const/4 v1, 0x0

    .line 230
    :try_start_0
    invoke-static {v1}, Lcom/amap/api/col/s/m;->a(Z)Lcom/amap/api/col/s/ch;

    move-result-object v1

    .line 228
    invoke-static {p0, p1, v1}, Lcom/amap/api/col/s/cf;->a(Landroid/content/Context;ZLcom/amap/api/col/s/ch;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 231
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized updatePrivacyShow(Landroid/content/Context;ZZ)V
    .locals 2

    const-class v0, Lcom/amap/api/services/core/ServiceSettings;

    monitor-enter v0

    const/4 v1, 0x0

    .line 218
    :try_start_0
    invoke-static {v1}, Lcom/amap/api/col/s/m;->a(Z)Lcom/amap/api/col/s/ch;

    move-result-object v1

    .line 215
    invoke-static {p0, p1, p2, v1}, Lcom/amap/api/col/s/cf;->a(Landroid/content/Context;ZZLcom/amap/api/col/s/ch;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 219
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method


# virtual methods
.method public destroyInnerAsynThreadPool()V
    .locals 3

    .line 200
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/s/ax;->b()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "ServiceSettings"

    const-string v2, "destroyInnerAsynThreadPool"

    .line 202
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/s/n;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public getConnectionTimeOut()I
    .locals 1

    .line 60
    iget v0, p0, Lcom/amap/api/services/core/ServiceSettings;->d:I

    return v0
.end method

.method public getLanguage()Ljava/lang/String;
    .locals 1

    .line 171
    iget-object v0, p0, Lcom/amap/api/services/core/ServiceSettings;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getProtocol()I
    .locals 1

    .line 180
    iget v0, p0, Lcom/amap/api/services/core/ServiceSettings;->b:I

    return v0
.end method

.method public getSoTimeOut()I
    .locals 1

    .line 69
    iget v0, p0, Lcom/amap/api/services/core/ServiceSettings;->e:I

    return v0
.end method

.method public setApiKey(Ljava/lang/String;)V
    .locals 0

    .line 189
    invoke-static {p1}, Lcom/amap/api/col/s/by;->a(Ljava/lang/String;)V

    return-void
.end method

.method public setConnectionTimeOut(I)V
    .locals 1

    const/16 v0, 0x1388

    if-ge p1, v0, :cond_0

    .line 79
    iput v0, p0, Lcom/amap/api/services/core/ServiceSettings;->d:I

    return-void

    :cond_0
    const/16 v0, 0x7530

    if-le p1, v0, :cond_1

    .line 81
    iput v0, p0, Lcom/amap/api/services/core/ServiceSettings;->d:I

    return-void

    .line 83
    :cond_1
    iput p1, p0, Lcom/amap/api/services/core/ServiceSettings;->d:I

    return-void
.end method

.method public setLanguage(Ljava/lang/String;)V
    .locals 0

    .line 149
    iput-object p1, p0, Lcom/amap/api/services/core/ServiceSettings;->a:Ljava/lang/String;

    return-void
.end method

.method public setProtocol(I)V
    .locals 2

    .line 158
    iput p1, p0, Lcom/amap/api/services/core/ServiceSettings;->b:I

    .line 161
    invoke-static {}, Lcom/amap/api/col/s/cc;->a()Lcom/amap/api/col/s/cc;

    move-result-object p1

    iget v0, p0, Lcom/amap/api/services/core/ServiceSettings;->b:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1, v0}, Lcom/amap/api/col/s/cc;->a(Z)V

    return-void
.end method

.method public setSoTimeOut(I)V
    .locals 1

    const/16 v0, 0x1388

    if-ge p1, v0, :cond_0

    .line 95
    iput v0, p0, Lcom/amap/api/services/core/ServiceSettings;->e:I

    return-void

    :cond_0
    const/16 v0, 0x7530

    if-le p1, v0, :cond_1

    .line 97
    iput v0, p0, Lcom/amap/api/services/core/ServiceSettings;->e:I

    return-void

    .line 99
    :cond_1
    iput p1, p0, Lcom/amap/api/services/core/ServiceSettings;->e:I

    return-void
.end method
