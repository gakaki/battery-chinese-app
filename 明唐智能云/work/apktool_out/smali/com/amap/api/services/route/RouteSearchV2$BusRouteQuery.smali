.class public Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;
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
    name = "BusRouteQuery"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

.field private b:I

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:I

.field private h:Ljava/lang/String;

.field private i:Ljava/lang/String;

.field private j:Ljava/lang/String;

.field private k:Ljava/lang/String;

.field private l:I

.field private m:I

.field private n:I

.field private o:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 2863
    new-instance v0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery$1;

    invoke-direct {v0}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery$1;-><init>()V

    sput-object v0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 2857
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2457
    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->b:I

    .line 2462
    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->g:I

    const/4 v1, 0x5

    .line 2467
    iput v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->l:I

    .line 2468
    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->m:I

    const/4 v0, 0x4

    .line 2469
    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->n:I

    const/4 v0, 0x1

    .line 2474
    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->o:I

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 2832
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2457
    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->b:I

    .line 2462
    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->g:I

    const/4 v1, 0x5

    .line 2467
    iput v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->l:I

    .line 2468
    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->m:I

    const/4 v0, 0x4

    .line 2469
    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->n:I

    const/4 v0, 0x1

    .line 2474
    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->o:I

    .line 2833
    const-class v0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    iput-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    .line 2834
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->b:I

    .line 2835
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->c:Ljava/lang/String;

    .line 2836
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->g:I

    .line 2837
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->d:Ljava/lang/String;

    .line 2838
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->o:I

    .line 2839
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->h:Ljava/lang/String;

    .line 2840
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->i:Ljava/lang/String;

    .line 2841
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->e:Ljava/lang/String;

    .line 2842
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->f:Ljava/lang/String;

    .line 2843
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->n:I

    .line 2844
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->m:I

    .line 2845
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->l:I

    .line 2846
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->j:Ljava/lang/String;

    .line 2847
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->k:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;ILjava/lang/String;I)V
    .locals 2

    .line 2485
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2457
    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->b:I

    .line 2462
    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->g:I

    const/4 v1, 0x5

    .line 2467
    iput v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->l:I

    .line 2468
    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->m:I

    const/4 v0, 0x4

    .line 2469
    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->n:I

    const/4 v0, 0x1

    .line 2474
    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->o:I

    .line 2486
    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    .line 2487
    iput p2, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->b:I

    .line 2488
    iput-object p3, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->c:Ljava/lang/String;

    .line 2489
    iput p4, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->g:I

    return-void
.end method


