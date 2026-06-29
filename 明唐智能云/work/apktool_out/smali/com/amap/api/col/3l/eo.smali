.class public final Lcom/amap/api/col/3l/eo;
.super Lcom/amap/api/maps/model/BaseOptions;
.source "ContourLineOptions.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/amap/api/col/3l/eo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private a:F

.field private b:F

.field private c:F

.field private d:F

.field private e:F

.field private f:Z

.field private g:I

.field private h:D

.field private i:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/col/3l/en;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 195
    new-instance v0, Lcom/amap/api/col/3l/eo$1;

    invoke-direct {v0}, Lcom/amap/api/col/3l/eo$1;-><init>()V

    sput-object v0, Lcom/amap/api/col/3l/eo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 27
    invoke-direct {p0}, Lcom/amap/api/maps/model/BaseOptions;-><init>()V

    const/high16 v0, 0x40400000    # 3.0f

    .line 16
    iput v0, p0, Lcom/amap/api/col/3l/eo;->a:F

    const/high16 v0, 0x41a00000    # 20.0f

    .line 17
    iput v0, p0, Lcom/amap/api/col/3l/eo;->b:F

    const/4 v0, 0x1

    .line 18
    iput v0, p0, Lcom/amap/api/col/3l/eo;->c:F

    const v0, 0x7f7fffff    # Float.MAX_VALUE

    .line 19
    iput v0, p0, Lcom/amap/api/col/3l/eo;->d:F

    const/high16 v0, 0x43480000    # 200.0f

    .line 20
    iput v0, p0, Lcom/amap/api/col/3l/eo;->e:F

    const/4 v0, 0x1

    .line 21
    iput-boolean v0, p0, Lcom/amap/api/col/3l/eo;->f:Z

    const v0, -0x333334

    .line 22
    iput v0, p0, Lcom/amap/api/col/3l/eo;->g:I

    const-wide/high16 v0, 0x4008000000000000L    # 3.0

    .line 23
    iput-wide v0, p0, Lcom/amap/api/col/3l/eo;->h:D

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/eo;->i:Ljava/util/List;

    const-string v0, "ContourLineOptions"

    .line 28
    iput-object v0, p0, Lcom/amap/api/col/3l/eo;->type:Ljava/lang/String;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 3

    .line 180
    invoke-direct {p0}, Lcom/amap/api/maps/model/BaseOptions;-><init>()V

    const/high16 v0, 0x40400000    # 3.0f

    .line 16
    iput v0, p0, Lcom/amap/api/col/3l/eo;->a:F

    const/high16 v0, 0x41a00000    # 20.0f

    .line 17
    iput v0, p0, Lcom/amap/api/col/3l/eo;->b:F

    const/4 v0, 0x1

    .line 18
    iput v0, p0, Lcom/amap/api/col/3l/eo;->c:F

    const v0, 0x7f7fffff    # Float.MAX_VALUE

    .line 19
    iput v0, p0, Lcom/amap/api/col/3l/eo;->d:F

    const/high16 v0, 0x43480000    # 200.0f

    .line 20
    iput v0, p0, Lcom/amap/api/col/3l/eo;->e:F

    const/4 v0, 0x1

    .line 21
    iput-boolean v0, p0, Lcom/amap/api/col/3l/eo;->f:Z

    const v1, -0x333334

    .line 22
    iput v1, p0, Lcom/amap/api/col/3l/eo;->g:I

    const-wide/high16 v1, 0x4008000000000000L    # 3.0

    .line 23
    iput-wide v1, p0, Lcom/amap/api/col/3l/eo;->h:D

    .line 25
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3l/eo;->i:Ljava/util/List;

    .line 181
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v1

    iput v1, p0, Lcom/amap/api/col/3l/eo;->a:F

    .line 182
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v1

    iput v1, p0, Lcom/amap/api/col/3l/eo;->b:F

    .line 183
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v1

    iput v1, p0, Lcom/amap/api/col/3l/eo;->c:F

    .line 184
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v1

    iput v1, p0, Lcom/amap/api/col/3l/eo;->d:F

    .line 185
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v1

    iput v1, p0, Lcom/amap/api/col/3l/eo;->e:F

    new-array v0, v0, [Z

    .line 187
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readBooleanArray([Z)V

    const/4 v1, 0x0

    .line 188
    aget-boolean v0, v0, v1

    iput-boolean v0, p0, Lcom/amap/api/col/3l/eo;->f:Z

    .line 189
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/amap/api/col/3l/eo;->g:I

    .line 190
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    iput-wide v0, p0, Lcom/amap/api/col/3l/eo;->h:D

    .line 191
    const-class v0, Lcom/amap/api/col/3l/en;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readArrayList(Ljava/lang/ClassLoader;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/eo;->i:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 214
    iget p2, p0, Lcom/amap/api/col/3l/eo;->a:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 215
    iget p2, p0, Lcom/amap/api/col/3l/eo;->b:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 216
    iget p2, p0, Lcom/amap/api/col/3l/eo;->c:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 217
    iget p2, p0, Lcom/amap/api/col/3l/eo;->d:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 218
    iget p2, p0, Lcom/amap/api/col/3l/eo;->e:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    const/4 p2, 0x1

    new-array p2, p2, [Z

    .line 219
    iget-boolean v0, p0, Lcom/amap/api/col/3l/eo;->f:Z

    const/4 v1, 0x0

    aput-boolean v0, p2, v1

    .line 220
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBooleanArray([Z)V

    .line 221
    iget p2, p0, Lcom/amap/api/col/3l/eo;->g:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 222
    iget-wide v0, p0, Lcom/amap/api/col/3l/eo;->h:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 223
    iget-object p2, p0, Lcom/amap/api/col/3l/eo;->i:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    return-void
.end method
