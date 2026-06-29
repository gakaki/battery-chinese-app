.class public Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;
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
    name = "RideRouteQuery"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

.field private b:I

.field private c:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 2340
    new-instance v0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery$1;

    invoke-direct {v0}, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery$1;-><init>()V

    sput-object v0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 2334
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->b:I

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->c:I

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 2321
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->b:I

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->c:I

    .line 2322
    const-class v0, Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    iput-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    .line 2323
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->c:I

    .line 2324
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->b:I

    return-void
.end method

.method public constructor <init>(Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;)V
    .locals 1

    .line 2249
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->b:I

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->c:I

    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    return-void
.end method


# virtual methods
.method public clone()Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;
    .locals 3

    .line 2400
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "RouteSearchV2"

    const-string v2, "RideRouteQueryclone"

    .line 2402
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 2404
    :goto_0
    new-instance v0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;

    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    invoke-direct {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;-><init>(Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;)V

    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->b:I

    .line 2405
    invoke-virtual {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->setShowFields(I)V

    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->c:I

    .line 2406
    invoke-virtual {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->setAlternativeRoute(I)V

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 2230
    invoke-virtual {p0}, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->clone()Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;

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

    .line 2379
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    .line 2381
    :cond_2
    check-cast p1, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;

    iget-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    if-nez v2, :cond_3

    .line 2383
    iget-object v2, p1, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    if-eqz v2, :cond_4

    return v1

    .line 2385
    :cond_3
    iget-object v3, p1, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    invoke-virtual {v2, v3}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    return v1

    :cond_4
    iget v2, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->b:I

    .line 2387
    iget v3, p1, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->b:I

    if-eq v2, v3, :cond_5

    return v1

    :cond_5
    iget v2, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->c:I

    .line 2389
    iget p1, p1, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->c:I

    if-eq v2, p1, :cond_6

    return v1

    :cond_6
    return v0
.end method

.method public getAlternativeRoute()I
    .locals 1

    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->c:I

    return v0
.end method

.method public getFromAndTo()Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    return-object v0
.end method

.method public getShowFields()I
    .locals 1

    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->b:I

    return v0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 2360
    :cond_0
    invoke-virtual {v0}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->hashCode()I

    move-result v0

    :goto_0
    add-int/lit8 v0, v0, 0x1f

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->b:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->c:I

    add-int/2addr v0, v1

    return v0
.end method

.method public setAlternativeRoute(I)V
    .locals 0

    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->c:I

    return-void
.end method

.method public setShowFields(I)V
    .locals 0

    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->b:I

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    .line 2310
    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    iget p2, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->c:I

    .line 2311
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->b:I

    .line 2312
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
