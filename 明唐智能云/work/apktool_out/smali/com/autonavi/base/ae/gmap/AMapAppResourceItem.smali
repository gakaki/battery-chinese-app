.class public Lcom/autonavi/base/ae/gmap/AMapAppResourceItem;
.super Ljava/lang/Object;
.source "AMapAppResourceItem.java"


# static fields
.field public static final RESOURCE_TYPE_ABSPATH:I = 0x4

.field public static final RESOURCE_TYPE_BINARY:I = 0x3

.field public static final RESOURCE_TYPE_IMAGE:I = 0x1

.field public static final RESOURCE_TYPE_NONE:I = 0x0

.field public static final RESOURCE_TYPE_SVG:I = 0x2


# instance fields
.field private data:[B

.field private imageHeight:I

.field private imageScale:F

.field private imageWidth:I

.field private preAlpha:Z

.field private resourceType:I

.field private size:J


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 24
    iput v0, p0, Lcom/autonavi/base/ae/gmap/AMapAppResourceItem;->resourceType:I

    .line 30
    iput-boolean v0, p0, Lcom/autonavi/base/ae/gmap/AMapAppResourceItem;->preAlpha:Z

    .line 32
    iput v0, p0, Lcom/autonavi/base/ae/gmap/AMapAppResourceItem;->imageWidth:I

    .line 34
    iput v0, p0, Lcom/autonavi/base/ae/gmap/AMapAppResourceItem;->imageHeight:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 36
    iput v0, p0, Lcom/autonavi/base/ae/gmap/AMapAppResourceItem;->imageScale:F

    return-void
.end method


# virtual methods
.method public getData()[B
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/AMapAppResourceItem;->data:[B

    return-object v0
.end method

.method public getImageHeight()I
    .locals 1

    .line 90
    iget v0, p0, Lcom/autonavi/base/ae/gmap/AMapAppResourceItem;->imageHeight:I

    return v0
.end method

.method public getImageScale()F
    .locals 1

    .line 100
    iget v0, p0, Lcom/autonavi/base/ae/gmap/AMapAppResourceItem;->imageScale:F

    return v0
.end method

.method public getImageWidth()I
    .locals 1

    .line 80
    iget v0, p0, Lcom/autonavi/base/ae/gmap/AMapAppResourceItem;->imageWidth:I

    return v0
.end method

.method public getResourceType()I
    .locals 1

    .line 40
    iget v0, p0, Lcom/autonavi/base/ae/gmap/AMapAppResourceItem;->resourceType:I

    return v0
.end method

.method public getSize()J
    .locals 2

    .line 60
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/AMapAppResourceItem;->size:J

    return-wide v0
.end method

.method public isPreAlpha()Z
    .locals 1

    .line 70
    iget-boolean v0, p0, Lcom/autonavi/base/ae/gmap/AMapAppResourceItem;->preAlpha:Z

    return v0
.end method

.method public setData([B)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/autonavi/base/ae/gmap/AMapAppResourceItem;->data:[B

    return-void
.end method

.method public setImageHeight(I)V
    .locals 0

    .line 95
    iput p1, p0, Lcom/autonavi/base/ae/gmap/AMapAppResourceItem;->imageHeight:I

    return-void
.end method

.method public setImageScale(F)V
    .locals 0

    .line 105
    iput p1, p0, Lcom/autonavi/base/ae/gmap/AMapAppResourceItem;->imageScale:F

    return-void
.end method

.method public setImageWidth(I)V
    .locals 0

    .line 85
    iput p1, p0, Lcom/autonavi/base/ae/gmap/AMapAppResourceItem;->imageWidth:I

    return-void
.end method

.method public setPreAlpha(Z)V
    .locals 0

    .line 75
    iput-boolean p1, p0, Lcom/autonavi/base/ae/gmap/AMapAppResourceItem;->preAlpha:Z

    return-void
.end method

.method public setResourceType(I)V
    .locals 0

    .line 45
    iput p1, p0, Lcom/autonavi/base/ae/gmap/AMapAppResourceItem;->resourceType:I

    return-void
.end method

.method public setSize(J)V
    .locals 0

    .line 65
    iput-wide p1, p0, Lcom/autonavi/base/ae/gmap/AMapAppResourceItem;->size:J

    return-void
.end method
