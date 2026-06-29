.class public Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;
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
    name = "WalkRouteQuery"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

.field private b:I

.field private c:Z

.field private d:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1699
    new-instance v0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery$1;

    invoke-direct {v0}, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery$1;-><init>()V

    sput-object v0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1693
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->b:I

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->c:Z

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->d:I

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 3

    .line 1677
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->b:I

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->c:Z

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->d:I

    .line 1678
    const-class v2, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    iput-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    new-array v0, v0, [Z

    .line 1680
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readBooleanArray([Z)V

    aget-boolean v0, v0, v1

    iput-boolean v0, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->c:Z

    .line 1682
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->d:I

    .line 1683
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->b:I

    return-void
.end method

.method public constructor <init>(Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;)V
    .locals 2

    .line 1587
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->b:I

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->c:Z

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->d:I

    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    return-void
.end method


# virtual methods
.method public clone()Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;
    .locals 3

    .line 1751
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "RouteSearchV2"

    const-string v2, "WalkRouteQueryclone"

    .line 1753
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1755
    :goto_0
    new-instance v0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;

    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    invoke-direct {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;-><init>(Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;)V

    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->b:I

    .line 1756
    invoke-virtual {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->setShowFields(I)V

    iget-boolean v1, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->c:Z

    .line 1757
    invoke-virtual {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->setIndoor(Z)V

    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->d:I

    .line 1758
    invoke-virtual {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->setAlternativeRoute(I)V

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 1562
    invoke-virtual {p0}, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->clone()Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;

    move-result-object v0

    return-object v0
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    if-ne p0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 v0, 0x0

    if-eqz p1, :cond_5

    .line 1735
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-eq v1, v2, :cond_1

    goto :goto_0

    .line 1737
    :cond_1
    check-cast p1, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;

    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->b:I

    .line 1739
    iget v2, p1, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->b:I

    if-eq v1, v2, :cond_2

    return v0

    :cond_2
    iget-boolean v1, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->c:Z

    .line 1740
    iget-boolean v2, p1, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->c:Z

    if-eq v1, v2, :cond_3

    return v0

    :cond_3
    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->d:I

    .line 1741
    iget v2, p1, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->d:I

    if-eq v1, v2, :cond_4

    return v0

    :cond_4
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    .line 1742
    iget-object p1, p1, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    invoke-virtual {v0, p1}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_5
    :goto_0
    return v0
.end method

.method public getAlternativeRoute()I
    .locals 1

    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->d:I

    return v0
.end method

.method public getFromAndTo()Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    return-object v0
.end method

.method public getShowFields()I
    .locals 1

    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->b:I

    return v0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    .line 1717
    invoke-virtual {v0}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->b:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->c:Z

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->d:I

    add-int/2addr v0, v1

    return v0
.end method

.method public isIndoor()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->c:Z

    return v0
.end method

.method public setAlternativeRoute(I)V
    .locals 0

    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->d:I

    return-void
.end method

.method public setIndoor(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->c:Z

    return-void
.end method

.method public setShowFields(I)V
    .locals 0

    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->b:I

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    .line 1666
    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    const/4 p2, 0x1

    new-array p2, p2, [Z

    const/4 v0, 0x0

    iget-boolean v1, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->c:Z

    aput-boolean v1, p2, v0

    .line 1667
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBooleanArray([Z)V

    iget p2, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->d:I

    .line 1668
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;->b:I

    .line 1669
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
