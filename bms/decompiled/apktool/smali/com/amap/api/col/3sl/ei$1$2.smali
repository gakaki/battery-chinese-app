.class final Lcom/amap/api/col/3sl/ei$1$2;
.super Ljava/lang/Object;
.source "MapOverlayViewGroup.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/ei$1;->invalidateCompassView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/ei$1;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/ei$1;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/ei$1$2;->a:Lcom/amap/api/col/3sl/ei$1;

    .line 164
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei$1$2;->a:Lcom/amap/api/col/3sl/ei$1;

    .line 167
    iget-object v0, v0, Lcom/amap/api/col/3sl/ei$1;->a:Lcom/amap/api/col/3sl/ei;

    invoke-static {v0}, Lcom/amap/api/col/3sl/ei;->b(Lcom/amap/api/col/3sl/ei;)Lcom/amap/api/col/3sl/ef;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ef;->b()V

    return-void
.end method
