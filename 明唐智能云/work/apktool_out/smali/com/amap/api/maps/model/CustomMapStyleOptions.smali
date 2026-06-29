.class public Lcom/amap/api/maps/model/CustomMapStyleOptions;
.super Ljava/lang/Object;
.source "CustomMapStyleOptions.java"


# instance fields
.field private enable:Z

.field private styleData:[B

.field private styleDataOversea:[B

.field private styleDataOverseaPath:Ljava/lang/String;

.field private styleDataPath:Ljava/lang/String;

.field private styleExtraData:[B

.field private styleExtraPath:Ljava/lang/String;

.field private styleId:Ljava/lang/String;

.field private styleResData:[B

.field private styleResDataPath:Ljava/lang/String;

.field private styleTextureData:[B

.field private styleTexturePath:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 13
    iput-object v0, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleDataPath:Ljava/lang/String;

    .line 15
    iput-object v0, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleData:[B

    .line 19
    iput-object v0, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleTexturePath:Ljava/lang/String;

    .line 22
    iput-object v0, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleTextureData:[B

    .line 27
    iput-object v0, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleId:Ljava/lang/String;

    const/4 v1, 0x1

    .line 31
    iput-boolean v1, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->enable:Z

    .line 35
    iput-object v0, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleExtraData:[B

    .line 37
    iput-object v0, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleExtraPath:Ljava/lang/String;

    .line 41
    iput-object v0, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleDataOverseaPath:Ljava/lang/String;

    .line 43
    iput-object v0, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleDataOversea:[B

    .line 46
    iput-object v0, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleResDataPath:Ljava/lang/String;

    .line 48
    iput-object v0, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleResData:[B

    return-void
.end method


# virtual methods
.method public getStyleData()[B
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleData:[B

    return-object v0
.end method

.method public getStyleDataOversea()[B
    .locals 1

    .line 252
    iget-object v0, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleDataOversea:[B

    return-object v0
.end method

.method public getStyleDataOverseaPath()Ljava/lang/String;
    .locals 1

    .line 229
    iget-object v0, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleDataOverseaPath:Ljava/lang/String;

    return-object v0
.end method

.method public getStyleDataPath()Ljava/lang/String;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleDataPath:Ljava/lang/String;

    return-object v0
.end method

.method public getStyleExtraData()[B
    .locals 1

    .line 185
    iget-object v0, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleExtraData:[B

    return-object v0
.end method

.method public getStyleExtraPath()Ljava/lang/String;
    .locals 1

    .line 206
    iget-object v0, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleExtraPath:Ljava/lang/String;

    return-object v0
.end method

.method public getStyleId()Ljava/lang/String;
    .locals 1

    .line 142
    iget-object v0, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleId:Ljava/lang/String;

    return-object v0
.end method

.method public getStyleResData()[B
    .locals 1

    .line 299
    iget-object v0, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleResData:[B

    return-object v0
.end method

.method public getStyleResDataPath()Ljava/lang/String;
    .locals 1

    .line 276
    iget-object v0, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleResDataPath:Ljava/lang/String;

    return-object v0
.end method

.method public getStyleTextureData()[B
    .locals 1

    .line 121
    iget-object v0, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleTextureData:[B

    return-object v0
.end method

.method public getStyleTexturePath()Ljava/lang/String;
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleTexturePath:Ljava/lang/String;

    return-object v0
.end method

.method public isEnable()Z
    .locals 1

    .line 165
    iget-boolean v0, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->enable:Z

    return v0
.end method

.method public setEnable(Z)Lcom/amap/api/maps/model/CustomMapStyleOptions;
    .locals 0

    .line 175
    iput-boolean p1, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->enable:Z

    return-object p0
.end method

.method public setStyleData([B)Lcom/amap/api/maps/model/CustomMapStyleOptions;
    .locals 0

    .line 110
    iput-object p1, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleData:[B

    return-object p0
.end method

.method public setStyleDataOversea([B)Lcom/amap/api/maps/model/CustomMapStyleOptions;
    .locals 0

    .line 263
    iput-object p1, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleDataOversea:[B

    return-object p0
.end method

.method public setStyleDataOverseaPath(Ljava/lang/String;)Lcom/amap/api/maps/model/CustomMapStyleOptions;
    .locals 0

    .line 240
    iput-object p1, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleDataOverseaPath:Ljava/lang/String;

    return-object p0
.end method

.method public setStyleDataPath(Ljava/lang/String;)Lcom/amap/api/maps/model/CustomMapStyleOptions;
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleDataPath:Ljava/lang/String;

    return-object p0
.end method

.method public setStyleExtraData([B)Lcom/amap/api/maps/model/CustomMapStyleOptions;
    .locals 0

    .line 195
    iput-object p1, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleExtraData:[B

    return-object p0
.end method

.method public setStyleExtraPath(Ljava/lang/String;)Lcom/amap/api/maps/model/CustomMapStyleOptions;
    .locals 0

    .line 217
    iput-object p1, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleExtraPath:Ljava/lang/String;

    return-object p0
.end method

.method public setStyleId(Ljava/lang/String;)Lcom/amap/api/maps/model/CustomMapStyleOptions;
    .locals 0

    .line 154
    iput-object p1, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleId:Ljava/lang/String;

    return-object p0
.end method

.method public setStyleResData([B)Lcom/amap/api/maps/model/CustomMapStyleOptions;
    .locals 0

    return-object p0
.end method

.method public setStyleResDataPath(Ljava/lang/String;)Lcom/amap/api/maps/model/CustomMapStyleOptions;
    .locals 0

    return-object p0
.end method

.method public setStyleTextureData([B)Lcom/amap/api/maps/model/CustomMapStyleOptions;
    .locals 0

    .line 131
    iput-object p1, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleTextureData:[B

    return-object p0
.end method

.method public setStyleTexturePath(Ljava/lang/String;)Lcom/amap/api/maps/model/CustomMapStyleOptions;
    .locals 0

    .line 89
    iput-object p1, p0, Lcom/amap/api/maps/model/CustomMapStyleOptions;->styleTexturePath:Ljava/lang/String;

    return-object p0
.end method
