.class public final Lcom/amap/api/maps/model/Tile;
.super Ljava/lang/Object;
.source "Tile.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Lcom/amap/api/maps/model/b;

.field private static final M_POOL:Lcom/autonavi/ae/gmap/maploader/Pools$SynchronizedPool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/autonavi/ae/gmap/maploader/Pools$SynchronizedPool<",
            "Lcom/amap/api/maps/model/Tile;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private bitmapDescriptor:Lcom/amap/api/maps/model/BitmapDescriptor;

.field public final data:[B

.field public final height:I

.field private final isBitmap:Z

.field private final mVersionCode:I

.field public final width:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 21
    new-instance v0, Lcom/amap/api/maps/model/b;

    invoke-direct {v0}, Lcom/amap/api/maps/model/b;-><init>()V

    sput-object v0, Lcom/amap/api/maps/model/Tile;->CREATOR:Lcom/amap/api/maps/model/b;

    .line 54
    new-instance v0, Lcom/autonavi/ae/gmap/maploader/Pools$SynchronizedPool;

    const/16 v1, 0x12

    invoke-direct {v0, v1}, Lcom/autonavi/ae/gmap/maploader/Pools$SynchronizedPool;-><init>(I)V

    sput-object v0, Lcom/amap/api/maps/model/Tile;->M_POOL:Lcom/autonavi/ae/gmap/maploader/Pools$SynchronizedPool;

    return-void
.end method

.method constructor <init>(III[BZ)V
    .locals 0

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput p1, p0, Lcom/amap/api/maps/model/Tile;->mVersionCode:I

    .line 68
    iput p2, p0, Lcom/amap/api/maps/model/Tile;->width:I

    .line 69
    iput p3, p0, Lcom/amap/api/maps/model/Tile;->height:I

    .line 70
    iput-object p4, p0, Lcom/amap/api/maps/model/Tile;->data:[B

    if-eqz p4, :cond_0

    const/4 p1, 0x0

    .line 74
    :try_start_0
    array-length p2, p4

    invoke-static {p4, p1, p2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 75
    invoke-static {p1}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromBitmap(Landroid/graphics/Bitmap;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p2

    iput-object p2, p0, Lcom/amap/api/maps/model/Tile;->bitmapDescriptor:Lcom/amap/api/maps/model/BitmapDescriptor;

    .line 76
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 79
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 81
    :cond_0
    :goto_0
    iput-boolean p5, p0, Lcom/amap/api/maps/model/Tile;->isBitmap:Z

    return-void
.end method

.method public constructor <init>(II[B)V
    .locals 6

    const/4 v1, 0x1

    const/4 v5, 0x1

    move-object v0, p0

    move v2, p1

    move v3, p2

    move-object v4, p3

    .line 94
    invoke-direct/range {v0 .. v5}, Lcom/amap/api/maps/model/Tile;-><init>(III[BZ)V

    return-void
.end method

.method public constructor <init>(II[BZ)V
    .locals 6

    const/4 v1, 0x1

    move-object v0, p0

    move v2, p1

    move v3, p2

    move-object v4, p3

    move v5, p4

    .line 108
    invoke-direct/range {v0 .. v5}, Lcom/amap/api/maps/model/Tile;-><init>(III[BZ)V

    return-void
.end method

.method public static obtain(II[B)Lcom/amap/api/maps/model/Tile;
    .locals 1

    .line 57
    sget-object v0, Lcom/amap/api/maps/model/Tile;->M_POOL:Lcom/autonavi/ae/gmap/maploader/Pools$SynchronizedPool;

    invoke-virtual {v0}, Lcom/autonavi/ae/gmap/maploader/Pools$SynchronizedPool;->acquire()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/model/Tile;

    if-eqz v0, :cond_0

    return-object v0

    .line 58
    :cond_0
    new-instance v0, Lcom/amap/api/maps/model/Tile;

    invoke-direct {v0, p0, p1, p2}, Lcom/amap/api/maps/model/Tile;-><init>(II[B)V

    return-object v0
.end method


# virtual methods
.method public final describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final recycle()V
    .locals 1

    .line 63
    sget-object v0, Lcom/amap/api/maps/model/Tile;->M_POOL:Lcom/autonavi/ae/gmap/maploader/Pools$SynchronizedPool;

    invoke-virtual {v0, p0}, Lcom/autonavi/ae/gmap/maploader/Pools$SynchronizedPool;->release(Ljava/lang/Object;)Z

    return-void
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 127
    iget p2, p0, Lcom/amap/api/maps/model/Tile;->mVersionCode:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 128
    iget p2, p0, Lcom/amap/api/maps/model/Tile;->width:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 129
    iget p2, p0, Lcom/amap/api/maps/model/Tile;->height:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 130
    iget-object p2, p0, Lcom/amap/api/maps/model/Tile;->data:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 131
    iget-boolean p2, p0, Lcom/amap/api/maps/model/Tile;->isBitmap:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
