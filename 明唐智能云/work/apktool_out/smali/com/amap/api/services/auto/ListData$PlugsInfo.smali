.class public Lcom/amap/api/services/auto/ListData$PlugsInfo;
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
    name = "PlugsInfo"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/amap/api/services/auto/ListData$PlugsInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public brandDesc:Ljava/lang/String;

.field public fastcur:Ljava/lang/String;

.field public fastpower:Ljava/lang/String;

.field public fastvol:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 631
    new-instance v0, Lcom/amap/api/services/auto/ListData$PlugsInfo$1;

    invoke-direct {v0}, Lcom/amap/api/services/auto/ListData$PlugsInfo$1;-><init>()V

    sput-object v0, Lcom/amap/api/services/auto/ListData$PlugsInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 621
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 624
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 625
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/ListData$PlugsInfo;->brandDesc:Ljava/lang/String;

    .line 626
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/ListData$PlugsInfo;->fastcur:Ljava/lang/String;

    .line 627
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/ListData$PlugsInfo;->fastpower:Ljava/lang/String;

    .line 628
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/services/auto/ListData$PlugsInfo;->fastvol:Ljava/lang/String;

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

    .line 650
    iget-object p2, p0, Lcom/amap/api/services/auto/ListData$PlugsInfo;->brandDesc:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 651
    iget-object p2, p0, Lcom/amap/api/services/auto/ListData$PlugsInfo;->fastcur:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 652
    iget-object p2, p0, Lcom/amap/api/services/auto/ListData$PlugsInfo;->fastpower:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 653
    iget-object p2, p0, Lcom/amap/api/services/auto/ListData$PlugsInfo;->fastvol:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
