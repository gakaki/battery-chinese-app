.class public Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;
.super Ljava/lang/Object;
.source "RouteSearchV2.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/services/route/RouteSearchV2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FromAndTo"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private a:Lcom/amap/api/services/core/LatLonPoint;

.field private b:Lcom/amap/api/services/core/LatLonPoint;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 508
    new-instance v0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo$1;

    invoke-direct {v0}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo$1;-><init>()V

    sput-object v0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 502
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 486
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 487
    const-class v0, Lcom/amap/api/services/core/LatLonPoint;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/core/LatLonPoint;

    iput-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->a:Lcom/amap/api/services/core/LatLonPoint;

    .line 488
    const-class v0, Lcom/amap/api/services/core/LatLonPoint;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/core/LatLonPoint;

    iput-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->b:Lcom/amap/api/services/core/LatLonPoint;

    .line 489
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->c:Ljava/lang/String;

    .line 490
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->d:Ljava/lang/String;

    .line 491
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->e:Ljava/lang/String;

    .line 492
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->f:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)V
    .locals 0

    .line 330
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 331
    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->a:Lcom/amap/api/services/core/LatLonPoint;

    .line 332
    iput-object p2, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->b:Lcom/amap/api/services/core/LatLonPoint;

    return-void
.end method


# virtual methods
.method public clone()Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;
    .locals 3

    .line 594
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "RouteSearchV2"

    const-string v2, "FromAndToclone"

    .line 596
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/s/n;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 598
    :goto_0
    new-instance v0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->a:Lcom/amap/api/services/core/LatLonPoint;

    iget-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->b:Lcom/amap/api/services/core/LatLonPoint;

    invoke-direct {v0, v1, v2}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;-><init>(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)V

    .line 599
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->setStartPoiID(Ljava/lang/String;)V

    .line 600
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->setDestinationPoiID(Ljava/lang/String;)V

    .line 601
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->setOriginType(Ljava/lang/String;)V

    .line 602
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->setDestinationType(Ljava/lang/String;)V

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 309
    invoke-virtual {p0}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->clone()Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    move-result-object v0

    return-object v0
.end method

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

    .line 550
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    .line 552
    :cond_2
    check-cast p1, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    .line 553
    iget-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->d:Ljava/lang/String;

    if-nez v2, :cond_3

    .line 554
    iget-object v2, p1, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->d:Ljava/lang/String;

    if-eqz v2, :cond_4

    return v1

    .line 556
    :cond_3
    iget-object v3, p1, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->d:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    return v1

    .line 558
    :cond_4
    iget-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->a:Lcom/amap/api/services/core/LatLonPoint;

    if-nez v2, :cond_5

    .line 559
    iget-object v2, p1, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->a:Lcom/amap/api/services/core/LatLonPoint;

    if-eqz v2, :cond_6

    return v1

    .line 561
    :cond_5
    iget-object v3, p1, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->a:Lcom/amap/api/services/core/LatLonPoint;

    invoke-virtual {v2, v3}, Lcom/amap/api/services/core/LatLonPoint;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    return v1

    .line 563
    :cond_6
    iget-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->c:Ljava/lang/String;

    if-nez v2, :cond_7

    .line 564
    iget-object v2, p1, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->c:Ljava/lang/String;

    if-eqz v2, :cond_8

    return v1

    .line 566
    :cond_7
    iget-object v3, p1, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->c:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    return v1

    .line 568
    :cond_8
    iget-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->b:Lcom/amap/api/services/core/LatLonPoint;

    if-nez v2, :cond_9

    .line 569
    iget-object v2, p1, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->b:Lcom/amap/api/services/core/LatLonPoint;

    if-eqz v2, :cond_a

    return v1

    .line 571
    :cond_9
    iget-object v3, p1, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->b:Lcom/amap/api/services/core/LatLonPoint;

    invoke-virtual {v2, v3}, Lcom/amap/api/services/core/LatLonPoint;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    return v1

    .line 573
    :cond_a
    iget-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->e:Ljava/lang/String;

    if-nez v2, :cond_b

    .line 574
    iget-object v2, p1, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->e:Ljava/lang/String;

    if-eqz v2, :cond_c

    return v1

    .line 577
    :cond_b
    iget-object v3, p1, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->e:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c

    return v1

    .line 579
    :cond_c
    iget-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->f:Ljava/lang/String;

    if-nez v2, :cond_d

    .line 580
    iget-object p1, p1, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->f:Ljava/lang/String;

    if-eqz p1, :cond_e

    return v1

    .line 583
    :cond_d
    iget-object p1, p1, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->f:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_e

    return v1

    :cond_e
    return v0
