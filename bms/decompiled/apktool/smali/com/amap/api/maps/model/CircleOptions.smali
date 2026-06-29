.class public final Lcom/amap/api/maps/model/CircleOptions;
.super Lcom/amap/api/maps/model/BaseOptions;
.source "CircleOptions.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/maps/model/CircleOptions$CircleUpdateFlags;
    }
.end annotation


# static fields
.field public static final CREATOR:Lcom/amap/api/maps/model/CircleOptionsCreator;


# instance fields
.field a:Ljava/lang/String;

.field private dottedLineType:I

.field private fillColor:I

.field private holeOptions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/BaseHoleOptions;",
            ">;"
        }
    .end annotation
.end field

.field private isUsePolylineStroke:Z

.field private isVisible:Z

.field private point:Lcom/amap/api/maps/model/LatLng;

.field private radius:D

.field private strokeColor:I

.field private strokeWidth:F

.field private updateFlags:Lcom/amap/api/maps/model/CircleOptions$CircleUpdateFlags;

.field private zIndex:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    new-instance v0, Lcom/amap/api/maps/model/CircleOptionsCreator;

    invoke-direct {v0}, Lcom/amap/api/maps/model/CircleOptionsCreator;-><init>()V

    sput-object v0, Lcom/amap/api/maps/model/CircleOptions;->CREATOR:Lcom/amap/api/maps/model/CircleOptionsCreator;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 49
    invoke-direct {p0}, Lcom/amap/api/maps/model/BaseOptions;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/maps/model/CircleOptions;->point:Lcom/amap/api/maps/model/LatLng;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/amap/api/maps/model/CircleOptions;->radius:D

    const/high16 v0, 0x41200000    # 10.0f

    iput v0, p0, Lcom/amap/api/maps/model/CircleOptions;->strokeWidth:F

    const/high16 v0, -0x1000000

    iput v0, p0, Lcom/amap/api/maps/model/CircleOptions;->strokeColor:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/amap/api/maps/model/CircleOptions;->fillColor:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/amap/api/maps/model/CircleOptions;->zIndex:F

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/maps/model/CircleOptions;->isVisible:Z

    const/4 v1, -0x1

    iput v1, p0, Lcom/amap/api/maps/model/CircleOptions;->dottedLineType:I

    iput-boolean v0, p0, Lcom/amap/api/maps/model/CircleOptions;->isUsePolylineStroke:Z

    .line 404
    new-instance v0, Lcom/amap/api/maps/model/CircleOptions$CircleUpdateFlags;

    invoke-direct {v0}, Lcom/amap/api/maps/model/CircleOptions$CircleUpdateFlags;-><init>()V

    iput-object v0, p0, Lcom/amap/api/maps/model/CircleOptions;->updateFlags:Lcom/amap/api/maps/model/CircleOptions$CircleUpdateFlags;

    .line 50
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/maps/model/CircleOptions;->holeOptions:Ljava/util/List;

    const-string v0, "CircleOptions"

    .line 51
    iput-object v0, p0, Lcom/amap/api/maps/model/CircleOptions;->type:Ljava/lang/String;

    return-void
.end method

