.class public final Lcom/amap/api/col/3sl/em;
.super Landroid/view/View;
.source "WaterMarkerView.java"


# instance fields
.field private a:Landroid/graphics/Bitmap;

.field private b:Landroid/graphics/Bitmap;

.field private c:Landroid/graphics/Bitmap;

.field private d:Landroid/graphics/Bitmap;

.field private e:Landroid/graphics/Bitmap;

.field private f:Landroid/graphics/Bitmap;

.field private g:Landroid/graphics/Bitmap;

.field private h:Landroid/graphics/Paint;

.field private i:Z

.field private j:I

.field private k:I

.field private l:I

.field private m:I

.field private n:I

.field private o:I

.field private p:I

.field private q:I

.field private r:Z

.field private s:Z

.field private t:Landroid/content/Context;

.field private u:Z

.field private v:F

.field private w:F

.field private x:Z

.field private y:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 5

    .line 125
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 42
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/em;->h:Landroid/graphics/Paint;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/em;->i:Z

    iput v0, p0, Lcom/amap/api/col/3sl/em;->j:I

    iput v0, p0, Lcom/amap/api/col/3sl/em;->k:I

    iput v0, p0, Lcom/amap/api/col/3sl/em;->l:I

    const/16 v1, 0xa

    iput v1, p0, Lcom/amap/api/col/3sl/em;->m:I

    iput v0, p0, Lcom/amap/api/col/3sl/em;->n:I

    iput v0, p0, Lcom/amap/api/col/3sl/em;->o:I

    iput v1, p0, Lcom/amap/api/col/3sl/em;->p:I

    const/16 v1, 0x8

    iput v1, p0, Lcom/amap/api/col/3sl/em;->q:I

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/em;->r:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/em;->s:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/em;->u:Z

    const/4 v2, 0x0

    iput v2, p0, Lcom/amap/api/col/3sl/em;->v:F

    iput v2, p0, Lcom/amap/api/col/3sl/em;->w:F

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/em;->x:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/em;->y:Z

    const/4 v0, 0x0

    .line 134
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    iput-object v2, p0, Lcom/amap/api/col/3sl/em;->t:Landroid/content/Context;

    .line 135
    invoke-static {p1}, Lcom/amap/api/col/3sl/ds;->a(Landroid/content/Context;)Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "ap.data"

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 136
    :try_start_1
    invoke-static {v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v3

    iput-object v3, p0, Lcom/amap/api/col/3sl/em;->f:Landroid/graphics/Bitmap;

    .line 137
    sget v4, Lcom/amap/api/col/3sl/x;->a:F

    invoke-static {v3, v4}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v3

    iput-object v3, p0, Lcom/amap/api/col/3sl/em;->a:Landroid/graphics/Bitmap;

    .line 139
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 140
    invoke-static {p1}, Lcom/amap/api/col/3sl/ds;->a(Landroid/content/Context;)Landroid/content/res/AssetManager;

    move-result-object v3

    const-string v4, "ap1.data"

    invoke-virtual {v3, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 142
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v3

    iput-object v3, p0, Lcom/amap/api/col/3sl/em;->g:Landroid/graphics/Bitmap;

    .line 143
    sget v4, Lcom/amap/api/col/3sl/x;->a:F

    invoke-static {v3, v4}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v3

    iput-object v3, p0, Lcom/amap/api/col/3sl/em;->b:Landroid/graphics/Bitmap;

    .line 145
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    iget-object v3, p0, Lcom/amap/api/col/3sl/em;->b:Landroid/graphics/Bitmap;

    .line 146
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    iput v3, p0, Lcom/amap/api/col/3sl/em;->k:I

    iget-object v3, p0, Lcom/amap/api/col/3sl/em;->b:Landroid/graphics/Bitmap;

    .line 147
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    iput v3, p0, Lcom/amap/api/col/3sl/em;->j:I

    iget-object v3, p0, Lcom/amap/api/col/3sl/em;->h:Landroid/graphics/Paint;

    .line 149
    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/em;->h:Landroid/graphics/Paint;

    const/high16 v3, -0x1000000

    .line 150
    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/em;->h:Landroid/graphics/Paint;

    .line 151
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 153
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "/icon_web_day.data"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/autonavi/amap/mapcore/AMapEngineUtils;->LOGO_CUSTOM_ICON_DAY_NAME:Ljava/lang/String;

    .line 154
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "/icon_web_night.data"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/autonavi/amap/mapcore/AMapEngineUtils;->LOGO_CUSTOM_ICON_NIGHT_NAME:Ljava/lang/String;

    .line 157
    invoke-static {}, Lcom/amap/api/col/3sl/dw;->a()Lcom/amap/api/col/3sl/dw;

    move-result-object p1

    new-instance v1, Lcom/amap/api/col/3sl/em$1;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3sl/em$1;-><init>(Lcom/amap/api/col/3sl/em;)V

    invoke-virtual {p1, v1}, Lcom/amap/api/col/3sl/dw;->a(Lcom/amap/api/col/3sl/me;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v2, :cond_0

    .line 209
    :try_start_2
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 211
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_0
    if-eqz v0, :cond_1

    .line 217
    :try_start_3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    return-void

    :catchall_1
    move-exception p1

    .line 219
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    return-void

    :catchall_2
    move-exception p1

    move-object v1, v0

    move-object v0, v2

    goto :goto_1

    :catchall_3
    move-exception p1

    move-object v1, v0

    :goto_1
    :try_start_4
    const-string v2, "WaterMarkerView"

    const-string v3, "create"

    .line 205
    invoke-static {p1, v2, v3}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_6

    if-eqz v0, :cond_2

    .line 209
    :try_start_5
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_2

    :catchall_4
    move-exception p1

    .line 211
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_2
    :goto_2
    if-eqz v1, :cond_3

    .line 217
    :try_start_6
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    return-void

    :catchall_5
    move-exception p1

    .line 219
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_3
    return-void

    :catchall_6
    move-exception p1

    if-eqz v0, :cond_4

    .line 209
    :try_start_7
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    goto :goto_3

    :catchall_7
    move-exception v0

    .line 211
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_4
    :goto_3
    if-eqz v1, :cond_5

    .line 217
    :try_start_8
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    goto :goto_4

    :catchall_8
    move-exception v0

    .line 219
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 229
    :cond_5
    :goto_4
    throw p1
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/em;)Landroid/content/Context;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/amap/api/col/3sl/em;->t:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic b(Lcom/amap/api/col/3sl/em;)Landroid/graphics/Bitmap;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/amap/api/col/3sl/em;->c:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic c(Lcom/amap/api/col/3sl/em;)Landroid/graphics/Bitmap;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/amap/api/col/3sl/em;->d:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method private e()Landroid/graphics/Bitmap;
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/em;->y:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/em;->e:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/em;->i:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/em;->s:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/em;->d:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    return-object v0

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/em;->b:Landroid/graphics/Bitmap;

    return-object v0

    :cond_2
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/em;->s:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/amap/api/col/3sl/em;->c:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_3

    return-object v0

    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/em;->a:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method private f()V
    .locals 3

    iget v0, p0, Lcom/amap/api/col/3sl/em;->o:I

    if-eqz v0, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 396
    :cond_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/em;->g()V

    goto :goto_0

    .line 391
    :cond_1
    invoke-direct {p0}, Lcom/amap/api/col/3sl/em;->h()V

    :goto_0
    iget v0, p0, Lcom/amap/api/col/3sl/em;->p:I

    iput v0, p0, Lcom/amap/api/col/3sl/em;->m:I

    .line 403
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/em;->getHeight()I

    move-result v0

    iget v1, p0, Lcom/amap/api/col/3sl/em;->q:I

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/amap/api/col/3sl/em;->j:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/amap/api/col/3sl/em;->n:I

    iget v1, p0, Lcom/amap/api/col/3sl/em;->m:I

    const/4 v2, 0x0

    if-gez v1, :cond_2

    iput v2, p0, Lcom/amap/api/col/3sl/em;->m:I

    :cond_2
    if-gez v0, :cond_3

    iput v2, p0, Lcom/amap/api/col/3sl/em;->n:I

    :cond_3
    return-void
.end method

.method private g()V
    .locals 2

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/em;->x:Z

    if-eqz v0, :cond_0

    .line 416
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/em;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/amap/api/col/3sl/em;->v:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/amap/api/col/3sl/em;->p:I

    goto :goto_0

    .line 418
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/em;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/amap/api/col/3sl/em;->v:F

    mul-float v0, v0, v1

    iget v1, p0, Lcom/amap/api/col/3sl/em;->k:I

    int-to-float v1, v1

    sub-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/amap/api/col/3sl/em;->p:I

    .line 421
    :goto_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/em;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/amap/api/col/3sl/em;->w:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/amap/api/col/3sl/em;->q:I

    return-void
.end method

.method private h()V
    .locals 3

    iget v0, p0, Lcom/amap/api/col/3sl/em;->l:I

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-ne v0, v1, :cond_0

    .line 426
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/em;->getWidth()I

    move-result v0

    iget v1, p0, Lcom/amap/api/col/3sl/em;->k:I

    sub-int/2addr v0, v1

    div-int/2addr v0, v2

    iput v0, p0, Lcom/amap/api/col/3sl/em;->p:I

    goto :goto_0

    :cond_0
    const/16 v1, 0xa

    if-ne v0, v2, :cond_1

    .line 428
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/em;->getWidth()I

    move-result v0

    iget v2, p0, Lcom/amap/api/col/3sl/em;->k:I

    sub-int/2addr v0, v2

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/amap/api/col/3sl/em;->p:I

    goto :goto_0

    :cond_1
    iput v1, p0, Lcom/amap/api/col/3sl/em;->p:I

    :goto_0
    const/16 v0, 0x8

    iput v0, p0, Lcom/amap/api/col/3sl/em;->q:I

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/em;->a:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 78
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;)V

    iput-object v1, p0, Lcom/amap/api/col/3sl/em;->a:Landroid/graphics/Bitmap;

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/em;->b:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    .line 82
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;)V

    iput-object v1, p0, Lcom/amap/api/col/3sl/em;->b:Landroid/graphics/Bitmap;

    :cond_1
    iput-object v1, p0, Lcom/amap/api/col/3sl/em;->a:Landroid/graphics/Bitmap;

    iput-object v1, p0, Lcom/amap/api/col/3sl/em;->b:Landroid/graphics/Bitmap;

    iget-object v0, p0, Lcom/amap/api/col/3sl/em;->f:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    .line 89
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;)V

    iput-object v1, p0, Lcom/amap/api/col/3sl/em;->f:Landroid/graphics/Bitmap;

    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3sl/em;->g:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_3

    .line 93
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;)V

    iput-object v1, p0, Lcom/amap/api/col/3sl/em;->g:Landroid/graphics/Bitmap;

    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/em;->c:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_4

    .line 99
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;)V

    :cond_4
    iput-object v1, p0, Lcom/amap/api/col/3sl/em;->c:Landroid/graphics/Bitmap;

    iget-object v0, p0, Lcom/amap/api/col/3sl/em;->d:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_5

    .line 104
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;)V

    :cond_5
    iput-object v1, p0, Lcom/amap/api/col/3sl/em;->d:Landroid/graphics/Bitmap;

    iget-object v0, p0, Lcom/amap/api/col/3sl/em;->e:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_6

    .line 109
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_6
    iput-object v1, p0, Lcom/amap/api/col/3sl/em;->h:Landroid/graphics/Paint;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "WaterMarkerView"

    const-string v2, "destory"

    .line 114
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final a(I)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/amap/api/col/3sl/em;->o:I

    iput p1, p0, Lcom/amap/api/col/3sl/em;->l:I

    .line 281
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/em;->c()V

    return-void
