.class final Lcom/amap/api/col/3sl/m$c;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Lcom/amap/api/col/3sl/eg$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/m;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "c"
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/m;


# direct methods
.method private constructor <init>(Lcom/amap/api/col/3sl/m;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/m$c;->a:Lcom/amap/api/col/3sl/m;

    .line 5945
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/amap/api/col/3sl/m;B)V
    .locals 0

    .line 5945
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/m$c;-><init>(Lcom/amap/api/col/3sl/m;)V

    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$c;->a:Lcom/amap/api/col/3sl/m;

    .line 5950
    iget-object v0, v0, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$c;->a:Lcom/amap/api/col/3sl/m;

    .line 5951
    iget-object v0, v0, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    iget-object v1, p0, Lcom/amap/api/col/3sl/m$c;->a:Lcom/amap/api/col/3sl/m;

    iget-object v1, v1, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    iget-object v1, v1, Lcom/amap/api/col/3sl/av;->floor_indexs:[I

    aget v1, v1, p1

    iput v1, v0, Lcom/amap/api/col/3sl/av;->activeFloorIndex:I

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$c;->a:Lcom/amap/api/col/3sl/m;

    .line 5952
    iget-object v0, v0, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    iget-object v1, p0, Lcom/amap/api/col/3sl/m$c;->a:Lcom/amap/api/col/3sl/m;

    iget-object v1, v1, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    iget-object v1, v1, Lcom/amap/api/col/3sl/av;->floor_names:[Ljava/lang/String;

    aget-object p1, v1, p1

    iput-object p1, v0, Lcom/amap/api/col/3sl/av;->activeFloorName:Ljava/lang/String;

    :try_start_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/m$c;->a:Lcom/amap/api/col/3sl/m;

    .line 5954
    iget-object v0, p1, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3sl/m;->setIndoorBuildingInfo(Lcom/amap/api/maps/model/IndoorBuildingInfo;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 5956
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    return-void
.end method
