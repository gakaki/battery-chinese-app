.class Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;
.super Ljava/lang/Object;
.source "DropboxHeader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/scwang/smartrefresh/header/DropboxHeader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "BoxBody"
.end annotation


# instance fields
.field private boxBottom:I

.field private boxCenterBottom:I

.field private boxCenterTop:I

.field private boxCenterX:I

.field private boxCenterY:I

.field private boxLeft:I

.field private boxRight:I

.field private boxSideLength:I

.field private boxTop:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 432
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/scwang/smartrefresh/header/DropboxHeader$1;)V
    .locals 0

    .line 432
    invoke-direct {p0}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;-><init>()V

    return-void
.end method

.method static synthetic access$1000(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I
    .locals 0

    .line 432
    iget p0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->boxCenterX:I

    return p0
.end method

.method static synthetic access$1100(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I
    .locals 0

    .line 432
    iget p0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->boxRight:I

    return p0
.end method

.method static synthetic access$1200(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I
    .locals 0

    .line 432
    iget p0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->boxTop:I

    return p0
.end method

.method static synthetic access$1300(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I
    .locals 0

    .line 432
    iget p0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->boxBottom:I

    return p0
.end method

.method static synthetic access$1400(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I
    .locals 0

    .line 432
    iget p0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->boxCenterBottom:I

    return p0
.end method

.method static synthetic access$1500(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I
    .locals 0

    .line 432
    iget p0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->boxSideLength:I

    return p0
.end method

.method static synthetic access$700(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I
    .locals 0

    .line 432
    iget p0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->boxCenterY:I

    return p0
.end method

.method static synthetic access$800(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I
    .locals 0

    .line 432
    iget p0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->boxCenterTop:I

    return p0
.end method

.method static synthetic access$900(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I
    .locals 0

    .line 432
    iget p0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->boxLeft:I

    return p0
.end method


# virtual methods
.method measure(IIII)Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;
    .locals 5

    .line 445
    iput p3, p0, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->boxSideLength:I

    .line 446
    div-int/lit8 v0, p1, 0x2

    iput v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->boxCenterX:I

    sub-int/2addr p2, p4

    .line 447
    iput p2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->boxBottom:I

    mul-int/lit8 p4, p3, 0x2

    sub-int/2addr p2, p4

    .line 448
    iput p2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->boxTop:I

    int-to-double v1, p3

    const-wide v3, 0x3ff0c152382d7365L    # 1.0471975511965976

    .line 449
    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    mul-double v1, v1, v3

    double-to-int p2, v1

    sub-int/2addr v0, p2

    iput v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->boxLeft:I

    .line 450
    iget p2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->boxTop:I

    div-int/lit8 p4, p3, 0x2

    add-int/2addr p2, p4

    iput p2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->boxCenterTop:I

    .line 451
    iget p2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->boxBottom:I

    sub-int p4, p2, p4

    iput p4, p0, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->boxCenterBottom:I

    sub-int/2addr p1, v0

    .line 452
    iput p1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->boxRight:I

    sub-int/2addr p2, p3

    .line 453
    iput p2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->boxCenterY:I

    return-object p0
.end method
