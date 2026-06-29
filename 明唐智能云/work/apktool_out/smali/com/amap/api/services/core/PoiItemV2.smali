.class public Lcom/amap/api/services/core/PoiItemV2;
.super Ljava/lang/Object;
.source "PoiItemV2.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/amap/api/services/core/PoiItem;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private final e:Lcom/amap/api/services/core/LatLonPoint;

.field private final f:Ljava/lang/String;

.field private final g:Ljava/lang/String;

.field private h:Ljava/lang/String;

.field private i:Ljava/lang/String;

.field private j:Ljava/lang/String;

.field private k:Ljava/lang/String;

.field private l:Ljava/lang/String;

.field private m:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/services/poisearch/SubPoiItemV2;",
            ">;"
        }
    .end annotation
.end field

.field private n:Lcom/amap/api/services/poisearch/Business;

.field private o:Lcom/amap/api/services/poisearch/IndoorDataV2;

.field private p:Lcom/amap/api/services/poisearch/PoiNavi;

.field private q:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/services/poisearch/Photo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 376
    new-instance v0, Lcom/amap/api/services/core/PoiItemV2$1;

    invoke-direct {v0}, Lcom/amap/api/services/core/PoiItemV2$1;-><init>()V

    sput-object v0, Lcom/amap/api/services/core/PoiItemV2;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 351
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 36
    iput-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->d:Ljava/lang/String;

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->m:Ljava/util/List;

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->q:Ljava/util/List;

    .line 352
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->a:Ljava/lang/String;

    .line 353
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->b:Ljava/lang/String;

    .line 354
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->d:Ljava/lang/String;

    .line 355
    const-class v0, Lcom/amap/api/services/core/LatLonPoint;

    .line 357
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 356
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/core/LatLonPoint;

    iput-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->e:Lcom/amap/api/services/core/LatLonPoint;

    .line 358
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->f:Ljava/lang/String;

    .line 359
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->g:Ljava/lang/String;

    .line 360
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->c:Ljava/lang/String;

    .line 361
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->i:Ljava/lang/String;

    .line 362
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->j:Ljava/lang/String;

    .line 363
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->k:Ljava/lang/String;

    .line 364
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->l:Ljava/lang/String;

    .line 365
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->h:Ljava/lang/String;

    .line 366
    const-class v0, Lcom/amap/api/services/poisearch/SubPoiItemV2;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readArrayList(Ljava/lang/ClassLoader;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->m:Ljava/util/List;

    .line 367
    const-class v0, Lcom/amap/api/services/poisearch/Business;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/poisearch/Business;

    iput-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->n:Lcom/amap/api/services/poisearch/Business;

    .line 368
    const-class v0, Lcom/amap/api/services/poisearch/IndoorDataV2;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/poisearch/IndoorDataV2;

    iput-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->o:Lcom/amap/api/services/poisearch/IndoorDataV2;

    .line 369
    const-class v0, Lcom/amap/api/services/poisearch/PoiNavi;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/poisearch/PoiNavi;

    iput-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->p:Lcom/amap/api/services/poisearch/PoiNavi;

    .line 370
    sget-object v0, Lcom/amap/api/services/poisearch/Photo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/services/core/PoiItemV2;->q:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/amap/api/services/core/LatLonPoint;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 36
    iput-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->d:Ljava/lang/String;

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->m:Ljava/util/List;

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->q:Ljava/util/List;

    .line 60
    iput-object p1, p0, Lcom/amap/api/services/core/PoiItemV2;->a:Ljava/lang/String;

    .line 61
    iput-object p2, p0, Lcom/amap/api/services/core/PoiItemV2;->e:Lcom/amap/api/services/core/LatLonPoint;

    .line 62
    iput-object p3, p0, Lcom/amap/api/services/core/PoiItemV2;->f:Ljava/lang/String;

    .line 63
    iput-object p4, p0, Lcom/amap/api/services/core/PoiItemV2;->g:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 428
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    .line 430
    :cond_2
    check-cast p1, Lcom/amap/api/services/core/PoiItemV2;

    .line 431
    iget-object v2, p0, Lcom/amap/api/services/core/PoiItemV2;->a:Ljava/lang/String;

    if-nez v2, :cond_3

    .line 432
    iget-object p1, p1, Lcom/amap/api/services/core/PoiItemV2;->a:Ljava/lang/String;

    if-eqz p1, :cond_4

    return v1

    .line 434
    :cond_3
    iget-object p1, p1, Lcom/amap/api/services/core/PoiItemV2;->a:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    return v1

    :cond_4
    return v0
.end method

.method public getAdCode()Ljava/lang/String;
    .locals 1

    .line 142
    iget-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->b:Ljava/lang/String;

    return-object v0
.end method

.method public getAdName()Ljava/lang/String;
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->k:Ljava/lang/String;

    return-object v0
.end method

.method public getBusiness()Lcom/amap/api/services/poisearch/Business;
    .locals 1

    .line 284
    iget-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->n:Lcom/amap/api/services/poisearch/Business;

    return-object v0
.end method

.method public getCityCode()Ljava/lang/String;
    .locals 1

    .line 198
    iget-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->c:Ljava/lang/String;

    return-object v0
.end method

.method public getCityName()Ljava/lang/String;
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->j:Ljava/lang/String;

    return-object v0
.end method

.method public getIndoorData()Lcom/amap/api/services/poisearch/IndoorDataV2;
    .locals 1

    .line 303
    iget-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->o:Lcom/amap/api/services/poisearch/IndoorDataV2;

    return-object v0
.end method

.method public getLatLonPoint()Lcom/amap/api/services/core/LatLonPoint;
    .locals 1

    .line 189
    iget-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->e:Lcom/amap/api/services/core/LatLonPoint;

    return-object v0
.end method

.method public getPhotos()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/services/poisearch/Photo;",
            ">;"
        }
    .end annotation

    .line 331
    iget-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->q:Ljava/util/List;

    return-object v0
