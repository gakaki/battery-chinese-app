.class final Lcom/amap/api/col/3l/l$41;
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

    .line 810
    iput-object p1, p0, Lcom/amap/api/col/3l/l$41;->a:Lcom/amap/api/col/3l/l;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/l$a;-><init>(B)V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 813
    invoke-super {p0}, Lcom/amap/api/col/3l/l$a;->run()V

    .line 814
    iget-object v0, p0, Lcom/amap/api/col/3l/l$41;->a:Lcom/amap/api/col/3l/l;

    iget v1, p0, Lcom/amap/api/col/3l/l$41;->f:I

    iget-boolean v2, p0, Lcom/amap/api/col/3l/l$41;->c:Z

    invoke-virtual {v0, v1, v2}, Lcom/amap/api/col/3l/l;->a(IZ)V

    return-void
.end method
