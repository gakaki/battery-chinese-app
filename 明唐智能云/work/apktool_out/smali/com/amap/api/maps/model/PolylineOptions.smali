.class public final Lcom/amap/api/maps/model/PolylineOptions;
.super Lcom/amap/api/maps/model/BaseOptions;
.source "PolylineOptions.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;,
        Lcom/amap/api/maps/model/PolylineOptions$LineJoinType;,
        Lcom/amap/api/maps/model/PolylineOptions$LineCapType;
    }
.end annotation


# static fields
.field public static final CREATOR:Lcom/amap/api/maps/model/PolylineOptionsCreator;

.field public static final DOTTEDLINE_TYPE_CIRCLE:I = 0x1

.field public static final DOTTEDLINE_TYPE_SQUARE:I


# instance fields
.field a:Ljava/lang/String;

.field private color:I

.field private colorValues:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private customIndexs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private customTexture:Lcom/amap/api/maps/model/BitmapDescriptor;

.field private customTextureList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/BitmapDescriptor;",
            ">;"
        }
    .end annotation
.end field

.field private dottedLineType:I

.field private eraseColor:I

.field private eraseTexture:Lcom/amap/api/maps/model/BitmapDescriptor;

.field private eraseVisible:Z

.field private footPrintGap:F

.field private footPrintTexture:Lcom/amap/api/maps/model/BitmapDescriptor;

.field private isAboveMaskLayer:Z

.field private isDottedLine:Z

.field private isGeodesic:Z

.field private isGradient:Z

.field private isUseTexture:Z

.field private isVisible:Z

