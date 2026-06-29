.class final Lcom/amap/api/services/auto/ListData$PlugsInfo$1;
.super Ljava/lang/Object;
.source "ListData.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/services/auto/ListData$PlugsInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/amap/api/services/auto/ListData$PlugsInfo;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 631
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Landroid/os/Parcel;)Lcom/amap/api/services/auto/ListData$PlugsInfo;
    .locals 1

    .line 634
    new-instance v0, Lcom/amap/api/services/auto/ListData$PlugsInfo;

    invoke-direct {v0, p0}, Lcom/amap/api/services/auto/ListData$PlugsInfo;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method private static a(I)[Lcom/amap/api/services/auto/ListData$PlugsInfo;
    .locals 0

    .line 639
    new-array p0, p0, [Lcom/amap/api/services/auto/ListData$PlugsInfo;

    return-object p0
.end method


# virtual methods
.method public final synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 631
    invoke-static {p1}, Lcom/amap/api/services/auto/ListData$PlugsInfo$1;->a(Landroid/os/Parcel;)Lcom/amap/api/services/auto/ListData$PlugsInfo;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 631
    invoke-static {p1}, Lcom/amap/api/services/auto/ListData$PlugsInfo$1;->a(I)[Lcom/amap/api/services/auto/ListData$PlugsInfo;

    move-result-object p1

    return-object p1
.end method
