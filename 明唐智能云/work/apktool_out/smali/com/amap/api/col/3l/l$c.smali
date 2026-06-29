.class final Lcom/amap/api/col/3l/l$c;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Lcom/amap/api/col/3l/ef$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/l;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "c"
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/l;


# direct methods
.method private constructor <init>(Lcom/amap/api/col/3l/l;)V
    .locals 0

    .line 5931
    iput-object p1, p0, Lcom/amap/api/col/3l/l$c;->a:Lcom/amap/api/col/3l/l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/amap/api/col/3l/l;B)V
    .locals 0

    .line 5931
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/l$c;-><init>(Lcom/amap/api/col/3l/l;)V

    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 2

    .line 5936
    iget-object v0, p0, Lcom/amap/api/col/3l/l$c;->a:Lcom/amap/api/col/3l/l;

    iget-object v0, v0, Lcom/amap/api/col/3l/l;->c:Lcom/amap/api/col/3l/au;

    if-eqz v0, :cond_0

    .line 5937
    iget-object v0, p0, Lcom/amap/api/col/3l/l$c;->a:Lcom/amap/api/col/3l/l;

    iget-object v0, v0, Lcom/amap/api/col/3l/l;->c:Lcom/amap/api/col/3l/au;

    iget-object v1, p0, Lcom/amap/api/col/3l/l$c;->a:Lcom/amap/api/col/3l/l;

    iget-object v1, v1, Lcom/amap/api/col/3l/l;->c:Lcom/amap/api/col/3l/au;

    iget-object v1, v1, Lcom/amap/api/col/3l/au;->floor_indexs:[I

    aget v1, v1, p1

    iput v1, v0, Lcom/amap/api/col/3l/au;->activeFloorIndex:I

    .line 5938
    iget-object v0, p0, Lcom/amap/api/col/3l/l$c;->a:Lcom/amap/api/col/3l/l;

    iget-object v0, v0, Lcom/amap/api/col/3l/l;->c:Lcom/amap/api/col/3l/au;

    iget-object v1, p0, Lcom/amap/api/col/3l/l$c;->a:Lcom/amap/api/col/3l/l;

    iget-object v1, v1, Lcom/amap/api/col/3l/l;->c:Lcom/amap/api/col/3l/au;

    iget-object v1, v1, Lcom/amap/api/col/3l/au;->floor_names:[Ljava/lang/String;

    aget-object p1, v1, p1

    iput-object p1, v0, Lcom/amap/api/col/3l/au;->activeFloorName:Ljava/lang/String;

    .line 5940
    :try_start_0
    iget-object p1, p0, Lcom/amap/api/col/3l/l$c;->a:Lcom/amap/api/col/3l/l;

    iget-object v0, p0, Lcom/amap/api/col/3l/l$c;->a:Lcom/amap/api/col/3l/l;

    iget-object v0, v0, Lcom/amap/api/col/3l/l;->c:Lcom/amap/api/col/3l/au;

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3l/l;->setIndoorBuildingInfo(Lcom/amap/api/maps/model/IndoorBuildingInfo;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 5942
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    return-void
.end method