.end method

.method public final a(IF)V
    .locals 3

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/em;->u:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x2

    iput v0, p0, Lcom/amap/api/col/3sl/em;->o:I

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    .line 322
    invoke-static {p2, v2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    invoke-static {v1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    const/4 v1, 0x1

    if-eqz p1, :cond_3

    if-eq p1, v1, :cond_2

    if-eq p1, v0, :cond_1

    goto :goto_0

    :cond_1
    sub-float/2addr v2, p2

    iput v2, p0, Lcom/amap/api/col/3sl/em;->w:F

    goto :goto_0

    :cond_2
    sub-float/2addr v2, p2

    iput v2, p0, Lcom/amap/api/col/3sl/em;->v:F

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/em;->x:Z

    goto :goto_0

    :cond_3
    iput p2, p0, Lcom/amap/api/col/3sl/em;->v:F

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/em;->x:Z

    .line 340
    :goto_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/em;->c()V

    return-void
.end method

.method public final a(Ljava/lang/String;I)V
    .locals 1

    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/em;->u:Z

    if-nez v0, :cond_0

    return-void

    .line 447
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    if-nez p2, :cond_3

    iget-object p2, p0, Lcom/amap/api/col/3sl/em;->c:Landroid/graphics/Bitmap;

    .line 453
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/em;->f:Landroid/graphics/Bitmap;

    .line 454
    sget v0, Lcom/amap/api/col/3sl/x;->a:F

    invoke-static {p1, v0}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/em;->c:Landroid/graphics/Bitmap;

    if-eqz p2, :cond_2

    .line 457
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_2

    .line 458
    invoke-static {p2}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;)V

    :cond_2
    return-void

    :cond_3
    const/4 v0, 0x1

    if-ne p2, v0, :cond_4

    iget-object p2, p0, Lcom/amap/api/col/3sl/em;->d:Landroid/graphics/Bitmap;

    .line 464
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/em;->f:Landroid/graphics/Bitmap;

    .line 465
    sget v0, Lcom/amap/api/col/3sl/x;->a:F

    invoke-static {p1, v0}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/em;->d:Landroid/graphics/Bitmap;

    if-eqz p2, :cond_4

    .line 469
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_4

    .line 470
    invoke-static {p2}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    return-void

    :catchall_0
    move-exception p1

    const-string p2, "WaterMarkerView"

    const-string v0, "create"

    .line 476
    invoke-static {p1, p2, v0}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 477
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final a(Z)V
    .locals 2

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/em;->u:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    iput-boolean p1, p0, Lcom/amap/api/col/3sl/em;->i:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3sl/em;->h:Landroid/graphics/Paint;

    const/4 v0, -0x1

    .line 263
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    return-void

    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3sl/em;->h:Landroid/graphics/Paint;

    const/high16 v0, -0x1000000

    .line 265
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "WaterMarkerView"

    const-string v1, "changeBitmap"

    .line 268
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 269
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final b()Landroid/graphics/Point;
    .locals 3

    .line 274
    new-instance v0, Landroid/graphics/Point;

    iget v1, p0, Lcom/amap/api/col/3sl/em;->m:I

    iget v2, p0, Lcom/amap/api/col/3sl/em;->n:I

    add-int/lit8 v2, v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    return-object v0
.end method

.method public final b(I)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lcom/amap/api/col/3sl/em;->o:I

    iput p1, p0, Lcom/amap/api/col/3sl/em;->q:I

    .line 287
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/em;->c()V

    return-void
.end method

.method public final b(Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/em;->u:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iput-boolean p1, p0, Lcom/amap/api/col/3sl/em;->y:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3sl/em;->e:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_2

    .line 495
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/em;->k:I

    iget-object p1, p0, Lcom/amap/api/col/3sl/em;->e:Landroid/graphics/Bitmap;

    .line 496
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/em;->j:I

    return-void

    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3sl/em;->a:Landroid/graphics/Bitmap;

    .line 501
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/em;->k:I

    iget-object p1, p0, Lcom/amap/api/col/3sl/em;->a:Landroid/graphics/Bitmap;

    .line 502
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/em;->j:I

    :cond_2
    return-void
.end method

.method public final c()V
    .locals 1

    .line 347
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/em;->getWidth()I

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/em;->getHeight()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 354
    :cond_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/em;->f()V

    .line 355
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/em;->postInvalidate()V

    :cond_1
    :goto_0
    return-void
.end method

.method public final c(I)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lcom/amap/api/col/3sl/em;->o:I

    iput p1, p0, Lcom/amap/api/col/3sl/em;->p:I

    .line 293
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/em;->c()V

    return-void
.end method

.method public final c(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/em;->u:Z

    return-void
.end method

.method public final d(I)F
    .locals 3

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/em;->u:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    if-eqz p1, :cond_3

    const/4 v0, 0x1

    const/high16 v2, 0x3f800000    # 1.0f

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    goto :goto_1

    :cond_1
    iget p1, p0, Lcom/amap/api/col/3sl/em;->w:F

    goto :goto_0

    :cond_2
    iget p1, p0, Lcom/amap/api/col/3sl/em;->v:F

    :goto_0
    sub-float v1, v2, p1

    goto :goto_1

    :cond_3
    iget v1, p0, Lcom/amap/api/col/3sl/em;->v:F

    :goto_1
    return v1
.end method

.method public final d(Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/em;->u:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/em;->s:Z

    if-eq v0, p1, :cond_3

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/em;->s:Z

    if-eqz p1, :cond_2

    iget-boolean p1, p0, Lcom/amap/api/col/3sl/em;->i:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3sl/em;->d:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_3

    .line 526
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/em;->k:I

    iget-object p1, p0, Lcom/amap/api/col/3sl/em;->d:Landroid/graphics/Bitmap;

    .line 527
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/em;->j:I

    return-void

    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3sl/em;->c:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_3

    .line 531
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/em;->k:I

    iget-object p1, p0, Lcom/amap/api/col/3sl/em;->c:Landroid/graphics/Bitmap;

    .line 532
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/em;->j:I

    return-void

    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3sl/em;->a:Landroid/graphics/Bitmap;

    .line 538
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/em;->k:I

    iget-object p1, p0, Lcom/amap/api/col/3sl/em;->a:Landroid/graphics/Bitmap;

    .line 539
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/em;->j:I

    :cond_3
    return-void
.end method

.method public final d()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/em;->i:Z

    return v0
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/em;->u:Z

    if-nez v0, :cond_0

    return-void

    .line 364
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/em;->getWidth()I

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/em;->getHeight()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/em;->b:Landroid/graphics/Bitmap;

    if-nez v0, :cond_2

    return-void

    :cond_2
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/em;->r:Z

    if-nez v0, :cond_3

    .line 377
    invoke-direct {p0}, Lcom/amap/api/col/3sl/em;->f()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/em;->r:Z

    .line 380
    :cond_3
    invoke-direct {p0}, Lcom/amap/api/col/3sl/em;->e()Landroid/graphics/Bitmap;

    move-result-object v0

    iget v1, p0, Lcom/amap/api/col/3sl/em;->m:I

    int-to-float v1, v1

    iget v2, p0, Lcom/amap/api/col/3sl/em;->n:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/amap/api/col/3sl/em;->h:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    :goto_0
    return-void

    :catchall_0
    move-exception p1

    const-string v0, "WaterMarkerView"

    const-string v1, "onDraw"

    .line 382
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 383
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
