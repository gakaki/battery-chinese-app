.class final Lcom/amap/api/col/3l/l$4;
.super Lcom/amap/api/col/3l/l$a;
.source "AMapDelegateImp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/l;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/l;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/l;)V
    .locals 0

    .line 878
    iput-object p1, p0, Lcom/amap/api/col/3l/l$4;->a:Lcom/amap/api/col/3l/l;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/l$a;-><init>(B)V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 881
    invoke-super {p0}, Lcom/amap/api/col/3l/l$a;->run()V

    .line 883
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l$4;->a:Lcom/amap/api/col/3l/l;

    iget-object v1, p0, Lcom/amap/api/col/3l/l$4;->i:[B

    iget-object v2, p0, Lcom/amap/api/col/3l/l$4;->j:Lcom/amap/api/maps/model/MyTrafficStyle;

    invoke-virtual {v0, v1, v2}, Lcom/amap/api/col/3l/l;->setTrafficStyleWithTexture([BLcom/amap/api/maps/model/MyTrafficStyle;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 885
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method
