.class public final Lcom/amap/api/col/3sl/ep;
.super Lcom/amap/api/maps/model/BaseOptions;
.source "ContourLineOptions.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/amap/api/col/3sl/ep;",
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
            "Lcom/amap/api/col/3sl/eo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 195
    new-instance v0, Lcom/amap/api/col/3sl/ep$1;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/ep$1;-><init>()V

    sput-object v0, Lcom/amap/api/col/3sl/ep;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 27
    invoke-direct {p0}, Lcom/amap/api/maps/model/BaseOptions;-><init>()V

    const/high16 v0, 0x40400000    # 3.0f

    iput v0, p0, Lcom/amap/api/col/3sl/ep;->a:F

    const/high16 v0, 0x41a00000    # 20.0f

    iput v0, p0, Lcom/amap/api/col/3sl/ep;->b:F

    const/4 v0, 0x1

    iput v0, p0, Lcom/amap/api/col/3sl/ep;->c:F

    const v0, 0x7f7fffff    # Float.MAX_VALUE

    iput v0, p0, Lcom/amap/api/col/3sl/ep;->d:F

    const/high16 v0, 0x43480000    # 200.0f

    iput v0, p0, Lcom/amap/api/col/3sl/ep;->e:F

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/ep;->f:Z

    const v0, -0x333334

    iput v0, p0, Lcom/amap/api/col/3sl/ep;->g:I

    const-wide/high16 v0, 0x4008000000000000L    # 3.0

    iput-wide v0, p0, Lcom/amap/api/col/3sl/ep;->h:D

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ep;->i:Ljava/util/List;

    const-string v0, "ContourLineOptions"

    .line 28
    iput-object v0, p0, Lcom/amap/api/col/3sl/ep;->type:Ljava/lang/String;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 3

    .line 180
    invoke-direct {p0}, Lcom/amap/api/maps/model/BaseOptions;-><init>()V

    const/high16 v0, 0x40400000    # 3.0f

    iput v0, p0, Lcom/amap/api/col/3sl/ep;->a:F

    const/high16 v0, 0x41a00000    # 20.0f

    iput v0, p0, Lcom/amap/api/col/3sl/ep;->b:F

    const/4 v0, 0x1

    iput v0, p0, Lcom/amap/api/col/3sl/ep;->c:F

    const v0, 0x7f7fffff    # Float.MAX_VALUE

    iput v0, p0, Lcom/amap/api/col/3sl/ep;->d:F

    const/high16 v0, 0x43480000    # 200.0f

    iput v0, p0, Lcom/amap/api/col/3sl/ep;->e:F

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/ep;->f:Z

    const v1, -0x333334

    iput v1, p0, Lcom/amap/api/col/3sl/ep;->g:I

    const-wide/high16 v1, 0x4008000000000000L    # 3.0

    iput-wide v1, p0, Lcom/amap/api/col/3sl/ep;->h:D

    .line 25
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3sl/ep;->i:Ljava/util/List;

    .line 181
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v1

    iput v1, p0, Lcom/amap/api/col/3sl/ep;->a:F

    .line 182
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v1

    iput v1, p0, Lcom/amap/api/col/3sl/ep;->b:F

    .line 183
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v1

    iput v1, p0, Lcom/amap/api/col/3sl/ep;->c:F

    .line 184
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v1

    iput v1, p0, Lcom/amap/api/col/3sl/ep;->d:F

    .line 185
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v1

    iput v1, p0, Lcom/amap/api/col/3sl/ep;->e:F

    new-array v0, v0, [Z

    .line 187
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readBooleanArray([Z)V

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/ep;->f:Z

    .line 189
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/amap/api/col/3sl/ep;->g:I

    .line 190
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    iput-wide v0, p0, Lcom/amap/api/col/3sl/ep;->h:D

    .line 191
    const-class v0, Lcom/amap/api/col/3sl/eo;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readArrayList(Ljava/lang/ClassLoader;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/ep;->i:Ljava/util/List;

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

    iget p2, p0, Lcom/amap/api/col/3sl/ep;->a:F

    .line 214
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    iget p2, p0, Lcom/amap/api/col/3sl/ep;->b:F

    .line 215
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    iget p2, p0, Lcom/amap/api/col/3sl/ep;->c:F

    .line 216
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    iget p2, p0, Lcom/amap/api/col/3sl/ep;->d:F

    .line 217
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    iget p2, p0, Lcom/amap/api/col/3sl/ep;->e:F

    .line 218
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    const/4 p2, 0x1

    new-array p2, p2, [Z

    const/4 v0, 0x0

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/ep;->f:Z

    aput-boolean v1, p2, v0

    .line 220
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBooleanArray([Z)V

    iget p2, p0, Lcom/amap/api/col/3sl/ep;->g:I

    .line 221
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-wide v0, p0, Lcom/amap/api/col/3sl/ep;->h:D

    .line 222
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    iget-object p2, p0, Lcom/amap/api/col/3sl/ep;->i:Ljava/util/List;

    .line 223
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    return-void
.end method
