.class public Lcom/amap/api/services/auto/AutoTSearch$Query;
.super Ljava/lang/Object;
.source "AutoTSearch.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/services/auto/AutoTSearch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Query"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/amap/api/services/auto/AutoTSearch$Query;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:I

.field private g:I

.field private h:Z

.field private i:Ljava/lang/String;

.field private j:I

.field private k:Lcom/amap/api/services/core/LatLonPoint;

.field private l:Ljava/lang/String;

.field private m:Ljava/lang/String;

.field private n:Lcom/amap/api/services/auto/AutoTSearch$FilterBox;

.field private o:Ljava/lang/String;

.field private p:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 292
    new-instance v0, Lcom/amap/api/services/auto/AutoTSearch$Query$1;

    invoke-direct {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query$1;-><init>()V

    sput-object v0, Lcom/amap/api/services/auto/AutoTSearch$Query;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 269
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 259
    iput-boolean v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->h:Z

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 272
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 259
    iput-boolean v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->h:Z

    .line 273
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->a:Ljava/lang/String;

    .line 274
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->b:Ljava/lang/String;

    .line 275
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->c:Ljava/lang/String;

    .line 276
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->d:Ljava/lang/String;

    .line 277
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->e:Ljava/lang/String;

    .line 279
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->f:I

    .line 280
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->g:I

    .line 281
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    iput-boolean v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->h:Z

    .line 282
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->i:Ljava/lang/String;

    .line 283
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->j:I

    .line 284
    const-class v0, Lcom/amap/api/services/core/LatLonPoint;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/core/LatLonPoint;

    iput-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->k:Lcom/amap/api/services/core/LatLonPoint;

    .line 285
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->l:Ljava/lang/String;

    .line 286
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->m:Ljava/lang/String;

    .line 287
    const-class v0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;

    iput-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->n:Lcom/amap/api/services/auto/AutoTSearch$FilterBox;

    .line 288
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->o:Ljava/lang/String;

    .line 289
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->p:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public clone()Lcom/amap/api/services/auto/AutoTSearch$Query;
    .locals 2

    .line 622
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 624
    invoke-virtual {v0}, Ljava/lang/CloneNotSupportedException;->printStackTrace()V

    .line 626
    :goto_0
    new-instance v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-direct {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;-><init>()V

    .line 627
    iget-object v1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/auto/AutoTSearch$Query;->setAdCode(Ljava/lang/String;)V

    .line 628
    iget-object v1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/auto/AutoTSearch$Query;->setCity(Ljava/lang/String;)V

    .line 629
    iget-object v1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/auto/AutoTSearch$Query;->setDataType(Ljava/lang/String;)V

    .line 630
    iget-object v1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/auto/AutoTSearch$Query;->setGeoObj(Ljava/lang/String;)V

    .line 631
    iget-object v1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/auto/AutoTSearch$Query;->setKeywords(Ljava/lang/String;)V

    .line 633
    iget v1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->f:I

    invoke-virtual {v0, v1}, Lcom/amap/api/services/auto/AutoTSearch$Query;->setPageNum(I)V

    .line 634
    iget v1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->g:I

    invoke-virtual {v0, v1}, Lcom/amap/api/services/auto/AutoTSearch$Query;->setPageSize(I)V

    .line 635
    iget-boolean v1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->h:Z

    invoke-virtual {v0, v1}, Lcom/amap/api/services/auto/AutoTSearch$Query;->setQii(Z)V

    .line 636
    iget-object v1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->i:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/auto/AutoTSearch$Query;->setQueryType(Ljava/lang/String;)V

    .line 637
    iget v1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->j:I

    invoke-virtual {v0, v1}, Lcom/amap/api/services/auto/AutoTSearch$Query;->setRange(I)V

    .line 638
    iget-object v1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->k:Lcom/amap/api/services/core/LatLonPoint;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/auto/AutoTSearch$Query;->setLatLonPoint(Lcom/amap/api/services/core/LatLonPoint;)V

    .line 639
    iget-object v1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->l:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/auto/AutoTSearch$Query;->setUserLoc(Ljava/lang/String;)V

    .line 640
    iget-object v1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->m:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/auto/AutoTSearch$Query;->setUserCity(Ljava/lang/String;)V

    .line 641
    iget-object v1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->o:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/auto/AutoTSearch$Query;->setAccessKey(Ljava/lang/String;)V

    .line 642
    iget-object v1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->p:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/auto/AutoTSearch$Query;->setSecretKey(Ljava/lang/String;)V

    .line 643
    iget-object v1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->n:Lcom/amap/api/services/auto/AutoTSearch$FilterBox;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/auto/AutoTSearch$Query;->setFilterBox(Lcom/amap/api/services/auto/AutoTSearch$FilterBox;)V

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 250
    invoke-virtual {p0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->clone()Lcom/amap/api/services/auto/AutoTSearch$Query;

    move-result-object v0

    return-object v0
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getAccessKey()Ljava/lang/String;
    .locals 1

    .line 589
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->o:Ljava/lang/String;

    return-object v0
.end method

.method public getAdCode()Ljava/lang/String;
    .locals 1

    .line 310
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getCity()Ljava/lang/String;
    .locals 1

    .line 328
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->b:Ljava/lang/String;

    return-object v0
.end method

.method public getDataType()Ljava/lang/String;
    .locals 1

    .line 346
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->c:Ljava/lang/String;

    return-object v0
.end method

.method public getFilterBox()Lcom/amap/api/services/auto/AutoTSearch$FilterBox;
    .locals 1

    .line 571
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->n:Lcom/amap/api/services/auto/AutoTSearch$FilterBox;

    return-object v0
.end method

.method public getGeoObj()Ljava/lang/String;
    .locals 1

    .line 364
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->d:Ljava/lang/String;

    return-object v0
.end method

.method public getKeywords()Ljava/lang/String;
    .locals 1

    .line 382
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->e:Ljava/lang/String;

    return-object v0
.end method

.method public getLatLonPoint()Lcom/amap/api/services/core/LatLonPoint;
    .locals 1

    .line 516
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->k:Lcom/amap/api/services/core/LatLonPoint;

    return-object v0
.end method

.method public getPageNum()I
    .locals 1

    .line 418
    iget v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->f:I

    return v0
.end method

.method public getPageSize()I
    .locals 1

    .line 437
    iget v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->g:I

    return v0
.end method

.method public getQueryType()Ljava/lang/String;
    .locals 1

    .line 476
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->i:Ljava/lang/String;

    return-object v0
.end method

.method public getRange()I
    .locals 1

    .line 497
    iget v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->j:I

    return v0
.end method

.method public getSecretKey()Ljava/lang/String;
    .locals 1

    .line 607
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->p:Ljava/lang/String;

    return-object v0
.end method

.method public getUserCity()Ljava/lang/String;
    .locals 1

    .line 553
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->m:Ljava/lang/String;

    return-object v0
.end method

.method public getUserLoc()Ljava/lang/String;
    .locals 1

    .line 535
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->l:Ljava/lang/String;

    return-object v0
.end method

.method public isQii()Z
    .locals 1

    .line 455
    iget-boolean v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->h:Z

    return v0
.end method

.method public setAccessKey(Ljava/lang/String;)V
    .locals 0

    .line 598
    iput-object p1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->o:Ljava/lang/String;

    return-void
.end method

.method public setAdCode(Ljava/lang/String;)V
    .locals 0

    .line 319
    iput-object p1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->a:Ljava/lang/String;

    return-void
.end method

.method public setCity(Ljava/lang/String;)V
    .locals 0

    .line 337
    iput-object p1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->b:Ljava/lang/String;

    return-void
.end method

.method public setDataType(Ljava/lang/String;)V
    .locals 0

    .line 355
    iput-object p1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->c:Ljava/lang/String;

    return-void
.end method

.method public setFilterBox(Lcom/amap/api/services/auto/AutoTSearch$FilterBox;)V
    .locals 0

    .line 580
    iput-object p1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->n:Lcom/amap/api/services/auto/AutoTSearch$FilterBox;

    return-void
.end method

.method public setGeoObj(Ljava/lang/String;)V
    .locals 0

    .line 373
    iput-object p1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->d:Ljava/lang/String;

    return-void
.end method

.method public setKeywords(Ljava/lang/String;)V
    .locals 0

    .line 391
    iput-object p1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->e:Ljava/lang/String;

    return-void
.end method

.method public setLatLonPoint(Lcom/amap/api/services/core/LatLonPoint;)V
    .locals 0

    .line 526
    iput-object p1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->k:Lcom/amap/api/services/core/LatLonPoint;

    return-void
.end method

.method public setPageNum(I)V
    .locals 0

    .line 427
    iput p1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->f:I

    return-void
.end method

.method public setPageSize(I)V
    .locals 0

    .line 446
    iput p1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->g:I

    return-void
.end method

.method public setQii(Z)V
    .locals 0

    .line 465
    iput-boolean p1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->h:Z

    return-void
.end method

.method public setQueryType(Ljava/lang/String;)V
    .locals 0

    .line 488
    iput-object p1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->i:Ljava/lang/String;

    return-void
.end method

.method public setRange(I)V
    .locals 0

    .line 506
    iput p1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->j:I

    return-void
.end method

.method public setSecretKey(Ljava/lang/String;)V
    .locals 0

    .line 616
    iput-object p1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->p:Ljava/lang/String;

    return-void
.end method

.method public setUserCity(Ljava/lang/String;)V
    .locals 0

    .line 562
    iput-object p1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->m:Ljava/lang/String;

    return-void
.end method

.method public setUserLoc(Ljava/lang/String;)V
    .locals 0

    .line 544
    iput-object p1, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->l:Ljava/lang/String;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 654
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->a:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 655
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->b:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 656
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->c:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 657
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->d:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 658
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->e:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 660
    iget v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->f:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 661
    iget v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->g:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 662
    iget-boolean v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->h:Z

    int-to-byte v0, v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByte(B)V

    .line 663
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->i:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 664
    iget v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->j:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 665
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->k:Lcom/amap/api/services/core/LatLonPoint;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 666
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->l:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 667
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->m:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 668
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->n:Lcom/amap/api/services/auto/AutoTSearch$FilterBox;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 669
    iget-object p2, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->o:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 670
    iget-object p2, p0, Lcom/amap/api/services/auto/AutoTSearch$Query;->p:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