.end method

.method public getPoiId()Ljava/lang/String;
    .locals 1

    .line 159
    iget-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getPoiNavi()Lcom/amap/api/services/poisearch/PoiNavi;
    .locals 1

    .line 322
    iget-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->p:Lcom/amap/api/services/poisearch/PoiNavi;

    return-object v0
.end method

.method public getProvinceCode()Ljava/lang/String;
    .locals 1

    .line 227
    iget-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->l:Ljava/lang/String;

    return-object v0
.end method

.method public getProvinceName()Ljava/lang/String;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->i:Ljava/lang/String;

    return-object v0
.end method

.method public getSnippet()Ljava/lang/String;
    .locals 1

    .line 177
    iget-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->g:Ljava/lang/String;

    return-object v0
.end method

.method public getSubPois()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/services/poisearch/SubPoiItemV2;",
            ">;"
        }
    .end annotation

    .line 265
    iget-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->m:Ljava/util/List;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 168
    iget-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->f:Ljava/lang/String;

    return-object v0
.end method

.method public getTypeCode()Ljava/lang/String;
    .locals 1

    .line 236
    iget-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->h:Ljava/lang/String;

    return-object v0
.end method

.method public getTypeDes()Ljava/lang/String;
    .locals 1

    .line 123
    iget-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->d:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 448
    iget-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->a:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_0
    add-int/lit8 v0, v0, 0x1f

    return v0
.end method

.method public setAdCode(Ljava/lang/String;)V
    .locals 0

    .line 151
    iput-object p1, p0, Lcom/amap/api/services/core/PoiItemV2;->b:Ljava/lang/String;

    return-void
.end method