.field private jniColorValues:[I

.field private jniCustomIndexes:[I

.field private lineCapType:Lcom/amap/api/maps/model/PolylineOptions$LineCapType;

.field private lineJoinType:Lcom/amap/api/maps/model/PolylineOptions$LineJoinType;

.field private nLineCapType:I

.field private nLineJoinType:I

.field private final points:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;"
        }
    .end annotation
.end field

.field private showPolylineRangeEnable:Z

.field private shownPolylineRangeBegin:F

.field private shownPolylineRangeEnd:F

.field private shownRangeBegin:F

.field private shownRangeEnd:F

.field private shownRatio:F

.field private transparency:F

.field private updateFlags:Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;

.field private width:F

.field private zIndex:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    new-instance v0, Lcom/amap/api/maps/model/PolylineOptionsCreator;

    invoke-direct {v0}, Lcom/amap/api/maps/model/PolylineOptionsCreator;-><init>()V

    sput-object v0, Lcom/amap/api/maps/model/PolylineOptions;->CREATOR:Lcom/amap/api/maps/model/PolylineOptionsCreator;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 116
    invoke-direct {p0}, Lcom/amap/api/maps/model/BaseOptions;-><init>()V

    const/high16 v0, 0x41200000    # 10.0f

    .line 46
    iput v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->width:F

    const/high16 v0, -0x1000000

    .line 47
    iput v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->color:I

    const/4 v0, 0x0

    .line 48
    iput v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->zIndex:F

    const/4 v1, 0x1

    .line 49
    iput-boolean v1, p0, Lcom/amap/api/maps/model/PolylineOptions;->isVisible:Z

    .line 66
    iput-boolean v1, p0, Lcom/amap/api/maps/model/PolylineOptions;->isUseTexture:Z

    const/4 v1, 0x0

    .line 67
    iput-boolean v1, p0, Lcom/amap/api/maps/model/PolylineOptions;->isGeodesic:Z

    .line 69
    iput-boolean v1, p0, Lcom/amap/api/maps/model/PolylineOptions;->isDottedLine:Z

    .line 70
    iput-boolean v1, p0, Lcom/amap/api/maps/model/PolylineOptions;->isGradient:Z

    const/high16 v2, 0x3f800000    # 1.0f

    .line 75
    iput v2, p0, Lcom/amap/api/maps/model/PolylineOptions;->transparency:F

    .line 78
    iput-boolean v1, p0, Lcom/amap/api/maps/model/PolylineOptions;->isAboveMaskLayer:Z

    .line 79
    iput v1, p0, Lcom/amap/api/maps/model/PolylineOptions;->dottedLineType:I

    .line 81
    sget-object v2, Lcom/amap/api/maps/model/PolylineOptions$LineCapType;->LineCapRound:Lcom/amap/api/maps/model/PolylineOptions$LineCapType;

    iput-object v2, p0, Lcom/amap/api/maps/model/PolylineOptions;->lineCapType:Lcom/amap/api/maps/model/PolylineOptions$LineCapType;

    .line 84
    sget-object v2, Lcom/amap/api/maps/model/PolylineOptions$LineJoinType;->LineJoinBevel:Lcom/amap/api/maps/model/PolylineOptions$LineJoinType;

    iput-object v2, p0, Lcom/amap/api/maps/model/PolylineOptions;->lineJoinType:Lcom/amap/api/maps/model/PolylineOptions$LineJoinType;

    const/4 v2, 0x3

    .line 87
    iput v2, p0, Lcom/amap/api/maps/model/PolylineOptions;->nLineCapType:I

    .line 88
    iput v1, p0, Lcom/amap/api/maps/model/PolylineOptions;->nLineJoinType:I

    const/high16 v2, -0x40800000    # -1.0f

    .line 91
    iput v2, p0, Lcom/amap/api/maps/model/PolylineOptions;->shownRatio:F

    .line 93
    iput v2, p0, Lcom/amap/api/maps/model/PolylineOptions;->shownRangeBegin:F

    .line 94
    iput v2, p0, Lcom/amap/api/maps/model/PolylineOptions;->shownRangeEnd:F

    const/high16 v2, 0x42c80000    # 100.0f

    .line 97
    iput v2, p0, Lcom/amap/api/maps/model/PolylineOptions;->footPrintGap:F

    .line 99
    iput-boolean v1, p0, Lcom/amap/api/maps/model/PolylineOptions;->eraseVisible:Z

    const v2, -0x777778

    .line 100
    iput v2, p0, Lcom/amap/api/maps/model/PolylineOptions;->eraseColor:I

    .line 108
    iput v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->shownPolylineRangeBegin:F

    .line 109
    iput v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->shownPolylineRangeEnd:F

    .line 110
    iput-boolean v1, p0, Lcom/amap/api/maps/model/PolylineOptions;->showPolylineRangeEnable:Z

    .line 1029
    new-instance v0, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;

    invoke-direct {v0}, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;-><init>()V

    iput-object v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->updateFlags:Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;

    .line 117
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->points:Ljava/util/List;

    const-string v0, "PolylineOptions"

    .line 118
    iput-object v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->type:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final aboveMaskLayer(Z)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 0

    .line 636
    iput-boolean p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->isAboveMaskLayer:Z

    return-object p0
.end method

.method public final add(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 1

    if-eqz p1, :cond_0

    .line 300
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->points:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 301
    iget-object p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->updateFlags:Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;->isPointsUpdated:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 303
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_0
    return-object p0
.end method

.method public final varargs add([Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 1

    if-eqz p1, :cond_0

    .line 319
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->points:Ljava/util/List;

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 320
    iget-object p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->updateFlags:Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;->isPointsUpdated:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 322
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_0
    return-object p0
.end method

.method public final addAll(Ljava/lang/Iterable;)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;)",
            "Lcom/amap/api/maps/model/PolylineOptions;"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 338
    :try_start_0
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 339
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 340
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/model/LatLng;

    .line 341
    iget-object v1, p0, Lcom/amap/api/maps/model/PolylineOptions;->points:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 343
    :cond_0
    iget-object p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->updateFlags:Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;->isPointsUpdated:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 345
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    :goto_1
    return-object p0
.end method

.method public final color(I)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 0

    .line 371
    iput p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->color:I

    return-object p0
.end method

.method public final colorValues(Ljava/util/List;)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)",
            "Lcom/amap/api/maps/model/PolylineOptions;"
        }
    .end annotation

    .line 224
    :try_start_0
    iput-object p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->colorValues:Ljava/util/List;

    .line 225
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->jniColorValues:[I

    const/4 v0, 0x0

    .line 226
    :goto_0
    iget-object v1, p0, Lcom/amap/api/maps/model/PolylineOptions;->jniColorValues:[I

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 227
    iget-object v1, p0, Lcom/amap/api/maps/model/PolylineOptions;->jniColorValues:[I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 229
    :cond_0
    iget-object p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->updateFlags:Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;->isColorValuesUpdated:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object p0
.end method

.method public final describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final geodesic(Z)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 0

    .line 410
    iput-boolean p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->isGeodesic:Z

    return-object p0
.end method

.method public final getColor()I
    .locals 1

    .line 539
    iget v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->color:I

    return v0
.end method

.method public final getColorValues()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 244
    iget-object v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->colorValues:Ljava/util/List;

    return-object v0
.end method

.method public final getCustomTexture()Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->customTexture:Lcom/amap/api/maps/model/BitmapDescriptor;

    return-object v0
.end method

.method public final getCustomTextureIndex()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 211
    iget-object v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->customIndexs:Ljava/util/List;

    return-object v0
.end method

.method public final getCustomTextureList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/BitmapDescriptor;",
            ">;"
        }
    .end annotation

    .line 177
    iget-object v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->customTextureList:Ljava/util/List;

    return-object v0
.end method

.method public final getDottedLineType()I
    .locals 1

    .line 509
    iget v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->dottedLineType:I

    return v0
.end method

.method public final getEraseColor()I
    .locals 1

    .line 908
    iget v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->eraseColor:I

    return v0
.end method

.method public final getEraseTexture()Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 1

    .line 869
    iget-object v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->eraseTexture:Lcom/amap/api/maps/model/BitmapDescriptor;

    return-object v0
.end method

.method public final getEraseVisible()Z
    .locals 1

    .line 881
    iget-boolean v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->eraseVisible:Z

    return v0
.end method

.method public final getFootPrintGap()F
    .locals 1

    .line 842
    iget v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->footPrintGap:F

    return v0
.end method

.method public final getFootPrintTexture()Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 1

    .line 818
    iget-object v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->footPrintTexture:Lcom/amap/api/maps/model/BitmapDescriptor;

    return-object v0
.end method

.method public final getLineCapType()Lcom/amap/api/maps/model/PolylineOptions$LineCapType;
    .locals 1

    .line 488
    iget-object v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->lineCapType:Lcom/amap/api/maps/model/PolylineOptions$LineCapType;

    return-object v0
.end method

.method public final getLineJoinType()Lcom/amap/api/maps/model/PolylineOptions$LineJoinType;
    .locals 1

    .line 498
    iget-object v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->lineJoinType:Lcom/amap/api/maps/model/PolylineOptions$LineJoinType;

    return-object v0
.end method

.method public final getPoints()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;"
        }
    .end annotation

    .line 519
    iget-object v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->points:Ljava/util/List;

    return-object v0
.end method

.method public final getPolylineShownRangeBegin()F
    .locals 1

    .line 782
    iget v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->shownPolylineRangeBegin:F

    return v0
.end method

.method public final getPolylineShownRangeEnd()F
    .locals 1

    .line 792
    iget v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->shownPolylineRangeEnd:F

    return v0
.end method

.method public final getShownRangeBegin()F
    .locals 1

    .line 725
    iget v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->shownRangeBegin:F

    return v0
.end method

.method public final getShownRangeEnd()F
    .locals 1

    .line 735
    iget v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->shownRangeEnd:F

    return v0
.end method

.method public final getShownRatio()F
    .locals 1

    .line 678
    iget v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->shownRatio:F

    return v0
.end method

.method public final getTransparency()F
    .locals 1

    .line 624
    iget v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->transparency:F

    return v0
.end method

.method public final bridge synthetic getUpdateFlags()Lcom/amap/api/maps/model/BaseOptions$BaseUpdateFlags;
    .locals 1

    .line 22
    invoke-virtual {p0}, Lcom/amap/api/maps/model/PolylineOptions;->getUpdateFlags()Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;

    move-result-object v0

    return-object v0
.end method

.method public final getUpdateFlags()Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;
    .locals 1

    .line 1046
    iget-object v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->updateFlags:Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;

    return-object v0
.end method

.method public final getWidth()F
    .locals 1

    .line 529
    iget v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->width:F

    return v0
.end method

.method public final getZIndex()F
    .locals 1

    .line 549
    iget v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->zIndex:F

    return v0
.end method

.method public final isAboveMaskLayer()Z
    .locals 1

    .line 648
    iget-boolean v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->isAboveMaskLayer:Z

    return v0
.end method

.method public final isDottedLine()Z
    .locals 1

    .line 434
    iget-boolean v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->isDottedLine:Z

    return v0
.end method

.method public final isGeodesic()Z
    .locals 1

    .line 287
    iget-boolean v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->isGeodesic:Z

    return v0
.end method

.method public final isShowPolylineRangeEnable()Z
    .locals 1

    .line 756
    iget-boolean v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->showPolylineRangeEnable:Z

    return v0
.end method

.method public final isUseGradient()Z
    .locals 1

    .line 266
    iget-boolean v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->isGradient:Z

    return v0
.end method

.method public final isUseTexture()Z
    .locals 1

    .line 277
    iget-boolean v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->isUseTexture:Z

    return v0
.end method

.method public final isVisible()Z
    .locals 1

    .line 559
    iget-boolean v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->isVisible:Z

    return v0
.end method

.method public final lineCapType(Lcom/amap/api/maps/model/PolylineOptions$LineCapType;)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 0

    if-eqz p1, :cond_0

    .line 460
    iput-object p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->lineCapType:Lcom/amap/api/maps/model/PolylineOptions$LineCapType;

    .line 461
    invoke-virtual {p1}, Lcom/amap/api/maps/model/PolylineOptions$LineCapType;->getTypeValue()I

    move-result p1

    iput p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->nLineCapType:I

    :cond_0
    return-object p0
.end method

.method public final lineJoinType(Lcom/amap/api/maps/model/PolylineOptions$LineJoinType;)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 0

    if-eqz p1, :cond_0

    .line 475
    iput-object p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->lineJoinType:Lcom/amap/api/maps/model/PolylineOptions$LineJoinType;

    .line 476
    invoke-virtual {p1}, Lcom/amap/api/maps/model/PolylineOptions$LineJoinType;->getTypeValue()I

    move-result p1

    iput p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->nLineJoinType:I

    :cond_0
    return-object p0
.end method

.method public final resetUpdateFlags()V
    .locals 1

    .line 1037
    iget-object v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->updateFlags:Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;->reset()V

    return-void
.end method

.method public final setCustomTexture(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 0

    .line 141
    iput-object p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->customTexture:Lcom/amap/api/maps/model/BitmapDescriptor;

    return-object p0
.end method

.method public final setCustomTextureIndex(Ljava/util/List;)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)",
            "Lcom/amap/api/maps/model/PolylineOptions;"
        }
    .end annotation

    .line 189
    :try_start_0
    iput-object p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->customIndexs:Ljava/util/List;

    .line 190
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->jniCustomIndexes:[I

    const/4 v0, 0x0

    .line 191
    :goto_0
    iget-object v1, p0, Lcom/amap/api/maps/model/PolylineOptions;->jniCustomIndexes:[I

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 192
    iget-object v1, p0, Lcom/amap/api/maps/model/PolylineOptions;->jniCustomIndexes:[I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 194
    :cond_0
    iget-object p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->updateFlags:Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;->isCustomIndexesUpdated:Z

    .line 196
    iget-object p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->updateFlags:Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;

    iput-boolean v0, p1, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;->isCustomTextureListUpdated:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object p0
.end method

.method public final setCustomTextureList(Ljava/util/List;)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/BitmapDescriptor;",
            ">;)",
            "Lcom/amap/api/maps/model/PolylineOptions;"
        }
    .end annotation

    .line 164
    iput-object p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->customTextureList:Ljava/util/List;

    .line 165
    iget-object p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->updateFlags:Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;->isCustomTextureListUpdated:Z

    .line 166
    iget-object p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->updateFlags:Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;

    iput-boolean v0, p1, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;->isCustomIndexesUpdated:Z

    return-object p0
.end method

.method public final setDottedLine(Z)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 0

    .line 423
    iput-boolean p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->isDottedLine:Z

    return-object p0
.end method

.method public final setDottedLineType(I)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    .line 447
    :goto_0
    iput p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->dottedLineType:I

    return-object p0
.end method

.method public final setEraseColor(ZI)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 0

    .line 894
    iput-boolean p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->eraseVisible:Z

    .line 895
    iput p2, p0, Lcom/amap/api/maps/model/PolylineOptions;->eraseColor:I

    .line 896
    iget-object p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->updateFlags:Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;->eraseUpdate:Z

    return-object p0
.end method

.method public final setEraseTexture(ZLcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 0

    .line 855
    iput-boolean p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->eraseVisible:Z

    .line 856
    iput-object p2, p0, Lcom/amap/api/maps/model/PolylineOptions;->eraseTexture:Lcom/amap/api/maps/model/BitmapDescriptor;

    .line 857
    iget-object p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->updateFlags:Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;->eraseUpdate:Z

    return-object p0
.end method

.method public final setFootPrintGap(F)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 0

    .line 830
    iput p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->footPrintGap:F

    return-object p0
.end method

.method public final setFootPrintTexture(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 1

    .line 805
    iput-object p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->footPrintTexture:Lcom/amap/api/maps/model/BitmapDescriptor;

    .line 806
    iget-object p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->updateFlags:Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;->footPrintBDUpdate:Z

    return-object p0
.end method

.method public final setPoints(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 660
    iget-object v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->points:Ljava/util/List;

    if-eq v0, p1, :cond_0

    .line 662
    :try_start_0
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 663
    iget-object v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->points:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 664
    iget-object p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->updateFlags:Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;->isPointsUpdated:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 666
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    return-void
.end method

.method public final setPolylineShowRange(FF)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 0

    .line 770
    iput p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->shownPolylineRangeBegin:F

    .line 771
    iput p2, p0, Lcom/amap/api/maps/model/PolylineOptions;->shownPolylineRangeEnd:F

    return-object p0
.end method

.method public final setShownRange(FF)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 1

    .line 711
    iput p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->shownRangeBegin:F

    .line 712
    iput p2, p0, Lcom/amap/api/maps/model/PolylineOptions;->shownRangeEnd:F

    const/4 v0, 0x1

    .line 713
    invoke-virtual {p0, v0}, Lcom/amap/api/maps/model/PolylineOptions;->showPolylineRangeEnabled(Z)Lcom/amap/api/maps/model/PolylineOptions;

    .line 714
    invoke-virtual {p0, p1, p2}, Lcom/amap/api/maps/model/PolylineOptions;->setPolylineShowRange(FF)Lcom/amap/api/maps/model/PolylineOptions;

    return-object p0
.end method

.method public final setShownRatio(F)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 1

    .line 694
    iput p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->shownRatio:F

    const/4 v0, 0x0

    .line 695
    invoke-virtual {p0, v0, p1}, Lcom/amap/api/maps/model/PolylineOptions;->setPolylineShowRange(FF)Lcom/amap/api/maps/model/PolylineOptions;

    const/4 p1, 0x1

    .line 696
    invoke-virtual {p0, p1}, Lcom/amap/api/maps/model/PolylineOptions;->showPolylineRangeEnabled(Z)Lcom/amap/api/maps/model/PolylineOptions;

    return-object p0
.end method

.method public final setUseTexture(Z)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 0

    .line 129
    iput-boolean p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->isUseTexture:Z

    return-object p0
.end method

.method public final showPolylineRangeEnabled(Z)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 0

    .line 746
    iput-boolean p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->showPolylineRangeEnable:Z

    return-object p0
.end method

.method public final transparency(F)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 0

    .line 613
    iput p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->transparency:F

    return-object p0
.end method

.method public final useGradient(Z)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 0

    .line 255
    iput-boolean p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->isGradient:Z

    return-object p0
.end method

.method public final visible(Z)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 0

    .line 398
    iput-boolean p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->isVisible:Z

    return-object p0
.end method

.method public final width(F)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 0

    .line 359
    iput p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->width:F

    return-object p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 3

    .line 576
    iget-object v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->points:Ljava/util/List;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 577
    iget v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->width:F

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeFloat(F)V

    .line 578
    iget v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->color:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 579
    iget v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->dottedLineType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 580
    iget v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->zIndex:F

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeFloat(F)V

    .line 581
    iget v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->transparency:F

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeFloat(F)V

    .line 582
    iget-object v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->a:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 583
    iget-object v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->lineCapType:Lcom/amap/api/maps/model/PolylineOptions$LineCapType;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/PolylineOptions$LineCapType;->getTypeValue()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 584
    iget-object v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->lineJoinType:Lcom/amap/api/maps/model/PolylineOptions$LineJoinType;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/PolylineOptions$LineJoinType;->getTypeValue()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v0, 0x5

    new-array v0, v0, [Z

    .line 585
    iget-boolean v1, p0, Lcom/amap/api/maps/model/PolylineOptions;->isVisible:Z

    const/4 v2, 0x0

    aput-boolean v1, v0, v2

    iget-boolean v1, p0, Lcom/amap/api/maps/model/PolylineOptions;->isDottedLine:Z

    const/4 v2, 0x1

    aput-boolean v1, v0, v2

    iget-boolean v1, p0, Lcom/amap/api/maps/model/PolylineOptions;->isGeodesic:Z

    const/4 v2, 0x2

    aput-boolean v1, v0, v2

    iget-boolean v1, p0, Lcom/amap/api/maps/model/PolylineOptions;->isGradient:Z

    const/4 v2, 0x3

    aput-boolean v1, v0, v2

    iget-boolean v1, p0, Lcom/amap/api/maps/model/PolylineOptions;->isAboveMaskLayer:Z

    const/4 v2, 0x4

    aput-boolean v1, v0, v2

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBooleanArray([Z)V

    .line 586
    iget-object v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->customTexture:Lcom/amap/api/maps/model/BitmapDescriptor;

    if-eqz v0, :cond_0

    .line 587
    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 590
    :cond_0
    iget-object p2, p0, Lcom/amap/api/maps/model/PolylineOptions;->customTextureList:Ljava/util/List;

    if-eqz p2, :cond_1

    .line 591
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    .line 594
    :cond_1
    iget-object p2, p0, Lcom/amap/api/maps/model/PolylineOptions;->customIndexs:Ljava/util/List;

    if-eqz p2, :cond_2

    .line 595
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    .line 598
    :cond_2
    iget-object p2, p0, Lcom/amap/api/maps/model/PolylineOptions;->colorValues:Ljava/util/List;

    if-eqz p2, :cond_3

    .line 599
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    .line 602
    :cond_3
    iget p2, p0, Lcom/amap/api/maps/model/PolylineOptions;->shownRatio:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    return-void
.end method

.method public final zIndex(F)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 2

    .line 383
    iget v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->zIndex:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_0

    .line 384
    iget-object v0, p0, Lcom/amap/api/maps/model/PolylineOptions;->updateFlags:Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;->zIndexUpdate:Z

    .line 386
    :cond_0
    iput p1, p0, Lcom/amap/api/maps/model/PolylineOptions;->zIndex:F

    return-object p0
.end method