# virtual methods
.method public clone()Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;
    .locals 5

    .line 2936
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "RouteSearchV2"

    const-string v2, "BusRouteQueryclone"

    .line 2938
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/s/n;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 2940
    :goto_0
    new-instance v0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;

    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    iget v2, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->b:I

    iget-object v3, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->c:Ljava/lang/String;

    iget v4, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->g:I

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;-><init>(Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;ILjava/lang/String;I)V

    .line 2941
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->setCityd(Ljava/lang/String;)V

    .line 2942
    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->o:I

    invoke-virtual {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->setShowFields(I)V

    .line 2943
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->setDate(Ljava/lang/String;)V

    .line 2944
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->setTime(Ljava/lang/String;)V

    .line 2945
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->j:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->setAd1(Ljava/lang/String;)V

    .line 2946
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->k:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->setAd2(Ljava/lang/String;)V

    .line 2947
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->setOriginPoiId(Ljava/lang/String;)V

    .line 2948
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->i:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->setDestinationPoiId(Ljava/lang/String;)V

    .line 2949
    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->n:I

    invoke-virtual {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->setMaxTrans(I)V

    .line 2950
    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->m:I

    invoke-virtual {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->setMultiExport(I)V

    .line 2951
    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->l:I

    invoke-virtual {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->setAlternativeRoute(I)V

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 2455
    invoke-virtual {p0}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->clone()Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;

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

    if-eqz p1, :cond_10

    .line 2909
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-eq v1, v2, :cond_1

    goto/16 :goto_0

    .line 2911
    :cond_1
    check-cast p1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;

    .line 2913
    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->b:I

    iget v2, p1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->b:I

    if-eq v1, v2, :cond_2

    return v0

    .line 2914
    :cond_2
    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->g:I

    iget v2, p1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->g:I

    if-eq v1, v2, :cond_3

    return v0

    .line 2915
    :cond_3
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->h:Ljava/lang/String;

    iget-object v2, p1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->h:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v0

    .line 2916
    :cond_4
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->i:Ljava/lang/String;

    iget-object v2, p1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->i:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v0

    .line 2917
    :cond_5
    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->l:I

    iget v2, p1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->l:I

    if-eq v1, v2, :cond_6

    return v0

    .line 2918
    :cond_6
    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->m:I

    iget v2, p1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->m:I

    if-eq v1, v2, :cond_7

    return v0

    .line 2919
    :cond_7
    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->n:I

    iget v2, p1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->n:I

    if-eq v1, v2, :cond_8

    return v0

    .line 2920
    :cond_8
    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->o:I

    iget v2, p1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->o:I

    if-eq v1, v2, :cond_9

    return v0

    .line 2921
    :cond_9
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    iget-object v2, p1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    invoke-virtual {v1, v2}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    return v0

    .line 2922
    :cond_a
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->c:Ljava/lang/String;

    iget-object v2, p1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->c:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    return v0

    .line 2923
    :cond_b
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->d:Ljava/lang/String;

    iget-object v2, p1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->d:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    return v0

    .line 2924
    :cond_c
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->e:Ljava/lang/String;

    iget-object v2, p1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->e:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    return v0

    .line 2925
    :cond_d
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->f:Ljava/lang/String;

    iget-object v2, p1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->f:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    return v0

    .line 2926
    :cond_e
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->j:Ljava/lang/String;

    iget-object v2, p1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->j:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    return v0

    .line 2927
    :cond_f
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->k:Ljava/lang/String;

    iget-object p1, p1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->k:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_10
    :goto_0
    return v0
.end method

.method public getAd1()Ljava/lang/String;
    .locals 1

    .line 2672
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->j:Ljava/lang/String;

    return-object v0
.end method

.method public getAd2()Ljava/lang/String;
    .locals 1

    .line 2694
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->k:Ljava/lang/String;

    return-object v0
.end method

.method public getAlternativeRoute()I
    .locals 1

    .line 2716
    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->l:I

    return v0
.end method

.method public getCity()Ljava/lang/String;
    .locals 1

    .line 2519
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->c:Ljava/lang/String;

    return-object v0
.end method

.method public getCityd()Ljava/lang/String;
    .locals 1

    .line 2539
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->d:Ljava/lang/String;

    return-object v0
.end method

.method public getDate()Ljava/lang/String;
    .locals 1

    .line 2576
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->e:Ljava/lang/String;

    return-object v0
.end method

.method public getDestinationPoiId()Ljava/lang/String;
    .locals 1

    .line 2649
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->i:Ljava/lang/String;

    return-object v0
.end method

.method public getFromAndTo()Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;
    .locals 1

    .line 2499
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    return-object v0
.end method

.method public getMaxTrans()I
    .locals 1

    .line 2773
    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->n:I

    return v0
.end method

.method public getMode()I
    .locals 1

    .line 2509
    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->b:I

    return v0
.end method

.method public getMultiExport()I
    .locals 1

    .line 2740
    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->m:I

    return v0
.end method

.method public getNightFlag()I
    .locals 1

    .line 2529
    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->g:I

    return v0
.end method

.method public getOriginPoiId()Ljava/lang/String;
    .locals 1

    .line 2622
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->h:Ljava/lang/String;

    return-object v0
.end method

.method public getShowFields()I
    .locals 1

    .line 2557
    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->o:I

    return v0
.end method

.method public getTime()Ljava/lang/String;
    .locals 1

    .line 2598
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->f:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    .line 2881
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    invoke-virtual {v0}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 2882
    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->b:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 2883
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->c:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 2884
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->d:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 2885
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->e:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 2886
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->f:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 2887
    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->g:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 2888
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->h:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 2889
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->i:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 2890
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->j:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 2891
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->k:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 2892
    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->l:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 2893
    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->m:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 2894
    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->n:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 2895
    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->o:I

    add-int/2addr v0, v1

    return v0
.end method

.method public setAd1(Ljava/lang/String;)V
    .locals 0

    .line 2683
    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->j:Ljava/lang/String;

    return-void
.end method

.method public setAd2(Ljava/lang/String;)V
    .locals 0

    .line 2705
    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->k:Ljava/lang/String;

    return-void
.end method

.method public setAlternativeRoute(I)V
    .locals 0

    .line 2727
    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->l:I

    return-void
.end method

.method public setCityd(Ljava/lang/String;)V
    .locals 0

    .line 2549
    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->d:Ljava/lang/String;

    return-void
.end method

.method public setDate(Ljava/lang/String;)V
    .locals 0

    .line 2587
    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->e:Ljava/lang/String;

    return-void
.end method

.method public setDestinationPoiId(Ljava/lang/String;)V
    .locals 0

    .line 2661
    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->i:Ljava/lang/String;

    return-void
.end method

.method public setMaxTrans(I)V
    .locals 0

    .line 2793
    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->n:I

    return-void
.end method

.method public setMultiExport(I)V
    .locals 0

    .line 2753
    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->m:I

    return-void
.end method

.method public setOriginPoiId(Ljava/lang/String;)V
    .locals 0

    .line 2636
    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->h:Ljava/lang/String;

    return-void
.end method

.method public setShowFields(I)V
    .locals 0

    .line 2565
    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->o:I

    return-void
.end method

.method public setTime(Ljava/lang/String;)V
    .locals 0

    .line 2609
    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->f:Ljava/lang/String;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 2809
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 2810
    iget p2, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->b:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2811
    iget-object p2, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->c:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2812
    iget p2, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->g:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2813
    iget-object p2, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->d:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2814
    iget p2, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->o:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2815
    iget-object p2, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->h:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2816
    iget-object p2, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->i:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2817
    iget-object p2, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->j:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2818
    iget-object p2, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->k:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2819
    iget p2, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->l:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2820
    iget p2, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->n:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2821
    iget p2, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->m:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2822
    iget-object p2, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->e:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2823
    iget-object p2, p0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->f:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
