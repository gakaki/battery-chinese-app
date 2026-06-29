.class public Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;
.super Lcom/amap/api/maps/model/particle/ColorGenerate;
.source "RandomColorBetWeenTwoConstants.java"


# instance fields
.field private a:F

.field private a1:F

.field private b:F

.field private b1:F

.field private color:[F

.field private g:F

.field private g1:F

.field private r:F

.field private r1:F

.field private random:Ljava/util/Random;


# direct methods
.method public constructor <init>(FFFFFFFF)V
    .locals 1

    .line 38
    invoke-direct {p0}, Lcom/amap/api/maps/model/particle/ColorGenerate;-><init>()V

    const/4 v0, 0x4

    new-array v0, v0, [F

    .line 20
    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->color:[F

    .line 23
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->random:Ljava/util/Random;

    const/high16 v0, 0x437f0000    # 255.0f

    div-float/2addr p1, v0

    .line 39
    iput p1, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->r:F

    div-float/2addr p2, v0

    .line 40
    iput p2, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->g:F

    div-float/2addr p3, v0

    .line 41
    iput p3, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->b:F

    div-float/2addr p4, v0

    .line 42
    iput p4, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->a:F

    div-float/2addr p5, v0

    .line 43
    iput p5, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->r1:F

    div-float/2addr p6, v0

    .line 44
    iput p6, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->g1:F

    div-float/2addr p7, v0

    .line 45
    iput p7, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->b1:F

    div-float/2addr p8, v0

    .line 46
    iput p8, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->a1:F

    const/4 p1, 0x0

    .line 48
    iput p1, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->type:I

    return-void

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method public getColor()[F
    .locals 4

    .line 59
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->color:[F

    iget-object v1, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->random:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    iget v2, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->r1:F

    iget v3, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->r:F

    sub-float/2addr v2, v3

    mul-float v1, v1, v2

    add-float/2addr v1, v3

    const/4 v2, 0x0

    aput v1, v0, v2

    .line 60
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->color:[F

    iget-object v1, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->random:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    iget v2, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->g1:F

    iget v3, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->g:F

    sub-float/2addr v2, v3

    mul-float v1, v1, v2

    add-float/2addr v1, v3

    const/4 v2, 0x1

    aput v1, v0, v2

    .line 61
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->color:[F

    iget-object v1, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->random:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    iget v2, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->b1:F

    iget v3, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->b:F

    sub-float/2addr v2, v3

    mul-float v1, v1, v2

    add-float/2addr v1, v3

    const/4 v2, 0x2

    aput v1, v0, v2

    .line 62
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->color:[F

    iget-object v1, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->random:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    iget v2, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->a1:F

    iget v3, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->a:F

    sub-float/2addr v2, v3

    mul-float v1, v1, v2

    add-float/2addr v1, v3

    const/4 v2, 0x3

    aput v1, v0, v2

    .line 64
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/RandomColorBetWeenTwoConstants;->color:[F

    return-object v0
.end method
