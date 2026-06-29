.class public final Lcom/amap/api/maps/model/ArcOptions;
.super Lcom/amap/api/maps/model/BaseOptions;
.source "ArcOptions.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Ljava/lang/Cloneable;


# static fields
.field public static final CREATOR:Lcom/amap/api/maps/model/ArcOptionsCreator;


# instance fields
.field a:Ljava/lang/String;

.field private endpoint:Lcom/amap/api/maps/model/LatLng;

.field private isVisible:Z

.field private passedpoint:Lcom/amap/api/maps/model/LatLng;

.field private startpoint:Lcom/amap/api/maps/model/LatLng;

.field private strokeColor:I

.field private strokeWidth:F

.field private zIndex:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    new-instance v0, Lcom/amap/api/maps/model/ArcOptionsCreator;

    invoke-direct {v0}, Lcom/amap/api/maps/model/ArcOptionsCreator;-><init>()V

    sput-object v0, Lcom/amap/api/maps/model/ArcOptions;->CREATOR:Lcom/amap/api/maps/model/ArcOptionsCreator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Lcom/amap/api/maps/model/BaseOptions;-><init>()V

    const/high16 v0, 0x41200000    # 10.0f

    .line 26
    iput v0, p0, Lcom/amap/api/maps/model/ArcOptions;->strokeWidth:F

    const/high16 v0, -0x1000000

    .line 27
    iput v0, p0, Lcom/amap/api/maps/model/ArcOptions;->strokeColor:I

    const/4 v0, 0x0

    .line 28
    iput v0, p0, Lcom/amap/api/maps/model/ArcOptions;->zIndex:F

    const/4 v0, 0x1

    .line 29
    iput-boolean v0, p0, Lcom/amap/api/maps/model/ArcOptions;->isVisible:Z

    const-string v0, "ArcOptions"

    .line 32
    iput-object v0, p0, Lcom/amap/api/maps/model/ArcOptions;->type:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final clone()Lcom/amap/api/maps/model/ArcOptions;
    .locals 2

    .line 210
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 212
    invoke-virtual {v0}, Ljava/lang/CloneNotSupportedException;->printStackTrace()V

    .line 214
    :goto_0
    new-instance v0, Lcom/amap/api/maps/model/ArcOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/ArcOptions;-><init>()V

    .line 215
    iget-object v1, p0, Lcom/amap/api/maps/model/ArcOptions;->a:Ljava/lang/String;

    iput-object v1, v0, Lcom/amap/api/maps/model/ArcOptions;->a:Ljava/lang/String;

    .line 216
    iget-object v1, p0, Lcom/amap/api/maps/model/ArcOptions;->startpoint:Lcom/amap/api/maps/model/LatLng;

    iput-object v1, v0, Lcom/amap/api/maps/model/ArcOptions;->startpoint:Lcom/amap/api/maps/model/LatLng;

    .line 217
    iget-object v1, p0, Lcom/amap/api/maps/model/ArcOptions;->passedpoint:Lcom/amap/api/maps/model/LatLng;

    iput-object v1, v0, Lcom/amap/api/maps/model/ArcOptions;->passedpoint:Lcom/amap/api/maps/model/LatLng;

    .line 218
    iget-object v1, p0, Lcom/amap/api/maps/model/ArcOptions;->endpoint:Lcom/amap/api/maps/model/LatLng;

    iput-object v1, v0, Lcom/amap/api/maps/model/ArcOptions;->endpoint:Lcom/amap/api/maps/model/LatLng;

    .line 219
    iget v1, p0, Lcom/amap/api/maps/model/ArcOptions;->strokeWidth:F

    iput v1, v0, Lcom/amap/api/maps/model/ArcOptions;->strokeWidth:F

    .line 220
    iget v1, p0, Lcom/amap/api/maps/model/ArcOptions;->strokeColor:I

    iput v1, v0, Lcom/amap/api/maps/model/ArcOptions;->strokeColor:I

    .line 221
    iget v1, p0, Lcom/amap/api/maps/model/ArcOptions;->zIndex:F

    iput v1, v0, Lcom/amap/api/maps/model/ArcOptions;->zIndex:F

    .line 222
    iget-boolean v1, p0, Lcom/amap/api/maps/model/ArcOptions;->isVisible:Z

    iput-boolean v1, v0, Lcom/amap/api/maps/model/ArcOptions;->isVisible:Z

    return-object v0
.end method

.method public final bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 16
    invoke-virtual {p0}, Lcom/amap/api/maps/model/ArcOptions;->clone()Lcom/amap/api/maps/model/ArcOptions;

    move-result-object v0

    return-object v0
.end method

.method public final describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final getEnd()Lcom/amap/api/maps/model/LatLng;
    .locals 1

    .line 201
    iget-object v0, p0, Lcom/amap/api/maps/model/ArcOptions;->endpoint:Lcom/amap/api/maps/model/LatLng;

    return-object v0
.end method

.method public final getPassed()Lcom/amap/api/maps/model/LatLng;
    .locals 1

    .line 191
    iget-object v0, p0, Lcom/amap/api/maps/model/ArcOptions;->passedpoint:Lcom/amap/api/maps/model/LatLng;

    return-object v0
.end method