.method private a()V
    .locals 7

    iget-object v0, p0, Lcom/amap/api/maps/model/CircleOptions;->holeOptions:Ljava/util/List;

    if-eqz v0, :cond_3

    .line 354
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/amap/api/maps/model/CircleOptions;->holeOptions:Ljava/util/List;

    const/4 v2, 0x0

    .line 356
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 357
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/maps/model/BaseHoleOptions;

    .line 358
    instance-of v4, v3, Lcom/amap/api/maps/model/PolygonHoleOptions;

    if-eqz v4, :cond_0

    .line 359
    check-cast v3, Lcom/amap/api/maps/model/PolygonHoleOptions;

    .line 361
    invoke-virtual {p0}, Lcom/amap/api/maps/model/CircleOptions;->getRadius()D

    move-result-wide v4

    invoke-virtual {p0}, Lcom/amap/api/maps/model/CircleOptions;->getCenter()Lcom/amap/api/maps/model/LatLng;

    move-result-object v6

    invoke-static {v4, v5, v6, v0, v3}, Lcom/amap/api/col/3sl/dy;->a(DLcom/amap/api/maps/model/LatLng;Ljava/util/List;Lcom/amap/api/maps/model/PolygonHoleOptions;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-static {v0, v3}, Lcom/amap/api/col/3sl/dy;->a(Ljava/util/List;Lcom/amap/api/maps/model/PolygonHoleOptions;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 362
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 364
    :cond_0
    instance-of v4, v3, Lcom/amap/api/maps/model/CircleHoleOptions;

    if-eqz v4, :cond_1

    .line 365
    check-cast v3, Lcom/amap/api/maps/model/CircleHoleOptions;

    .line 367
    invoke-virtual {p0}, Lcom/amap/api/maps/model/CircleOptions;->getRadius()D

    move-result-wide v4

    invoke-virtual {p0}, Lcom/amap/api/maps/model/CircleOptions;->getCenter()Lcom/amap/api/maps/model/LatLng;

    move-result-object v6

    invoke-static {v4, v5, v6, v3}, Lcom/amap/api/col/3sl/dy;->a(DLcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/CircleHoleOptions;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-static {v0, v3}, Lcom/amap/api/col/3sl/dy;->a(Ljava/util/List;Lcom/amap/api/maps/model/CircleHoleOptions;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 368
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lcom/amap/api/maps/model/CircleOptions;->holeOptions:Ljava/util/List;

    .line 372
    invoke-interface {v1}, Ljava/util/List;->clear()V

    iget-object v1, p0, Lcom/amap/api/maps/model/CircleOptions;->holeOptions:Ljava/util/List;

    .line 373
    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iget-object v0, p0, Lcom/amap/api/maps/model/CircleOptions;->updateFlags:Lcom/amap/api/maps/model/CircleOptions$CircleUpdateFlags;

    const/4 v1, 0x1

    .line 374
    iput-boolean v1, v0, Lcom/amap/api/maps/model/CircleOptions$CircleUpdateFlags;->isHoleOptionsUpdated:Z

    :cond_3
    return-void
.end method


# virtual methods
.method public final addHoles(Ljava/lang/Iterable;)Lcom/amap/api/maps/model/CircleOptions;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Lcom/amap/api/maps/model/BaseHoleOptions;",
            ">;)",
            "Lcom/amap/api/maps/model/CircleOptions;"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 279
    :try_start_0
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 280
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 281
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/model/BaseHoleOptions;

    iget-object v1, p0, Lcom/amap/api/maps/model/CircleOptions;->holeOptions:Ljava/util/List;

    .line 282
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 284
    :cond_0
    invoke-direct {p0}, Lcom/amap/api/maps/model/CircleOptions;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 287
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    :goto_1
    return-object p0
.end method

.method public final varargs addHoles([Lcom/amap/api/maps/model/BaseHoleOptions;)Lcom/amap/api/maps/model/CircleOptions;
    .locals 1

    if-eqz p1, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/CircleOptions;->holeOptions:Ljava/util/List;

    .line 260
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 261
    invoke-direct {p0}, Lcom/amap/api/maps/model/CircleOptions;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 264
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_0
    return-object p0
.end method

.method public final center(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/CircleOptions;
    .locals 1

    iput-object p1, p0, Lcom/amap/api/maps/model/CircleOptions;->point:Lcom/amap/api/maps/model/LatLng;

    iget-object p1, p0, Lcom/amap/api/maps/model/CircleOptions;->updateFlags:Lcom/amap/api/maps/model/CircleOptions$CircleUpdateFlags;

    const/4 v0, 0x1

    .line 96
    iput-boolean v0, p1, Lcom/amap/api/maps/model/CircleOptions$CircleUpdateFlags;->isCenterUpdated:Z

    .line 97
    invoke-direct {p0}, Lcom/amap/api/maps/model/CircleOptions;->a()V

    return-object p0
.end method

.method public final clone()Lcom/amap/api/maps/model/CircleOptions;
    .locals 3

    .line 384
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 386
    invoke-virtual {v0}, Ljava/lang/CloneNotSupportedException;->printStackTrace()V

    .line 388
    :goto_0
    new-instance v0, Lcom/amap/api/maps/model/CircleOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/CircleOptions;-><init>()V

    iget-object v1, p0, Lcom/amap/api/maps/model/CircleOptions;->a:Ljava/lang/String;

    iput-object v1, v0, Lcom/amap/api/maps/model/CircleOptions;->a:Ljava/lang/String;

    iget-object v1, p0, Lcom/amap/api/maps/model/CircleOptions;->point:Lcom/amap/api/maps/model/LatLng;

    iput-object v1, v0, Lcom/amap/api/maps/model/CircleOptions;->point:Lcom/amap/api/maps/model/LatLng;

    iget-wide v1, p0, Lcom/amap/api/maps/model/CircleOptions;->radius:D

    iput-wide v1, v0, Lcom/amap/api/maps/model/CircleOptions;->radius:D

    iget v1, p0, Lcom/amap/api/maps/model/CircleOptions;->strokeWidth:F

    iput v1, v0, Lcom/amap/api/maps/model/CircleOptions;->strokeWidth:F

    iget v1, p0, Lcom/amap/api/maps/model/CircleOptions;->strokeColor:I

    iput v1, v0, Lcom/amap/api/maps/model/CircleOptions;->strokeColor:I

    iget v1, p0, Lcom/amap/api/maps/model/CircleOptions;->fillColor:I

    iput v1, v0, Lcom/amap/api/maps/model/CircleOptions;->fillColor:I

    iget v1, p0, Lcom/amap/api/maps/model/CircleOptions;->zIndex:F

    iput v1, v0, Lcom/amap/api/maps/model/CircleOptions;->zIndex:F

    iget-boolean v1, p0, Lcom/amap/api/maps/model/CircleOptions;->isVisible:Z

    iput-boolean v1, v0, Lcom/amap/api/maps/model/CircleOptions;->isVisible:Z

    iget-object v1, p0, Lcom/amap/api/maps/model/CircleOptions;->holeOptions:Ljava/util/List;

    iput-object v1, v0, Lcom/amap/api/maps/model/CircleOptions;->holeOptions:Ljava/util/List;

    iget v1, p0, Lcom/amap/api/maps/model/CircleOptions;->dottedLineType:I

    iput v1, v0, Lcom/amap/api/maps/model/CircleOptions;->dottedLineType:I

    iget-boolean v1, p0, Lcom/amap/api/maps/model/CircleOptions;->isUsePolylineStroke:Z

    iput-boolean v1, v0, Lcom/amap/api/maps/model/CircleOptions;->isUsePolylineStroke:Z

    iget-object v1, p0, Lcom/amap/api/maps/model/CircleOptions;->updateFlags:Lcom/amap/api/maps/model/CircleOptions$CircleUpdateFlags;

    iput-object v1, v0, Lcom/amap/api/maps/model/CircleOptions;->updateFlags:Lcom/amap/api/maps/model/CircleOptions$CircleUpdateFlags;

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
    invoke-virtual {p0}, Lcom/amap/api/maps/model/CircleOptions;->clone()Lcom/amap/api/maps/model/CircleOptions;

    move-result-object v0

    return-object v0
.end method

.method public final describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final fillColor(I)Lcom/amap/api/maps/model/CircleOptions;
    .locals 0

    iput p1, p0, Lcom/amap/api/maps/model/CircleOptions;->fillColor:I

    return-object p0
.end method

.method public final getCenter()Lcom/amap/api/maps/model/LatLng;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/CircleOptions;->point:Lcom/amap/api/maps/model/LatLng;

    return-object v0
.end method

.method public final getFillColor()I
    .locals 1

    iget v0, p0, Lcom/amap/api/maps/model/CircleOptions;->fillColor:I

    return v0
.end method

.method public final getHoleOptions()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/BaseHoleOptions;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/maps/model/CircleOptions;->holeOptions:Ljava/util/List;

    return-object v0
.end method

.method public final getRadius()D
    .locals 2

    iget-wide v0, p0, Lcom/amap/api/maps/model/CircleOptions;->radius:D

    return-wide v0
.end method

.method public final getStrokeColor()I
    .locals 1

    iget v0, p0, Lcom/amap/api/maps/model/CircleOptions;->strokeColor:I

    return v0
.end method

.method public final getStrokeDottedLineType()I
    .locals 1

    iget v0, p0, Lcom/amap/api/maps/model/CircleOptions;->dottedLineType:I

    return v0
.end method

.method public final getStrokeWidth()F
    .locals 1

    iget v0, p0, Lcom/amap/api/maps/model/CircleOptions;->strokeWidth:F

    return v0
.end method

.method protected final bridge synthetic getUpdateFlags()Lcom/amap/api/maps/model/BaseOptions$BaseUpdateFlags;
    .locals 1

    .line 20
    invoke-virtual {p0}, Lcom/amap/api/maps/model/CircleOptions;->getUpdateFlags()Lcom/amap/api/maps/model/CircleOptions$CircleUpdateFlags;

    move-result-object v0

    return-object v0
.end method

.method protected final getUpdateFlags()Lcom/amap/api/maps/model/CircleOptions$CircleUpdateFlags;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/CircleOptions;->updateFlags:Lcom/amap/api/maps/model/CircleOptions$CircleUpdateFlags;

    return-object v0
.end method

.method public final getZIndex()F
    .locals 1

    iget v0, p0, Lcom/amap/api/maps/model/CircleOptions;->zIndex:F

    return v0
.end method

.method public final isUsePolylineStroke()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/maps/model/CircleOptions;->isUsePolylineStroke:Z

    return v0
.end method

.method public final isVisible()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/maps/model/CircleOptions;->isVisible:Z

    return v0
.end method

.method public final radius(D)Lcom/amap/api/maps/model/CircleOptions;
    .locals 0

    iput-wide p1, p0, Lcom/amap/api/maps/model/CircleOptions;->radius:D

    iget-object p1, p0, Lcom/amap/api/maps/model/CircleOptions;->updateFlags:Lcom/amap/api/maps/model/CircleOptions$CircleUpdateFlags;

    const/4 p2, 0x1

    .line 111
    iput-boolean p2, p1, Lcom/amap/api/maps/model/CircleOptions$CircleUpdateFlags;->isRadiusUpdated:Z

    .line 112
    invoke-direct {p0}, Lcom/amap/api/maps/model/CircleOptions;->a()V

    return-object p0
.end method

.method public final resetUpdateFlags()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/CircleOptions;->updateFlags:Lcom/amap/api/maps/model/CircleOptions$CircleUpdateFlags;

    .line 412
    invoke-virtual {v0}, Lcom/amap/api/maps/model/CircleOptions$CircleUpdateFlags;->reset()V

    return-void
.end method

.method public final setStrokeDottedLineType(I)Lcom/amap/api/maps/model/CircleOptions;
    .locals 0

    iput p1, p0, Lcom/amap/api/maps/model/CircleOptions;->dottedLineType:I

    return-object p0
.end method

.method public final strokeColor(I)Lcom/amap/api/maps/model/CircleOptions;
    .locals 0

    iput p1, p0, Lcom/amap/api/maps/model/CircleOptions;->strokeColor:I

    return-object p0
.end method

.method public final strokeWidth(F)Lcom/amap/api/maps/model/CircleOptions;
    .locals 0

    iput p1, p0, Lcom/amap/api/maps/model/CircleOptions;->strokeWidth:F

    return-object p0
.end method

.method public final usePolylineStroke(Z)Lcom/amap/api/maps/model/CircleOptions;
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/maps/model/CircleOptions;->isUsePolylineStroke:Z

    return-object p0
.end method

.method public final visible(Z)Lcom/amap/api/maps/model/CircleOptions;
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/maps/model/CircleOptions;->isVisible:Z

    return-object p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 4

    .line 61
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    iget-object v0, p0, Lcom/amap/api/maps/model/CircleOptions;->point:Lcom/amap/api/maps/model/LatLng;

    if-eqz v0, :cond_0

    const-string v1, "lat"

    .line 63
    iget-wide v2, v0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    invoke-virtual {p2, v1, v2, v3}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    iget-object v0, p0, Lcom/amap/api/maps/model/CircleOptions;->point:Lcom/amap/api/maps/model/LatLng;

    .line 64
    iget-wide v0, v0, Lcom/amap/api/maps/model/LatLng;->longitude:D

    const-string v2, "lng"

    invoke-virtual {p2, v2, v0, v1}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    .line 66
    :cond_0
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    iget-wide v0, p0, Lcom/amap/api/maps/model/CircleOptions;->radius:D

    .line 67
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    iget p2, p0, Lcom/amap/api/maps/model/CircleOptions;->strokeWidth:F

    .line 68
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    iget p2, p0, Lcom/amap/api/maps/model/CircleOptions;->strokeColor:I

    .line 69
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Lcom/amap/api/maps/model/CircleOptions;->fillColor:I

    .line 70
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Lcom/amap/api/maps/model/CircleOptions;->zIndex:F

    .line 71
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    iget-boolean p2, p0, Lcom/amap/api/maps/model/CircleOptions;->isVisible:Z

    int-to-byte p2, p2

    .line 72
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    iget-object p2, p0, Lcom/amap/api/maps/model/CircleOptions;->a:Ljava/lang/String;

    .line 73
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/amap/api/maps/model/CircleOptions;->holeOptions:Ljava/util/List;

    .line 74
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    iget p2, p0, Lcom/amap/api/maps/model/CircleOptions;->dottedLineType:I

    .line 75
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-boolean p2, p0, Lcom/amap/api/maps/model/CircleOptions;->isUsePolylineStroke:Z

    int-to-byte p2, p2

    .line 76
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    return-void
.end method

.method public final zIndex(F)Lcom/amap/api/maps/model/CircleOptions;
    .locals 2

    iget v0, p0, Lcom/amap/api/maps/model/CircleOptions;->zIndex:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/maps/model/CircleOptions;->updateFlags:Lcom/amap/api/maps/model/CircleOptions$CircleUpdateFlags;

    const/4 v1, 0x1

    .line 161
    iput-boolean v1, v0, Lcom/amap/api/maps/model/CircleOptions$CircleUpdateFlags;->zIndexUpdate:Z

    :cond_0
    iput p1, p0, Lcom/amap/api/maps/model/CircleOptions;->zIndex:F

    return-object p0
.end method
