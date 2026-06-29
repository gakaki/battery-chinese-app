.class final Lcom/amap/api/maps/model/MVTTileProvider$a;
.super Lcom/amap/api/col/3l/df;
.source "MVTTileProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/maps/model/MVTTileProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field a:Ljava/lang/String;

.field final synthetic b:Lcom/amap/api/maps/model/MVTTileProvider;


# direct methods
.method public constructor <init>(Lcom/amap/api/maps/model/MVTTileProvider;Ljava/lang/String;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/amap/api/maps/model/MVTTileProvider$a;->b:Lcom/amap/api/maps/model/MVTTileProvider;

    .line 81
    invoke-direct {p0}, Lcom/amap/api/col/3l/df;-><init>()V

    const/4 p1, 0x0

    .line 82
    iput-boolean p1, p0, Lcom/amap/api/maps/model/MVTTileProvider$a;->isPostFlag:Z

    .line 83
    iput-object p2, p0, Lcom/amap/api/maps/model/MVTTileProvider$a;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getURL()Ljava/lang/String;
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/amap/api/maps/model/MVTTileProvider$a;->a:Ljava/lang/String;

    return-object v0
.end method
