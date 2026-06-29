.class public final Lcom/amap/api/col/3l/cs;
.super Lcom/amap/api/col/3l/je;
.source "CustomStyleTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3l/cs$a;
    }
.end annotation


# instance fields
.field private a:Landroid/content/Context;

.field private b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

.field private c:Lcom/amap/api/col/3l/cr;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private g:Ljava/lang/String;

.field private h:Lcom/amap/api/col/3l/cs$a;

.field private i:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/col/3l/cs$a;ILjava/lang/String;)V
    .locals 2

    .line 57
    invoke-direct {p0}, Lcom/amap/api/col/3l/je;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput-object v0, p0, Lcom/amap/api/col/3l/cs;->d:Ljava/lang/String;

    .line 38
    iput-object v0, p0, Lcom/amap/api/col/3l/cs;->e:Ljava/lang/String;

    .line 39
    iput-object v0, p0, Lcom/amap/api/col/3l/cs;->g:Ljava/lang/String;

    const/4 v0, 0x0

    .line 54
    iput v0, p0, Lcom/amap/api/col/3l/cs;->i:I

    .line 58
    iput-object p1, p0, Lcom/amap/api/col/3l/cs;->a:Landroid/content/Context;

    .line 59
    iput-object p2, p0, Lcom/amap/api/col/3l/cs;->h:Lcom/amap/api/col/3l/cs$a;

    .line 60
    iput p3, p0, Lcom/amap/api/col/3l/cs;->i:I

    .line 61
    iget-object p2, p0, Lcom/amap/api/col/3l/cs;->c:Lcom/amap/api/col/3l/cr;

    const-string v1, ""

    if-nez p2, :cond_1

    .line 62
    new-instance p2, Lcom/amap/api/col/3l/cr;

    if-eqz p3, :cond_0

    const/4 v0, 0x1

    :cond_0
    invoke-direct {p2, p1, v1, v0}, Lcom/amap/api/col/3l/cr;-><init>(Landroid/content/Context;Ljava/lang/String;Z)V

    iput-object p2, p0, Lcom/amap/api/col/3l/cs;->c:Lcom/amap/api/col/3l/cr;

    .line 64
    :cond_1
    iget-object p2, p0, Lcom/amap/api/col/3l/cs;->c:Lcom/amap/api/col/3l/cr;

    invoke-virtual {p2, p4}, Lcom/amap/api/col/3l/cr;->b(Ljava/lang/String;)V

    .line 66
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-nez p4, :cond_2

    move-object p4, v1

    :cond_2
    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ".amapstyle"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/amap/api/col/3l/cs;->d:Ljava/lang/String;

    .line 67
    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/cs;->e:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V
    .locals 1

    .line 70
    invoke-direct {p0}, Lcom/amap/api/col/3l/je;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput-object v0, p0, Lcom/amap/api/col/3l/cs;->d:Ljava/lang/String;

    .line 38
    iput-object v0, p0, Lcom/amap/api/col/3l/cs;->e:Ljava/lang/String;

    .line 39
    iput-object v0, p0, Lcom/amap/api/col/3l/cs;->g:Ljava/lang/String;

    const/4 v0, 0x0

    .line 54
    iput v0, p0, Lcom/amap/api/col/3l/cs;->i:I

    .line 71
    iput-object p1, p0, Lcom/amap/api/col/3l/cs;->a:Landroid/content/Context;

    .line 72
    iput-object p2, p0, Lcom/amap/api/col/3l/cs;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 73
    iget-object p2, p0, Lcom/amap/api/col/3l/cs;->c:Lcom/amap/api/col/3l/cr;

    if-nez p2, :cond_0

    .line 74
    new-instance p2, Lcom/amap/api/col/3l/cr;

    const-string v0, ""

    invoke-direct {p2, p1, v0}, Lcom/amap/api/col/3l/cr;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/amap/api/col/3l/cs;->c:Lcom/amap/api/col/3l/cr;

    :cond_0
    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 125
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/cs;->a:Landroid/content/Context;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "lastModified"

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "amap_style_config"

    invoke-static {v0, v1, p1, p2}, Lcom/amap/api/col/3l/dt;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private a(Ljava/lang/String;[B)V
    .locals 2

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 99
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/cs;->e:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 100
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/amap/api/col/3l/cs;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Lcom/autonavi/base/amap/mapcore/FileUtil;->saveFileContents(Ljava/lang/String;[B)V

    :cond_1
    :goto_0
    return-void
.end method

.method private b(Ljava/lang/String;)[B
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 89
    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3l/cs;->e:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/amap/api/col/3l/cs;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/autonavi/base/amap/mapcore/FileUtil;->readFileContents(Ljava/lang/String;)[B

    move-result-object p1

    return-object p1

    :cond_1
    return-object v0
.end method

.method private c(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 111
    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3l/cs;->a:Landroid/content/Context;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "lastModified"

    invoke-virtual {v2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v2, ""

    const-string v3, "amap_style_config"

    invoke-static {v1, v3, p1, v2}, Lcom/amap/api/col/3l/dt;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 112
    instance-of v1, p1, Ljava/lang/String;

    if-eqz v1, :cond_1

    if-eq p1, v2, :cond_1

    .line 113
    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_1
    return-object v0
.end method


# virtual methods
.method public final a()V
    .locals 2

    const/4 v0, 0x0

    .line 199
    iput-object v0, p0, Lcom/amap/api/col/3l/cs;->a:Landroid/content/Context;

    .line 200
    iget-object v1, p0, Lcom/amap/api/col/3l/cs;->c:Lcom/amap/api/col/3l/cr;

    if-eqz v1, :cond_0

    .line 201
    iput-object v0, p0, Lcom/amap/api/col/3l/cs;->c:Lcom/amap/api/col/3l/cr;

    :cond_0
    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/amap/api/col/3l/cs;->c:Lcom/amap/api/col/3l/cr;

    if-eqz v0, :cond_0

    .line 80
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/cr;->c(Ljava/lang/String;)V

    .line 82
    :cond_0
    iput-object p1, p0, Lcom/amap/api/col/3l/cs;->g:Ljava/lang/String;

    return-void
.end method

.method public final b()V
    .locals 1

    .line 207
    invoke-static {}, Lcom/amap/api/col/3l/dv;->a()Lcom/amap/api/col/3l/dv;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/amap/api/col/3l/dv;->a(Lcom/amap/api/col/3l/je;)V

    return-void
.end method

.method public final runTask()V
    .locals 6

    .line 132
    :try_start_0
    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->getNetWorkEnable()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 135
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/cs;->c:Lcom/amap/api/col/3l/cr;

    if-eqz v0, :cond_5

    .line 136
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/amap/api/col/3l/cs;->g:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/amap/api/col/3l/cs;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 139
    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/cs;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 141
    iget-object v2, p0, Lcom/amap/api/col/3l/cs;->c:Lcom/amap/api/col/3l/cr;

    invoke-virtual {v2, v1}, Lcom/amap/api/col/3l/cr;->d(Ljava/lang/String;)V

    .line 145
    :cond_1
    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/cs;->b(Ljava/lang/String;)[B

    move-result-object v1

    .line 146
    iget-object v2, p0, Lcom/amap/api/col/3l/cs;->h:Lcom/amap/api/col/3l/cs$a;

    if-eqz v2, :cond_2

    if-eqz v1, :cond_2

    .line 149
    iget-object v2, p0, Lcom/amap/api/col/3l/cs;->h:Lcom/amap/api/col/3l/cs$a;

    iget v3, p0, Lcom/amap/api/col/3l/cs;->i:I

    invoke-interface {v2, v1, v3}, Lcom/amap/api/col/3l/cs$a;->a([BI)V

    .line 154
    :cond_2
    iget-object v2, p0, Lcom/amap/api/col/3l/cs;->c:Lcom/amap/api/col/3l/cr;

    invoke-virtual {v2}, Lcom/amap/api/col/3l/cr;->d()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/col/3l/cr$a;

    if-eqz v2, :cond_5

    .line 157
    iget-object v3, v2, Lcom/amap/api/col/3l/cr$a;->a:[B

    if-eqz v3, :cond_5

    const/4 v3, 0x0

    .line 161
    new-instance v4, Ljava/lang/String;

    iget-object v5, v2, Lcom/amap/api/col/3l/cr$a;->a:[B

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 163
    :try_start_1
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v3, v5

    goto :goto_0

    :catch_0
    nop

    :goto_0
    if-nez v3, :cond_5

    .line 169
    :try_start_2
    iget-object v3, p0, Lcom/amap/api/col/3l/cs;->h:Lcom/amap/api/col/3l/cs$a;

    if-eqz v3, :cond_3

    .line 170
    iget-object v3, v2, Lcom/amap/api/col/3l/cr$a;->a:[B

    invoke-static {v3, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-nez v1, :cond_4

    .line 172
    iget-object v1, p0, Lcom/amap/api/col/3l/cs;->h:Lcom/amap/api/col/3l/cs$a;

    iget-object v3, v2, Lcom/amap/api/col/3l/cr$a;->a:[B

    iget v4, p0, Lcom/amap/api/col/3l/cs;->i:I

    invoke-interface {v1, v3, v4}, Lcom/amap/api/col/3l/cs$a;->b([BI)V

    goto :goto_1

    .line 174
    :cond_3
    iget-object v1, p0, Lcom/amap/api/col/3l/cs;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v1, :cond_4

    .line 175
    iget-object v1, p0, Lcom/amap/api/col/3l/cs;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    iget-object v3, p0, Lcom/amap/api/col/3l/cs;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v3}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMapConfig()Lcom/autonavi/base/amap/mapcore/MapConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isCustomStyleEnable()Z

    move-result v3

    iget-object v4, v2, Lcom/amap/api/col/3l/cr$a;->a:[B

    invoke-interface {v1, v3, v4}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->setCustomMapStyle(Z[B)V

    .line 178
    :cond_4
    :goto_1
    iget-object v1, v2, Lcom/amap/api/col/3l/cr$a;->a:[B

    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3l/cs;->a(Ljava/lang/String;[B)V

    .line 179
    iget-object v1, v2, Lcom/amap/api/col/3l/cr$a;->c:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3l/cs;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    :cond_5
    iget-object v0, p0, Lcom/amap/api/col/3l/cs;->a:Landroid/content/Context;

    invoke-static {}, Lcom/amap/api/col/3l/dx;->a()Lcom/amap/api/col/3l/fu;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/amap/api/col/3l/gy;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;)Lcom/amap/api/col/3l/gy;

    .line 184
    iget-object v0, p0, Lcom/amap/api/col/3l/cs;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v0, :cond_6

    .line 185
    iget-object v0, p0, Lcom/amap/api/col/3l/cs;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->setRunLowFrame(Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_6
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "CustomStyleTask"

    const-string v2, "download customStyle"

    .line 188
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
