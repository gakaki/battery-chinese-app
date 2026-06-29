.class public Lcom/amap/api/services/auto/ListData$PriceCharging;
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
    name = "PriceCharging"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/amap/api/services/auto/ListData$PriceCharging;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public elePrice:Ljava/lang/String;

.field public serPrice:Ljava/lang/String;

.field public time:Ljava/lang/String;

.field public updatetime:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 757
    new-instance v0, Lcom/amap/api/services/auto/ListData$PriceCharging$1;

    invoke-direct {v0}, Lcom/amap/api/services/auto/ListData$PriceCharging$1;-><init>()V

    sput-object v0, Lcom/amap/api/services/auto/ListData$PriceCharging;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 747
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 750
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 751
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/ListData$PriceCharging;->elePrice:Ljava/lang/String;

    .line 752
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/ListData$PriceCharging;->serPrice:Ljava/lang/String;

    .line 753
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/ListData$PriceCharging;->time:Ljava/lang/String;

    .line 754
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lcom/amap/api/services/auto/ListData$PriceCharging;->updatetime:I

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 776
    iget-object p2, p0, Lcom/amap/api/services/auto/ListData$PriceCharging;->elePrice:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 777
    iget-object p2, p0, Lcom/amap/api/services/auto/ListData$PriceCharging;->serPrice:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 778
    iget-object p2, p0, Lcom/amap/api/services/auto/ListData$PriceCharging;->time:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 779
    iget p2, p0, Lcom/amap/api/services/auto/ListData$PriceCharging;->updatetime:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
