.class public final Lcom/amap/api/maps/model/NavigateArrowOptions;
.super Lcom/amap/api/maps/model/BaseOptions;
.source "NavigateArrowOptions.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Ljava/lang/Cloneable;


# static fields
.field public static final CREATOR:Lcom/amap/api/maps/model/NavigateArrowOptionsCreator;


# instance fields
.field a:Ljava/lang/String;

.field private arrowLineInnerResId:I

.field private arrowLineOuterResId:I

.field private arrowLineShadowResId:I

.field private is3DModel:Z

.field private isVisible:Z

.field private final points:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;"
        }
    .end annotation
.end field

.field private sideColor:I

.field private topColor:I

.field private width:F

.field private zIndex:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    new-instance v0, Lcom/amap/api/maps/model/NavigateArrowOptionsCreator;

    invoke-direct {v0}, Lcom/amap/api/maps/model/NavigateArrowOptionsCreator;-><init>()V

    sput-object v0, Lcom/amap/api/maps/model/NavigateArrowOptions;->CREATOR:Lcom/amap/api/maps/model/NavigateArrowOptionsCreator;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 42
    invoke-direct {p0}, Lcom/amap/api/maps/model/BaseOptions;-><init>()V

    const/high16 v0, 0x41200000    # 10.0f

    iput v0, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->width:F

    const/16 v0, 0xeb

    const/16 v1, 0xcc

    const/16 v2, 0xdd

    const/16 v3, 0x57

    .line 28
    invoke-static {v2, v3, v0, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    iput v0, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->topColor:I

    const/16 v0, 0xac

    const/16 v1, 0x92

    const/16 v2, 0xaa

    const/4 v3, 0x0

    .line 29
    invoke-static {v2, v3, v0, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    iput v0, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->sideColor:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->zIndex:F

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->isVisible:Z

    iput-boolean v3, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->is3DModel:Z

    const/16 v0, 0x6f

    iput v0, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->arrowLineInnerResId:I

    const/16 v0, 0xde

    iput v0, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->arrowLineOuterResId:I

    const/16 v0, 0x14d

    iput v0, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->arrowLineShadowResId:I

    .line 43
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->points:Ljava/util/List;

    const-string v0, "NavigateArrowOptions"

    .line 44
    iput-object v0, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->type:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final add(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/NavigateArrowOptions;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->points:Ljava/util/List;

    .line 55
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public final varargs add([Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/NavigateArrowOptions;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->points:Ljava/util/List;

    .line 66
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public final addAll(Ljava/lang/Iterable;)Lcom/amap/api/maps/model/NavigateArrowOptions;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;)",
            "Lcom/amap/api/maps/model/NavigateArrowOptions;"
        }
    .end annotation

    .line 77
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 78
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 79
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/model/LatLng;

    iget-object v1, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->points:Ljava/util/List;

    .line 80
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public final clone()Lcom/amap/api/maps/model/NavigateArrowOptions;
    .locals 3

    .line 277
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 279
    invoke-virtual {v0}, Ljava/lang/CloneNotSupportedException;->printStackTrace()V

    .line 281
    :goto_0
    new-instance v0, Lcom/amap/api/maps/model/NavigateArrowOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/NavigateArrowOptions;-><init>()V

    iget-object v1, v0, Lcom/amap/api/maps/model/NavigateArrowOptions;->points:Ljava/util/List;

    iget-object v2, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->points:Ljava/util/List;

    .line 282
    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iget v1, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->width:F

    iput v1, v0, Lcom/amap/api/maps/model/NavigateArrowOptions;->width:F

    iget v1, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->topColor:I

    iput v1, v0, Lcom/amap/api/maps/model/NavigateArrowOptions;->topColor:I

    iget v1, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->sideColor:I

    iput v1, v0, Lcom/amap/api/maps/model/NavigateArrowOptions;->sideColor:I

    iget v1, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->zIndex:F

    iput v1, v0, Lcom/amap/api/maps/model/NavigateArrowOptions;->zIndex:F

    iget-boolean v1, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->isVisible:Z

    iput-boolean v1, v0, Lcom/amap/api/maps/model/NavigateArrowOptions;->isVisible:Z

    iget-boolean v1, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->is3DModel:Z

    iput-boolean v1, v0, Lcom/amap/api/maps/model/NavigateArrowOptions;->is3DModel:Z

    iget-object v1, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->a:Ljava/lang/String;

    iput-object v1, v0, Lcom/amap/api/maps/model/NavigateArrowOptions;->a:Ljava/lang/String;

    iget v1, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->arrowLineInnerResId:I

    iput v1, v0, Lcom/amap/api/maps/model/NavigateArrowOptions;->arrowLineInnerResId:I

    iget v1, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->arrowLineOuterResId:I

    iput v1, v0, Lcom/amap/api/maps/model/NavigateArrowOptions;->arrowLineOuterResId:I

    iget v1, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->arrowLineShadowResId:I

    iput v1, v0, Lcom/amap/api/maps/model/NavigateArrowOptions;->arrowLineShadowResId:I

    return-object v0
.end method

.method public final bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 20
    invoke-virtual {p0}, Lcom/amap/api/maps/model/NavigateArrowOptions;->clone()Lcom/amap/api/maps/model/NavigateArrowOptions;

    move-result-object v0

    return-object v0
.end method

.method public final describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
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

    iget-object v0, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->points:Ljava/util/List;

    return-object v0
.end method

.method public final getSideColor()I
    .locals 1

    iget v0, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->sideColor:I

    return v0
.end method

.method public final getTopColor()I
    .locals 1

    iget v0, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->topColor:I

    return v0
.end method

.method public final getWidth()F
    .locals 1

    iget v0, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->width:F

    return v0
.end method

.method public final getZIndex()F
    .locals 1

    iget v0, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->zIndex:F

    return v0
.end method

.method public final is3DModel()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->is3DModel:Z

    return v0
.end method

.method public final isVisible()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->isVisible:Z

    return v0
.end method

.method public final set3DModel(Z)Lcom/amap/api/maps/model/NavigateArrowOptions;
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->is3DModel:Z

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

    iget-object v0, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->points:Ljava/util/List;

    if-eq v0, p1, :cond_0

    .line 262
    :try_start_0
    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->points:Ljava/util/List;

    .line 263
    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 266
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    return-void
.end method

.method public final sideColor(I)Lcom/amap/api/maps/model/NavigateArrowOptions;
    .locals 0

    iput p1, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->sideColor:I

    return-object p0
.end method

.method public final topColor(I)Lcom/amap/api/maps/model/NavigateArrowOptions;
    .locals 0

    iput p1, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->topColor:I

    return-object p0
.end method

.method public final visible(Z)Lcom/amap/api/maps/model/NavigateArrowOptions;
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->isVisible:Z

    return-object p0
.end method

.method public final width(F)Lcom/amap/api/maps/model/NavigateArrowOptions;
    .locals 0

    iput p1, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->width:F

    return-object p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    iget-object p2, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->points:Ljava/util/List;

    .line 241
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    iget p2, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->width:F

    .line 242
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    iget p2, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->topColor:I

    .line 243
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->sideColor:I

    .line 244
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->zIndex:F

    .line 245
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    iget-boolean p2, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->isVisible:Z

    int-to-byte p2, p2

    .line 246
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    iget-object p2, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->a:Ljava/lang/String;

    .line 247
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-boolean p2, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->is3DModel:Z

    int-to-byte p2, p2

    .line 248
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    return-void
.end method

.method public final zIndex(F)Lcom/amap/api/maps/model/NavigateArrowOptions;
    .locals 0

    iput p1, p0, Lcom/amap/api/maps/model/NavigateArrowOptions;->zIndex:F

    return-object p0
.end method