.method public setAdName(Ljava/lang/String;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/amap/api/services/core/PoiItemV2;->k:Ljava/lang/String;

    return-void
.end method

.method public setBusiness(Lcom/amap/api/services/poisearch/Business;)V
    .locals 0

    .line 275
    iput-object p1, p0, Lcom/amap/api/services/core/PoiItemV2;->n:Lcom/amap/api/services/poisearch/Business;

    return-void
.end method

.method public setCityCode(Ljava/lang/String;)V
    .locals 0

    .line 208
    iput-object p1, p0, Lcom/amap/api/services/core/PoiItemV2;->c:Ljava/lang/String;

    return-void
.end method

.method public setCityName(Ljava/lang/String;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lcom/amap/api/services/core/PoiItemV2;->j:Ljava/lang/String;

    return-void
.end method

.method public setIndoorData(Lcom/amap/api/services/poisearch/IndoorDataV2;)V
    .locals 0

    .line 294
    iput-object p1, p0, Lcom/amap/api/services/core/PoiItemV2;->o:Lcom/amap/api/services/poisearch/IndoorDataV2;

    return-void
.end method

.method public setPhotos(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/services/poisearch/Photo;",
            ">;)V"
        }
    .end annotation

    .line 341
    iput-object p1, p0, Lcom/amap/api/services/core/PoiItemV2;->q:Ljava/util/List;

    return-void
.end method

.method public setPoiNavi(Lcom/amap/api/services/poisearch/PoiNavi;)V
    .locals 0

    .line 313
    iput-object p1, p0, Lcom/amap/api/services/core/PoiItemV2;->p:Lcom/amap/api/services/poisearch/PoiNavi;

    return-void
.end method

.method public setProvinceCode(Ljava/lang/String;)V
    .locals 0

    .line 218
    iput-object p1, p0, Lcom/amap/api/services/core/PoiItemV2;->l:Ljava/lang/String;

    return-void
.end method

.method public setProvinceName(Ljava/lang/String;)V
    .locals 0

    .line 114
    iput-object p1, p0, Lcom/amap/api/services/core/PoiItemV2;->i:Ljava/lang/String;

    return-void
.end method

.method public setSubPois(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/services/poisearch/SubPoiItemV2;",
            ">;)V"
        }
    .end annotation

    .line 256
    iput-object p1, p0, Lcom/amap/api/services/core/PoiItemV2;->m:Ljava/util/List;

    return-void
.end method

.method public setTypeCode(Ljava/lang/String;)V
    .locals 0

    .line 246
    iput-object p1, p0, Lcom/amap/api/services/core/PoiItemV2;->h:Ljava/lang/String;

    return-void
.end method

.method public setTypeDes(Ljava/lang/String;)V
    .locals 0

    .line 133
    iput-object p1, p0, Lcom/amap/api/services/core/PoiItemV2;->d:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 457
    iget-object v0, p0, Lcom/amap/api/services/core/PoiItemV2;->f:Ljava/lang/String;

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 398
    iget-object p2, p0, Lcom/amap/api/services/core/PoiItemV2;->a:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 399
    iget-object p2, p0, Lcom/amap/api/services/core/PoiItemV2;->b:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 400
    iget-object p2, p0, Lcom/amap/api/services/core/PoiItemV2;->d:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 401
    iget-object p2, p0, Lcom/amap/api/services/core/PoiItemV2;->e:Lcom/amap/api/services/core/LatLonPoint;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 402
    iget-object p2, p0, Lcom/amap/api/services/core/PoiItemV2;->f:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 403
    iget-object p2, p0, Lcom/amap/api/services/core/PoiItemV2;->g:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 404
    iget-object p2, p0, Lcom/amap/api/services/core/PoiItemV2;->c:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 405
    iget-object p2, p0, Lcom/amap/api/services/core/PoiItemV2;->i:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 406
    iget-object p2, p0, Lcom/amap/api/services/core/PoiItemV2;->j:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 407
    iget-object p2, p0, Lcom/amap/api/services/core/PoiItemV2;->k:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 408
    iget-object p2, p0, Lcom/amap/api/services/core/PoiItemV2;->l:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 409
    iget-object p2, p0, Lcom/amap/api/services/core/PoiItemV2;->h:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 410
    iget-object p2, p0, Lcom/amap/api/services/core/PoiItemV2;->m:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    .line 411
    iget-object p2, p0, Lcom/amap/api/services/core/PoiItemV2;->n:Lcom/amap/api/services/poisearch/Business;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 412
    iget-object p2, p0, Lcom/amap/api/services/core/PoiItemV2;->o:Lcom/amap/api/services/poisearch/IndoorDataV2;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 413
    iget-object p2, p0, Lcom/amap/api/services/core/PoiItemV2;->p:Lcom/amap/api/services/poisearch/PoiNavi;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 414
    iget-object p2, p0, Lcom/amap/api/services/core/PoiItemV2;->q:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    return-void
.end method
