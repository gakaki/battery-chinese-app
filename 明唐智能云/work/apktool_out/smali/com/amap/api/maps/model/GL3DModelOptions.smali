.class public Lcom/amap/api/maps/model/GL3DModelOptions;
.super Lcom/amap/api/maps/model/BaseOptions;
.source "GL3DModelOptions.java"


# instance fields
.field private altitude:D

.field private bitmapDescriptor:Lcom/amap/api/maps/model/BitmapDescriptor;

.field private fixedDisplaySizeEnabled:Z

.field private fixedLength:I

.field private isModeltUpdate:Z

.field private latLng:Lcom/amap/api/maps/model/LatLng;

.field private modelData:Ljava/lang/String;

.field private rotate:F

.field private snippet:Ljava/lang/String;

.field private title:Ljava/lang/String;

.field private visibile:Z


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 48
    invoke-direct {p0}, Lcom/amap/api/maps/model/BaseOptions;-><init>()V

    const/4 v0, 0x0

    .line 21
    iput-boolean v0, p0, Lcom/amap/api/maps/model/GL3DModelOptions;->isModeltUpdate:Z

    const/16 v1, 0x32

    .line 30
    iput v1, p0, Lcom/amap/api/maps/model/GL3DModelOptions;->fixedLength:I

    const-wide/16 v1, 0x0

    .line 33
    iput-wide v1, p0, Lcom/amap/api/maps/model/GL3DModelOptions;->altitude:D

    const/4 v1, 0x1

    .line 36
    iput-boolean v1, p0, Lcom/amap/api/maps/model/GL3DModelOptions;->visibile:Z

    .line 39
    iput-boolean v0, p0, Lcom/amap/api/maps/model/GL3DModelOptions;->fixedDisplaySizeEnabled:Z

    const-string v0, "GL3DModelOptions"

    .line 49
    iput-object v0, p0, Lcom/amap/api/maps/model/GL3DModelOptions;->type:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public altitude(D)Lcom/amap/api/maps/model/GL3DModelOptions;
    .locals 0

    .line 66
    iput-wide p1, p0, Lcom/amap/api/maps/model/GL3DModelOptions;->altitude:D

    return-object p0
.end method

.method public angle(F)Lcom/amap/api/maps/model/GL3DModelOptions;
    .locals 0

    .line 89
    iput p1, p0, Lcom/amap/api/maps/model/GL3DModelOptions;->rotate:F

    return-object p0
.end method

.method public fixedDisplaySizeEnabled(Z)Lcom/amap/api/maps/model/GL3DModelOptions;
    .locals 0

    .line 75
    iput-boolean p1, p0, Lcom/amap/api/maps/model/GL3DModelOptions;->fixedDisplaySizeEnabled:Z

    return-object p0
.end method

.method public getAltitude()D
    .locals 2

    .line 71
    iget-wide v0, p0, Lcom/amap/api/maps/model/GL3DModelOptions;->altitude:D

    return-wide v0
.end method

.method public getAngle()F
    .locals 1

    .line 94
    iget v0, p0, Lcom/amap/api/maps/model/GL3DModelOptions;->rotate:F

    return v0
.end method

.method public getBitmapDescriptor()Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/amap/api/maps/model/GL3DModelOptions;->bitmapDescriptor:Lcom/amap/api/maps/model/BitmapDescriptor;

    return-object v0
.end method

.method public getLatLng()Lcom/amap/api/maps/model/LatLng;
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/amap/api/maps/model/GL3DModelOptions;->latLng:Lcom/amap/api/maps/model/LatLng;

    return-object v0
.end method

.method public getModelFixedLength()I
    .locals 1

    .line 111
    iget v0, p0, Lcom/amap/api/maps/model/GL3DModelOptions;->fixedLength:I

    return v0
.end method

.method public getSnippet()Ljava/lang/String;
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/amap/api/maps/model/GL3DModelOptions;->snippet:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 134
    iget-object v0, p0, Lcom/amap/api/maps/model/GL3DModelOptions;->title:Ljava/lang/String;

    return-object v0
.end method

.method public isFixedDisplaySizeEnabled()Z
    .locals 1

    .line 80
    iget-boolean v0, p0, Lcom/amap/api/maps/model/GL3DModelOptions;->fixedDisplaySizeEnabled:Z

    return v0
.end method

.method public isVisible()Z
    .locals 1

    .line 120
    iget-boolean v0, p0, Lcom/amap/api/maps/model/GL3DModelOptions;->visibile:Z

    return v0
.end method

.method public position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/GL3DModelOptions;
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/amap/api/maps/model/GL3DModelOptions;->latLng:Lcom/amap/api/maps/model/LatLng;

    return-object p0
.end method

.method public setModelFixedLength(I)Lcom/amap/api/maps/model/GL3DModelOptions;
    .locals 0

    .line 106
    iput p1, p0, Lcom/amap/api/maps/model/GL3DModelOptions;->fixedLength:I

    return-object p0
.end method

.method public setVisible(Z)Lcom/amap/api/maps/model/GL3DModelOptions;
    .locals 0

    .line 115
    iput-boolean p1, p0, Lcom/amap/api/maps/model/GL3DModelOptions;->visibile:Z

    return-object p0
.end method

.method public snippet(Ljava/lang/String;)Lcom/amap/api/maps/model/GL3DModelOptions;
    .locals 0

    .line 129
    iput-object p1, p0, Lcom/amap/api/maps/model/GL3DModelOptions;->snippet:Ljava/lang/String;

    return-object p0
.end method

.method public textureDrawable(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/GL3DModelOptions;
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/amap/api/maps/model/GL3DModelOptions;->bitmapDescriptor:Lcom/amap/api/maps/model/BitmapDescriptor;

    return-object p0
.end method

.method public title(Ljava/lang/String;)Lcom/amap/api/maps/model/GL3DModelOptions;
    .locals 0

    .line 124
    iput-object p1, p0, Lcom/amap/api/maps/model/GL3DModelOptions;->title:Ljava/lang/String;

    return-object p0
.end method

.method public vertexData(Ljava/lang/String;)Lcom/amap/api/maps/model/GL3DModelOptions;
    .locals 1

    if-eqz p1, :cond_0

    .line 58
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 59
    iput-object p1, p0, Lcom/amap/api/maps/model/GL3DModelOptions;->modelData:Ljava/lang/String;

    const/4 p1, 0x1

    .line 60
    iput-boolean p1, p0, Lcom/amap/api/maps/model/GL3DModelOptions;->isModeltUpdate:Z

    :cond_0
    return-object p0
.end method
