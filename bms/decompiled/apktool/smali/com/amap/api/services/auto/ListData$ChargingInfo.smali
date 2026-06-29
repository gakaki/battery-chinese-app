.class public Lcom/amap/api/services/auto/ListData$ChargingInfo;
.super Ljava/lang/Object;
.source "ListData.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/services/auto/ListData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ChargingInfo"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/amap/api/services/auto/ListData$ChargingInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public brandDesc:Ljava/lang/String;

.field public chargeInfo:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/services/auto/ListData$ChargeInfo;",
            ">;"
        }
    .end annotation
.end field

.field public chargingRatingFlagTerm:Ljava/lang/String;

.field public creditZhima:Ljava/lang/String;

.field public cscf:Ljava/lang/String;

.field public currentElePrice:Ljava/lang/String;

.field public currentSerPrice:Ljava/lang/String;

.field public deepRightsTag:Ljava/lang/String;

.field public idDictionary:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public latestCharge:Ljava/lang/String;

.field public numFast:Ljava/lang/String;

.field public numSlow:Ljava/lang/String;

.field public parkCategory:Ljava/lang/String;

.field public priceChargingPark:Lcom/amap/api/services/auto/ListData$PriceChargingPark;

.field public priceParkingStd:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 524
    new-instance v0, Lcom/amap/api/services/auto/ListData$ChargingInfo$1;

    invoke-direct {v0}, Lcom/amap/api/services/auto/ListData$ChargingInfo$1;-><init>()V

    sput-object v0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 502
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 505
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 506
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->brandDesc:Ljava/lang/String;

    .line 507
    sget-object v0, Lcom/amap/api/services/auto/ListData$ChargeInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->chargeInfo:Ljava/util/List;

    .line 508
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->chargingRatingFlagTerm:Ljava/lang/String;

    .line 509
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->creditZhima:Ljava/lang/String;

    .line 510
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->cscf:Ljava/lang/String;

    .line 511
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->currentElePrice:Ljava/lang/String;

    .line 512
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->currentSerPrice:Ljava/lang/String;

    .line 513
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->deepRightsTag:Ljava/lang/String;

    .line 514
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->latestCharge:Ljava/lang/String;

    .line 515
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->numFast:Ljava/lang/String;

    .line 516
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->numSlow:Ljava/lang/String;

    .line 517
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->parkCategory:Ljava/lang/String;

    .line 518
    const-class v0, Lcom/amap/api/services/auto/ListData$PriceChargingPark;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/auto/ListData$PriceChargingPark;

    iput-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->priceChargingPark:Lcom/amap/api/services/auto/ListData$PriceChargingPark;

    .line 519
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->priceParkingStd:Ljava/lang/String;

    .line 520
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->idDictionary:Ljava/util/HashMap;

    .line 521
    const-class v1, Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readMap(Ljava/util/Map;Ljava/lang/ClassLoader;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->brandDesc:Ljava/lang/String;

    .line 543
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->chargeInfo:Ljava/util/List;

    .line 544
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    iget-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->chargingRatingFlagTerm:Ljava/lang/String;

    .line 545
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->creditZhima:Ljava/lang/String;

    .line 546
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->cscf:Ljava/lang/String;

    .line 547
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->currentElePrice:Ljava/lang/String;

    .line 548
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->currentSerPrice:Ljava/lang/String;

    .line 549
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->deepRightsTag:Ljava/lang/String;

    .line 550
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->latestCharge:Ljava/lang/String;

    .line 551
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->numFast:Ljava/lang/String;

    .line 552
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->numSlow:Ljava/lang/String;

    .line 553
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->parkCategory:Ljava/lang/String;

    .line 554
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->priceChargingPark:Lcom/amap/api/services/auto/ListData$PriceChargingPark;

    .line 555
    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    iget-object p2, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->priceParkingStd:Ljava/lang/String;

    .line 556
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->idDictionary:Ljava/util/HashMap;

    .line 557
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeMap(Ljava/util/Map;)V

    return-void
.end method
