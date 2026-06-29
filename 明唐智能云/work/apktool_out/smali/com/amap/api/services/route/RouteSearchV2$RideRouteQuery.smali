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

    .line 2314
    new-instance v0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery$1;

    invoke-direct {v0}, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery$1;-><init>()V

    sput-object v0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 2308
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 2210
    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->b:I

    .line 2215
    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->c:I

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 2295
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 2210
    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->b:I

    .line 2215
    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->c:I

    .line 2296
    const-class v0, Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    iput-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    .line 2297
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->c:I

    .line 2298
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->b:I

    return-void
.end method

.method public constructor <init>(Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;)V
    .locals 1

    .line 2223
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 2210
    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->b:I

    .line 2215
    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->c:I

    .line 2224
    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    return-void
.end method


# virtual methods
.method public clone()Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;
    .locals 3

    .line 2374
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "RouteSearchV2"

    const-string v2, "RideRouteQueryclone"

    .line 2376
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/s/n;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 2378
    :goto_0
    new-instance v0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;

    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    invoke-direct {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;-><init>(Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;)V

    .line 2379
    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->b:I

    invoke-virtual {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->setShowFields(I)V

    .line 2380
    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->c:I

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

    .line 2204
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

    .line 2353
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    .line 2355
    :cond_2
    check-cast p1, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;

    .line 2356
    iget-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    if-nez v2, :cond_3

    .line 2357
    iget-object v2, p1, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    if-eqz v2, :cond_4

    return v1

    .line 2359
    :cond_3
    iget-object v3, p1, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    invoke-virtual {v2, v3}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    return v1

    .line 2361
    :cond_4
    iget v2, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->b:I

    iget v3, p1, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->b:I

    if-eq v2, v3, :cond_5

    return v1

    .line 2363
    :cond_5
    iget v2, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->c:I

    iget p1, p1, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->c:I

    if-eq v2, p1, :cond_6

    return v1

    :cond_6
    return v0
.end method

.method public getAlternativeRoute()I
    .locals 1

    .line 2267
    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->c:I

    return v0
.end method

.method public getFromAndTo()Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;
    .locals 1

    .line 2234
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    return-object v0
.end method

.method public getShowFields()I
    .locals 1

    .line 2250
    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->b:I

    return v0
.end method

.method public hashCode()I
    .locals 2

    .line 2334
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->hashCode()I

    move-result v0

    :goto_0
    add-int/lit8 v0, v0, 0x1f

    mul-int/lit8 v0, v0, 0x1f

    .line 2335
    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->b:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 2336
    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->c:I

    add-int/2addr v0, v1

    return v0
.end method

.method public setAlternativeRoute(I)V
    .locals 0

    .line 2276
    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->c:I

    return-void
.end method

.method public setShowFields(I)V
    .locals 0

    .line 2258
    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->b:I

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 2284
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 2285
    iget p2, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->c:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2286
    iget p2, p0, Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;->b:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