.end method

.method public getDestinationPoiID()Ljava/lang/String;
    .locals 1

    .line 385
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->d:Ljava/lang/String;

    return-object v0
.end method

.method public getDestinationType()Ljava/lang/String;
    .locals 1

    .line 428
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->f:Ljava/lang/String;

    return-object v0
.end method

.method public getFrom()Lcom/amap/api/services/core/LatLonPoint;
    .locals 1

    .line 342
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->a:Lcom/amap/api/services/core/LatLonPoint;

    return-object v0
.end method

.method public getOriginType()Ljava/lang/String;
    .locals 1

    .line 408
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->e:Ljava/lang/String;

    return-object v0
.end method

.method public getPlateNumber()Ljava/lang/String;
    .locals 1

    .line 448
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->g:Ljava/lang/String;

    return-object v0
.end method

.method public getStartPoiID()Ljava/lang/String;
    .locals 1

    .line 362
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->c:Ljava/lang/String;

    return-object v0
.end method

.method public getTo()Lcom/amap/api/services/core/LatLonPoint;
    .locals 1

    .line 352
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->b:Lcom/amap/api/services/core/LatLonPoint;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    .line 528
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->d:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_0
    add-int/lit8 v0, v0, 0x1f

    mul-int/lit8 v0, v0, 0x1f

    .line 529
    iget-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->a:Lcom/amap/api/services/core/LatLonPoint;

    if-nez v2, :cond_1

    const/4 v2, 0x0

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Lcom/amap/api/services/core/LatLonPoint;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 530
    iget-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->c:Ljava/lang/String;

    if-nez v2, :cond_2

    const/4 v2, 0x0

    goto :goto_2

    :cond_2
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_2
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 531
    iget-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->b:Lcom/amap/api/services/core/LatLonPoint;

    if-nez v2, :cond_3

    const/4 v2, 0x0

    goto :goto_3

    :cond_3
    invoke-virtual {v2}, Lcom/amap/api/services/core/LatLonPoint;->hashCode()I

    move-result v2

    :goto_3
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 532
    iget-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->e:Ljava/lang/String;

    if-nez v2, :cond_4

    const/4 v2, 0x0

    goto :goto_4

    :cond_4
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_4
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 533
    iget-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->f:Ljava/lang/String;

    if-nez v2, :cond_5

    goto :goto_5

    :cond_5
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_5
    add-int/2addr v0, v1

    return v0
.end method

.method public setDestinationPoiID(Ljava/lang/String;)V
    .locals 0

    .line 398
    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->d:Ljava/lang/String;

    return-void
.end method

.method public setDestinationType(Ljava/lang/String;)V
    .locals 0

    .line 438
    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->f:Ljava/lang/String;

    return-void
.end method

.method public setOriginType(Ljava/lang/String;)V
    .locals 0

    .line 418
    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->e:Ljava/lang/String;

    return-void
.end method

.method public setPlateNumber(Ljava/lang/String;)V
    .locals 0

    .line 458
    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->g:Ljava/lang/String;

    return-void
.end method

.method public setStartPoiID(Ljava/lang/String;)V
    .locals 0

    .line 375
    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->c:Ljava/lang/String;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 474
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->a:Lcom/amap/api/services/core/LatLonPoint;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 475
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->b:Lcom/amap/api/services/core/LatLonPoint;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 476
    iget-object p2, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->c:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 477
    iget-object p2, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->d:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 478
    iget-object p2, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->e:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 479
    iget-object p2, p0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->f:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
