.class public Lcom/amap/api/services/poisearch/PoiSearchV2$Query;
.super Ljava/lang/Object;
.source "PoiSearchV2.java"

# interfaces
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/services/poisearch/PoiSearchV2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Query"
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:I

.field private e:I

.field private f:Ljava/lang/String;

.field private g:Z

.field private h:Ljava/lang/String;

.field private i:Z

.field private j:Lcom/amap/api/services/core/LatLonPoint;

.field private k:Z

.field private l:Ljava/lang/String;

.field private m:Ljava/lang/String;

.field private n:Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 319
    invoke-direct {p0, p1, p2, v0}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 336
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 289
    iput v0, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->d:I

    const/16 v1, 0x14

    .line 290
    iput v1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->e:I

    const-string v1, "zh-CN"

    .line 291
    iput-object v1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->f:Ljava/lang/String;

    const/4 v1, 0x0

    .line 292
    iput-boolean v1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->g:Z

    .line 294
    iput-boolean v0, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->i:Z

    .line 296
    iput-boolean v0, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->k:Z

    .line 298
    sget-object v0, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->DEFAULT:Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    invoke-virtual {v0}, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->a()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->m:Ljava/lang/String;

    .line 304
    new-instance v0, Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;

    invoke-direct {v0}, Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;-><init>()V

    iput-object v0, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->n:Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;

    .line 337
    iput-object p1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->a:Ljava/lang/String;

    .line 338
    iput-object p2, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->b:Ljava/lang/String;

    .line 339
    iput-object p3, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->c:Ljava/lang/String;

    return-void
.end method

.method private static a()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method


