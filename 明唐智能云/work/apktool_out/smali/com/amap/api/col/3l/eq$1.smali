.class final Lcom/amap/api/col/3l/eq$1;
.super Ljava/lang/Object;
.source "OfflineDownloadedAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/eq;->getChildView(IIZLandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/maps/offlinemap/OfflineMapCity;

.field final synthetic b:Lcom/amap/api/col/3l/eq;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/eq;Lcom/amap/api/maps/offlinemap/OfflineMapCity;)V
    .locals 0

    .line 165
    iput-object p1, p0, Lcom/amap/api/col/3l/eq$1;->b:Lcom/amap/api/col/3l/eq;

    iput-object p2, p0, Lcom/amap/api/col/3l/eq$1;->a:Lcom/amap/api/maps/offlinemap/OfflineMapCity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1

    .line 168
    iget-object p1, p0, Lcom/amap/api/col/3l/eq$1;->b:Lcom/amap/api/col/3l/eq;

    invoke-static {p1}, Lcom/amap/api/col/3l/eq;->a(Lcom/amap/api/col/3l/eq;)Lcom/amap/api/col/3l/ex;

    move-result-object p1

    iget-object v0, p0, Lcom/amap/api/col/3l/eq$1;->a:Lcom/amap/api/maps/offlinemap/OfflineMapCity;

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3l/ex;->a(Lcom/amap/api/maps/offlinemap/OfflineMapCity;)V

    return-void
.end method
