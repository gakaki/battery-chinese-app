.class public Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;
.super Ljava/lang/Object;
.source "AMapAppRequestParam.java"


# static fields
.field public static final RESOURCE_TYPE_ABSPATH:I = 0x4

.field public static final RESOURCE_TYPE_BINARY:I = 0x3

.field public static final RESOURCE_TYPE_IMAGE:I = 0x1

.field public static final RESOURCE_TYPE_NONE:I = 0x0

.field public static final RESOURCE_TYPE_SVG:I = 0x2


# instance fields
.field private callback:Lcom/autonavi/base/ae/gmap/ResourceCallback;

.field private contextId:J

.field private expectHeight:I

.field private expectWidth:I

.field private resourceType:I

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 26
    iput v0, p0, Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;->resourceType:I

    const-wide/16 v1, 0x0

    .line 28
    iput-wide v1, p0, Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;->contextId:J

    .line 30
    iput v0, p0, Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;->expectWidth:I

    .line 32
    iput v0, p0, Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;->expectHeight:I

    return-void
.end method


# virtual methods
.method public generateCallback(J)V
    .locals 1

    .line 49
    new-instance v0, Lcom/autonavi/base/ae/gmap/ResourceCallback;

    invoke-direct {v0, p1, p2}, Lcom/autonavi/base/ae/gmap/ResourceCallback;-><init>(J)V

    iput-object v0, p0, Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;->callback:Lcom/autonavi/base/ae/gmap/ResourceCallback;

    return-void
.end method

.method public getCallback()Lcom/autonavi/base/ae/gmap/ResourceCallback;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;->callback:Lcom/autonavi/base/ae/gmap/ResourceCallback;

    return-object v0
.end method

.method public getContextId()J
    .locals 2

    .line 74
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;->contextId:J

    return-wide v0
.end method

.method public getExpectHeight()I
    .locals 1

    .line 94
    iget v0, p0, Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;->expectHeight:I

    return v0
.end method

.method public getExpectWidth()I
    .locals 1

    .line 84
    iget v0, p0, Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;->expectWidth:I

    return v0
.end method

.method public getResourceType()I
    .locals 1

    .line 64
    iget v0, p0, Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;->resourceType:I

    return v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;->url:Ljava/lang/String;

    return-object v0
.end method

.method public setCallback(Lcom/autonavi/base/ae/gmap/ResourceCallback;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;->callback:Lcom/autonavi/base/ae/gmap/ResourceCallback;

    return-void
.end method

.method public setContextId(J)V
    .locals 0

    .line 79
    iput-wide p1, p0, Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;->contextId:J

    return-void
.end method

.method public setExpectHeight(I)V
    .locals 0

    .line 99
    iput p1, p0, Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;->expectHeight:I

    return-void
.end method

.method public setExpectWidth(I)V
    .locals 0

    .line 89
    iput p1, p0, Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;->expectWidth:I

    return-void
.end method

.method public setResourceType(I)V
    .locals 0

    .line 69
    iput p1, p0, Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;->resourceType:I

    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;->url:Ljava/lang/String;

    return-void
.end method
