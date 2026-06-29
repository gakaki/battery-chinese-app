.class final Lcom/amap/api/col/3sl/eg$1;
.super Ljava/lang/Object;
.source "IndoorFloorSwitchView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/eg;->a(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/eg;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/eg;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/eg$1;->a:Lcom/amap/api/col/3sl/eg;

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/amap/api/col/3sl/eg$1;->a:Lcom/amap/api/col/3sl/eg;

    .line 126
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/eg;->getScrollY()I

    move-result v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/eg$1;->a:Lcom/amap/api/col/3sl/eg;

    .line 127
    invoke-static {v1}, Lcom/amap/api/col/3sl/eg;->a(Lcom/amap/api/col/3sl/eg;)I

    move-result v1

    sub-int/2addr v1, v0

    if-nez v1, :cond_3

    iget-object v0, p0, Lcom/amap/api/col/3sl/eg$1;->a:Lcom/amap/api/col/3sl/eg;

    .line 129
    invoke-static {v0}, Lcom/amap/api/col/3sl/eg;->b(Lcom/amap/api/col/3sl/eg;)I

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/eg$1;->a:Lcom/amap/api/col/3sl/eg;

    .line 132
    invoke-static {v0}, Lcom/amap/api/col/3sl/eg;->a(Lcom/amap/api/col/3sl/eg;)I

    move-result v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/eg$1;->a:Lcom/amap/api/col/3sl/eg;

    invoke-static {v1}, Lcom/amap/api/col/3sl/eg;->b(Lcom/amap/api/col/3sl/eg;)I

    move-result v1

    rem-int/2addr v0, v1

    iget-object v1, p0, Lcom/amap/api/col/3sl/eg$1;->a:Lcom/amap/api/col/3sl/eg;

    .line 133
    invoke-static {v1}, Lcom/amap/api/col/3sl/eg;->a(Lcom/amap/api/col/3sl/eg;)I

    move-result v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/eg$1;->a:Lcom/amap/api/col/3sl/eg;

    invoke-static {v2}, Lcom/amap/api/col/3sl/eg;->b(Lcom/amap/api/col/3sl/eg;)I

    move-result v2

    div-int/2addr v1, v2

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/eg$1;->a:Lcom/amap/api/col/3sl/eg;

    .line 135
    invoke-static {v0}, Lcom/amap/api/col/3sl/eg;->c(Lcom/amap/api/col/3sl/eg;)I

    move-result v2

    add-int/2addr v1, v2

    iput v1, v0, Lcom/amap/api/col/3sl/eg;->b:I

    iget-object v0, p0, Lcom/amap/api/col/3sl/eg$1;->a:Lcom/amap/api/col/3sl/eg;

    .line 137
    invoke-static {v0}, Lcom/amap/api/col/3sl/eg;->d(Lcom/amap/api/col/3sl/eg;)V

    return-void

    :cond_1
    iget-object v2, p0, Lcom/amap/api/col/3sl/eg$1;->a:Lcom/amap/api/col/3sl/eg;

    .line 140
    invoke-static {v2}, Lcom/amap/api/col/3sl/eg;->b(Lcom/amap/api/col/3sl/eg;)I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    if-le v0, v2, :cond_2

    iget-object v2, p0, Lcom/amap/api/col/3sl/eg$1;->a:Lcom/amap/api/col/3sl/eg;

    .line 141
    new-instance v3, Lcom/amap/api/col/3sl/eg$1$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/amap/api/col/3sl/eg$1$1;-><init>(Lcom/amap/api/col/3sl/eg$1;II)V

    invoke-virtual {v2, v3}, Lcom/amap/api/col/3sl/eg;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_2
    iget-object v2, p0, Lcom/amap/api/col/3sl/eg$1;->a:Lcom/amap/api/col/3sl/eg;

    .line 152
    new-instance v3, Lcom/amap/api/col/3sl/eg$1$2;

    invoke-direct {v3, p0, v0, v1}, Lcom/amap/api/col/3sl/eg$1$2;-><init>(Lcom/amap/api/col/3sl/eg$1;II)V

    invoke-virtual {v2, v3}, Lcom/amap/api/col/3sl/eg;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/eg$1;->a:Lcom/amap/api/col/3sl/eg;

    .line 166
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/eg;->getScrollY()I

    move-result v1

    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/eg;->a(Lcom/amap/api/col/3sl/eg;I)I

    iget-object v0, p0, Lcom/amap/api/col/3sl/eg$1;->a:Lcom/amap/api/col/3sl/eg;

    .line 167
    invoke-static {v0}, Lcom/amap/api/col/3sl/eg;->e(Lcom/amap/api/col/3sl/eg;)Ljava/lang/Runnable;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/eg$1;->a:Lcom/amap/api/col/3sl/eg;

    .line 168
    invoke-static {v2}, Lcom/amap/api/col/3sl/eg;->f(Lcom/amap/api/col/3sl/eg;)I

    move-result v2

    int-to-long v2, v2

    .line 167
    invoke-virtual {v0, v1, v2, v3}, Lcom/amap/api/col/3sl/eg;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
