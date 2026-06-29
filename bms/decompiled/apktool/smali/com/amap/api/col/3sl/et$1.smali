.class final Lcom/amap/api/col/3sl/et$1;
.super Ljava/lang/Object;
.source "OfflineDownloadedAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/et;->getChildView(IIZLandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/maps/offlinemap/OfflineMapCity;

.field final synthetic b:Lcom/amap/api/col/3sl/et;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/et;Lcom/amap/api/maps/offlinemap/OfflineMapCity;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/et$1;->b:Lcom/amap/api/col/3sl/et;

    iput-object p2, p0, Lcom/amap/api/col/3sl/et$1;->a:Lcom/amap/api/maps/offlinemap/OfflineMapCity;

    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/amap/api/col/3sl/et$1;->b:Lcom/amap/api/col/3sl/et;

    .line 168
    invoke-static {p1}, Lcom/amap/api/col/3sl/et;->a(Lcom/amap/api/col/3sl/et;)Lcom/amap/api/col/3sl/fa;

    move-result-object p1

    iget-object v0, p0, Lcom/amap/api/col/3sl/et$1;->a:Lcom/amap/api/maps/offlinemap/OfflineMapCity;

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3sl/fa;->a(Lcom/amap/api/maps/offlinemap/OfflineMapCity;)V

    return-void
.end method