.method public final getStart()Lcom/amap/api/maps/model/LatLng;
    .locals 1

    .line 181
    iget-object v0, p0, Lcom/amap/api/maps/model/ArcOptions;->startpoint:Lcom/amap/api/maps/model/LatLng;

    return-object v0
.end method

.method public final getStrokeColor()I
    .locals 1

    .line 151
    iget v0, p0, Lcom/amap/api/maps/model/ArcOptions;->strokeColor:I

    return v0
.end method

.method public final getStrokeWidth()F
    .locals 1

    .line 141
    iget v0, p0, Lcom/amap/api/maps/model/ArcOptions;->strokeWidth:F

    return v0
.end method

.method public final getZIndex()F
    .locals 1

    .line 161
    iget v0, p0, Lcom/amap/api/maps/model/ArcOptions;->zIndex:F

    return v0
.end method

.method public final isVisible()Z
    .locals 1

    .line 171
    iget-boolean v0, p0, Lcom/amap/api/maps/model/ArcOptions;->isVisible:Z

    return v0
.end method

.method public final point(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/ArcOptions;
    .locals 0

    .line 79
    iput-object p1, p0, Lcom/amap/api/maps/model/ArcOptions;->startpoint:Lcom/amap/api/maps/model/LatLng;

    .line 80
    iput-object p2, p0, Lcom/amap/api/maps/model/ArcOptions;->passedpoint:Lcom/amap/api/maps/model/LatLng;

    .line 81
    iput-object p3, p0, Lcom/amap/api/maps/model/ArcOptions;->endpoint:Lcom/amap/api/maps/model/LatLng;

    return-object p0
.end method

.method public final strokeColor(I)Lcom/amap/api/maps/model/ArcOptions;
    .locals 0

    .line 105
    iput p1, p0, Lcom/amap/api/maps/model/ArcOptions;->strokeColor:I

    return-object p0
.end method

.method public final strokeWidth(F)Lcom/amap/api/maps/model/ArcOptions;
    .locals 0

    .line 93
    iput p1, p0, Lcom/amap/api/maps/model/ArcOptions;->strokeWidth:F

    return-object p0
.end method

.method public final visible(Z)Lcom/amap/api/maps/model/ArcOptions;
    .locals 0

    .line 129
    iput-boolean p1, p0, Lcom/amap/api/maps/model/ArcOptions;->isVisible:Z

    return-object p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 3

    .line 38
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    .line 39
    iget-object v0, p0, Lcom/amap/api/maps/model/ArcOptions;->startpoint:Lcom/amap/api/maps/model/LatLng;

    if-eqz v0, :cond_0

    .line 40
    iget-wide v0, v0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    const-string v2, "startlat"

    invoke-virtual {p2, v2, v0, v1}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    .line 41
    iget-object v0, p0, Lcom/amap/api/maps/model/ArcOptions;->startpoint:Lcom/amap/api/maps/model/LatLng;

    iget-wide v0, v0, Lcom/amap/api/maps/model/LatLng;->longitude:D

    const-string v2, "startlng"

    invoke-virtual {p2, v2, v0, v1}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    .line 43
    :cond_0
    iget-object v0, p0, Lcom/amap/api/maps/model/ArcOptions;->passedpoint:Lcom/amap/api/maps/model/LatLng;

    if-eqz v0, :cond_1

    .line 44
    iget-wide v0, v0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    const-string v2, "passedlat"

    invoke-virtual {p2, v2, v0, v1}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    .line 45
    iget-object v0, p0, Lcom/amap/api/maps/model/ArcOptions;->passedpoint:Lcom/amap/api/maps/model/LatLng;

    iget-wide v0, v0, Lcom/amap/api/maps/model/LatLng;->longitude:D

    const-string v2, "passedlng"

    invoke-virtual {p2, v2, v0, v1}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    .line 47
    :cond_1
    iget-object v0, p0, Lcom/amap/api/maps/model/ArcOptions;->endpoint:Lcom/amap/api/maps/model/LatLng;

    if-eqz v0, :cond_2

    .line 48
    iget-wide v0, v0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    const-string v2, "endlat"

    invoke-virtual {p2, v2, v0, v1}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    .line 49
    iget-object v0, p0, Lcom/amap/api/maps/model/ArcOptions;->endpoint:Lcom/amap/api/maps/model/LatLng;

    iget-wide v0, v0, Lcom/amap/api/maps/model/LatLng;->longitude:D

    const-string v2, "endlng"

    invoke-virtual {p2, v2, v0, v1}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    .line 51
    :cond_2
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    .line 52
    iget p2, p0, Lcom/amap/api/maps/model/ArcOptions;->strokeWidth:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 53
    iget p2, p0, Lcom/amap/api/maps/model/ArcOptions;->strokeColor:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 54
    iget p2, p0, Lcom/amap/api/maps/model/ArcOptions;->zIndex:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 55
    iget-boolean p2, p0, Lcom/amap/api/maps/model/ArcOptions;->isVisible:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 56
    iget-object p2, p0, Lcom/amap/api/maps/model/ArcOptions;->a:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method

.method public final zIndex(F)Lcom/amap/api/maps/model/ArcOptions;
    .locals 0

    .line 117
    iput p1, p0, Lcom/amap/api/maps/model/ArcOptions;->zIndex:F

    return-object p0
.end method