# virtual methods
.method public clone()Lcom/amap/api/services/poisearch/PoiSearchV2$Query;
    .locals 4

    .line 740
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "PoiSearch"

    const-string v2, "queryclone"

    .line 742
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/s/n;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 744
    :goto_0
    new-instance v0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    iget-object v1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->c:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 745
    iget v1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->d:I

    invoke-virtual {v0, v1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->setPageNum(I)V

    .line 746
    iget v1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->e:I

    invoke-virtual {v0, v1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->setPageSize(I)V

    .line 747
    iget-object v1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->setQueryLanguage(Ljava/lang/String;)V

    .line 748
    iget-boolean v1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->g:Z

    invoke-virtual {v0, v1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->setCityLimit(Z)V

    .line 749
    iget-object v1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->setBuilding(Ljava/lang/String;)V

    .line 750
    iget-object v1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->j:Lcom/amap/api/services/core/LatLonPoint;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->setLocation(Lcom/amap/api/services/core/LatLonPoint;)V

    .line 751
    iget-boolean v1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->i:Z

    invoke-virtual {v0, v1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->setDistanceSort(Z)V

    .line 752
    iget-boolean v1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->k:Z

    invoke-virtual {v0, v1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->setSpecial(Z)V

    .line 753
    iget-object v1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->l:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->setChannel(Ljava/lang/String;)V

    .line 754
    iget-object v1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->m:Ljava/lang/String;

    invoke-static {v1}, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->a(Ljava/lang/String;)Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->setPremium(Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;)V

    .line 755
    new-instance v1, Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;

    iget-object v2, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->n:Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;

    iget v2, v2, Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;->value:I

    invoke-direct {v1, v2}, Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;-><init>(I)V

    invoke-virtual {v0, v1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->setShowFields(Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;)V

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 285
    invoke-virtual {p0}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->clone()Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    move-result-object v0

    return-object v0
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

    .line 677
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    .line 679
    :cond_2
    check-cast p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    .line 680
    iget-object v2, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->b:Ljava/lang/String;

    if-nez v2, :cond_3

    .line 681
    iget-object v2, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->b:Ljava/lang/String;

    if-eqz v2, :cond_4

    return v1

    .line 683
    :cond_3
    iget-object v3, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->b:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    return v1

    .line 685
    :cond_4
    iget-object v2, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->c:Ljava/lang/String;

    if-nez v2, :cond_5

    .line 686
    iget-object v2, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->c:Ljava/lang/String;

    if-eqz v2, :cond_6

    return v1

    .line 688
    :cond_5
    iget-object v3, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->c:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    return v1

    .line 690
    :cond_6
    iget-object v2, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->f:Ljava/lang/String;

    if-nez v2, :cond_7

    .line 691
    iget-object v2, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->f:Ljava/lang/String;

    if-eqz v2, :cond_8

    return v1

    .line 693
    :cond_7
    iget-object v3, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->f:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    return v1

    .line 695
    :cond_8
    iget v2, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->d:I

    iget v3, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->d:I

    if-eq v2, v3, :cond_9

    return v1

    .line 697
    :cond_9
    iget v2, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->e:I

    iget v3, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->e:I

    if-eq v2, v3, :cond_a

    return v1

    .line 699
    :cond_a
    iget-object v2, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->a:Ljava/lang/String;

    if-nez v2, :cond_b

    .line 700
    iget-object v2, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->a:Ljava/lang/String;

    if-eqz v2, :cond_c

    return v1

    .line 702
    :cond_b
    iget-object v3, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c

    return v1

    .line 704
    :cond_c
    iget-object v2, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->l:Ljava/lang/String;

    if-nez v2, :cond_d

    .line 705
    iget-object v2, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->l:Ljava/lang/String;

    if-eqz v2, :cond_e

    return v1

    .line 707
    :cond_d
    iget-object v3, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->l:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e

    return v1

    .line 710
    :cond_e
    iget-object v2, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->m:Ljava/lang/String;

    if-nez v2, :cond_f

    .line 711
    iget-object v2, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->m:Ljava/lang/String;

    if-eqz v2, :cond_10

    return v1

    .line 713
    :cond_f
    iget-object v3, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->m:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10

    return v1

    .line 716
    :cond_10
    iget-object v2, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->h:Ljava/lang/String;

    if-nez v2, :cond_11

    .line 717
    iget-object v2, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->h:Ljava/lang/String;

    if-eqz v2, :cond_12

    return v1

    .line 719
    :cond_11
    iget-object v3, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->h:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12

    return v1

    .line 722
    :cond_12
    iget-boolean v2, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->g:Z

    iget-boolean v3, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->g:Z

    if-eq v2, v3, :cond_13

    return v1

    .line 725
    :cond_13
    iget-boolean v2, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->k:Z

    iget-boolean p1, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->k:Z

    if-eq v2, p1, :cond_14

    return v1

    .line 728
    :cond_14
    iget-object p1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->n:Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;

    iget p1, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;->value:I

    iget-object v2, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->n:Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;

    iget v2, v2, Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;->value:I

    if-eq p1, v2, :cond_15

    return v1

    :cond_15
    return v0
.end method

.method public getBuilding()Ljava/lang/String;
    .locals 1

    .line 349
    iget-object v0, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->h:Ljava/lang/String;

    return-object v0
.end method

.method public getCategory()Ljava/lang/String;
    .locals 2

    .line 395
    iget-object v0, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->b:Ljava/lang/String;

    if-eqz v0, :cond_1

    const-string v1, "00"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->b:Ljava/lang/String;

    const-string v1, "00|"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 398
    :cond_0
    iget-object v0, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->b:Ljava/lang/String;

    return-object v0

    .line 396
    :cond_1
    :goto_0
    invoke-static {}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->a()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getChannel()Ljava/lang/String;
    .locals 1

    .line 580
    iget-object v0, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->l:Ljava/lang/String;

    return-object v0
.end method

.method public getCity()Ljava/lang/String;
    .locals 1

    .line 412
    iget-object v0, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->c:Ljava/lang/String;

    return-object v0
.end method

.method public getCityLimit()Z
    .locals 1

    .line 483
    iget-boolean v0, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->g:Z

    return v0
.end method

.method public getLocation()Lcom/amap/api/services/core/LatLonPoint;
    .locals 1

    .line 511
    iget-object v0, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->j:Lcom/amap/api/services/core/LatLonPoint;

    return-object v0
.end method

.method public getPageNum()I
    .locals 1

    .line 422
    iget v0, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->d:I

    return v0
.end method

.method public getPageSize()I
    .locals 1

    .line 462
    iget v0, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->e:I

    return v0
.end method

.method public getPremium()Ljava/lang/String;
    .locals 1

    .line 609
    iget-object v0, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->m:Ljava/lang/String;

    return-object v0
.end method

.method protected getQueryLanguage()Ljava/lang/String;
    .locals 1

    .line 385
    iget-object v0, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->f:Ljava/lang/String;

    return-object v0
.end method

.method public getQueryString()Ljava/lang/String;
    .locals 1

    .line 369
    iget-object v0, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getShowFields()Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;
    .locals 1

    .line 548
    iget-object v0, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->n:Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    .line 649
    iget-object v0, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->b:Ljava/lang/String;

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

    .line 650
    iget-object v2, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->l:Ljava/lang/String;

    if-nez v2, :cond_1

    const/4 v2, 0x0

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 651
    iget-object v2, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->m:Ljava/lang/String;

    if-nez v2, :cond_2

    const/4 v2, 0x0

    goto :goto_2

    :cond_2
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_2
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 652
    iget-object v2, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->c:Ljava/lang/String;

    if-nez v2, :cond_3

    const/4 v2, 0x0

    goto :goto_3

    :cond_3
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_3
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 653
    iget-boolean v2, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->g:Z

    if-eqz v2, :cond_4

    const/16 v2, 0x4cf

    goto :goto_4

    :cond_4
    const/16 v2, 0x4d5

    :goto_4
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 654
    iget-object v2, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->f:Ljava/lang/String;

    if-nez v2, :cond_5

    const/4 v2, 0x0

    goto :goto_5

    :cond_5
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_5
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 655
    iget v2, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->d:I

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 656
    iget v2, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->e:I

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 657
    iget-object v2, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->a:Ljava/lang/String;

    if-nez v2, :cond_6

    const/4 v2, 0x0

    goto :goto_6

    :cond_6
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_6
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 658
    iget-object v2, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->h:Ljava/lang/String;

    if-nez v2, :cond_7

    goto :goto_7

    :cond_7
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_7
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 659
    iget-object v1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->n:Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;

    iget v1, v1, Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;->value:I

    rem-int/lit16 v1, v1, 0x400

    add-int/2addr v0, v1

    return v0
.end method

.method public isDistanceSort()Z
    .locals 1

    .line 493
    iget-boolean v0, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->i:Z

    return v0
.end method

.method public isSpecial()Z
    .locals 1

    .line 530
    iget-boolean v0, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->k:Z

    return v0
.end method

.method public queryEquals(Lcom/amap/api/services/poisearch/PoiSearchV2$Query;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    .line 627
    :cond_1
    iget-object v2, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->a:Ljava/lang/String;

    iget-object v3, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->a:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/amap/api/services/poisearch/PoiSearchV2;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->b:Ljava/lang/String;

    .line 628
    invoke-static {v2, v3}, Lcom/amap/api/services/poisearch/PoiSearchV2;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->f:Ljava/lang/String;

    iget-object v3, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->f:Ljava/lang/String;

    .line 629
    invoke-static {v2, v3}, Lcom/amap/api/services/poisearch/PoiSearchV2;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->c:Ljava/lang/String;

    iget-object v3, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->c:Ljava/lang/String;

    .line 630
    invoke-static {v2, v3}, Lcom/amap/api/services/poisearch/PoiSearchV2;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->h:Ljava/lang/String;

    iget-object v3, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->h:Ljava/lang/String;

    .line 631
    invoke-static {v2, v3}, Lcom/amap/api/services/poisearch/PoiSearchV2;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->l:Ljava/lang/String;

    iget-object v3, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->l:Ljava/lang/String;

    .line 632
    invoke-static {v2, v3}, Lcom/amap/api/services/poisearch/PoiSearchV2;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->m:Ljava/lang/String;

    iget-object v3, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->m:Ljava/lang/String;

    .line 633
    invoke-static {v2, v3}, Lcom/amap/api/services/poisearch/PoiSearchV2;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-boolean v2, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->g:Z

    iget-boolean v3, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->g:Z

    if-ne v2, v3, :cond_2

    iget v2, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->e:I

    iget v3, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->e:I

    if-ne v2, v3, :cond_2

    iget-boolean v2, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->i:Z

    iget-boolean v3, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->i:Z

    if-ne v2, v3, :cond_2

    iget-boolean v2, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->k:Z

    iget-boolean v3, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->k:Z

    if-ne v2, v3, :cond_2

    iget-object p1, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->n:Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;

    iget p1, p1, Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;->value:I

    iget-object v2, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->n:Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;

    iget v2, v2, Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;->value:I

    if-ne p1, v2, :cond_2

    return v1

    :cond_2
    return v0
.end method

.method public setBuilding(Ljava/lang/String;)V
    .locals 0

    .line 358
    iput-object p1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->h:Ljava/lang/String;

    return-void
.end method

.method public setChannel(Ljava/lang/String;)V
    .locals 0

    .line 570
    iput-object p1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->l:Ljava/lang/String;

    return-void
.end method

.method public setCityLimit(Z)V
    .locals 0

    .line 473
    iput-boolean p1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->g:Z

    return-void
.end method

.method public setDistanceSort(Z)V
    .locals 0

    .line 502
    iput-boolean p1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->i:Z

    return-void
.end method

.method public setLocation(Lcom/amap/api/services/core/LatLonPoint;)V
    .locals 0

    .line 520
    iput-object p1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->j:Lcom/amap/api/services/core/LatLonPoint;

    return-void
.end method

.method public setPageNum(I)V
    .locals 0

    if-gtz p1, :cond_0

    const/4 p1, 0x1

    .line 435
    :cond_0
    iput p1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->d:I

    return-void
.end method

.method public setPageSize(I)V
    .locals 1

    if-gtz p1, :cond_0

    const/16 p1, 0x14

    .line 447
    iput p1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->e:I

    return-void

    :cond_0
    const/16 v0, 0x1e

    if-le p1, v0, :cond_1

    .line 449
    iput v0, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->e:I

    return-void

    .line 451
    :cond_1
    iput p1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->e:I

    return-void
.end method

.method public setPremium(Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    .line 597
    :cond_0
    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->a()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->m:Ljava/lang/String;

    return-void
.end method

.method public setQueryLanguage(Ljava/lang/String;)V
    .locals 1

    const-string v0, "en"

    .line 377
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 378
    iput-object v0, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->f:Ljava/lang/String;

    return-void

    :cond_0
    const-string p1, "zh-CN"

    .line 380
    iput-object p1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->f:Ljava/lang/String;

    return-void
.end method

.method public setShowFields(Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;)V
    .locals 0

    if-nez p1, :cond_0

    .line 557
    new-instance p1, Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;

    invoke-direct {p1}, Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;-><init>()V

    iput-object p1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->n:Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;

    return-void

    .line 559
    :cond_0
    iput-object p1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->n:Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;

    return-void
.end method

.method public setSpecial(Z)V
    .locals 0

    .line 540
    iput-boolean p1, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->k:Z

    return-void
.end method
