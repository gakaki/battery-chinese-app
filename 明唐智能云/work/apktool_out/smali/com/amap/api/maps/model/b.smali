.class final Lcom/amap/api/maps/model/b;
.super Ljava/lang/Object;
.source "TileCreator.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/amap/api/maps/model/Tile;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Landroid/os/Parcel;)Lcom/amap/api/maps/model/Tile;
    .locals 7

    .line 20
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 21
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 22
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 23
    invoke-virtual {p0}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v4

    .line 24
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result p0

    .line 25
    new-instance v6, Lcom/amap/api/maps/model/Tile;

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    const/4 v5, 0x0

    :goto_0
    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/amap/api/maps/model/Tile;-><init>(III[BZ)V

    return-object v6
.end method

.method private static a(I)[Lcom/amap/api/maps/model/Tile;
    .locals 0

    .line 35
    new-array p0, p0, [Lcom/amap/api/maps/model/Tile;

    return-object p0
.end method


# virtual methods
.method public final synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 9
    invoke-static {p1}, Lcom/amap/api/maps/model/b;->a(Landroid/os/Parcel;)Lcom/amap/api/maps/model/Tile;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 9
    invoke-static {p1}, Lcom/amap/api/maps/model/b;->a(I)[Lcom/amap/api/maps/model/Tile;

    move-result-object p1

    return-object p1
.end method
