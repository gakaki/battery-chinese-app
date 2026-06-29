.class final Lcom/amap/api/col/3sl/eg$1$2;
.super Ljava/lang/Object;
.source "IndoorFloorSwitchView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/eg$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:I

.field final synthetic c:Lcom/amap/api/col/3sl/eg$1;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/eg$1;II)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/eg$1$2;->c:Lcom/amap/api/col/3sl/eg$1;

    iput p2, p0, Lcom/amap/api/col/3sl/eg$1$2;->a:I

    iput p3, p0, Lcom/amap/api/col/3sl/eg$1$2;->b:I

    .line 152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/eg$1$2;->c:Lcom/amap/api/col/3sl/eg$1;

    .line 155
    iget-object v0, v0, Lcom/amap/api/col/3sl/eg$1;->a:Lcom/amap/api/col/3sl/eg;

    iget-object v1, p0, Lcom/amap/api/col/3sl/eg$1$2;->c:Lcom/amap/api/col/3sl/eg$1;

    iget-object v1, v1, Lcom/amap/api/col/3sl/eg$1;->a:Lcom/amap/api/col/3sl/eg;

    .line 156
    invoke-static {v1}, Lcom/amap/api/col/3sl/eg;->a(Lcom/amap/api/col/3sl/eg;)I

    move-result v1

    iget v2, p0, Lcom/amap/api/col/3sl/eg$1$2;->a:I

    sub-int/2addr v1, v2

    const/4 v2, 0x0

    .line 155
    invoke-virtual {v0, v2, v1}, Lcom/amap/api/col/3sl/eg;->smoothScrollTo(II)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/eg$1$2;->c:Lcom/amap/api/col/3sl/eg$1;

    .line 157
    iget-object v0, v0, Lcom/amap/api/col/3sl/eg$1;->a:Lcom/amap/api/col/3sl/eg;

    iget v1, p0, Lcom/amap/api/col/3sl/eg$1$2;->b:I

    iget-object v2, p0, Lcom/amap/api/col/3sl/eg$1$2;->c:Lcom/amap/api/col/3sl/eg$1;

    iget-object v2, v2, Lcom/amap/api/col/3sl/eg$1;->a:Lcom/amap/api/col/3sl/eg;

    invoke-static {v2}, Lcom/amap/api/col/3sl/eg;->c(Lcom/amap/api/col/3sl/eg;)I

    move-result v2

    add-int/2addr v1, v2

    iput v1, v0, Lcom/amap/api/col/3sl/eg;->b:I

    iget-object v0, p0, Lcom/amap/api/col/3sl/eg$1$2;->c:Lcom/amap/api/col/3sl/eg$1;

    .line 158
    iget-object v0, v0, Lcom/amap/api/col/3sl/eg$1;->a:Lcom/amap/api/col/3sl/eg;

    invoke-static {v0}, Lcom/amap/api/col/3sl/eg;->d(Lcom/amap/api/col/3sl/eg;)V

    return-void
.end method
