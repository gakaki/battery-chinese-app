.class final Lcom/amap/api/col/3l/ef$1$1;
.super Ljava/lang/Object;
.source "IndoorFloorSwitchView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/ef$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:I

.field final synthetic c:Lcom/amap/api/col/3l/ef$1;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/ef$1;II)V
    .locals 0

    .line 141
    iput-object p1, p0, Lcom/amap/api/col/3l/ef$1$1;->c:Lcom/amap/api/col/3l/ef$1;

    iput p2, p0, Lcom/amap/api/col/3l/ef$1$1;->a:I

    iput p3, p0, Lcom/amap/api/col/3l/ef$1$1;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 144
    iget-object v0, p0, Lcom/amap/api/col/3l/ef$1$1;->c:Lcom/amap/api/col/3l/ef$1;

    iget-object v0, v0, Lcom/amap/api/col/3l/ef$1;->a:Lcom/amap/api/col/3l/ef;

    iget-object v1, p0, Lcom/amap/api/col/3l/ef$1$1;->c:Lcom/amap/api/col/3l/ef$1;

    iget-object v1, v1, Lcom/amap/api/col/3l/ef$1;->a:Lcom/amap/api/col/3l/ef;

    .line 145
    invoke-static {v1}, Lcom/amap/api/col/3l/ef;->a(Lcom/amap/api/col/3l/ef;)I

    move-result v1

    iget v2, p0, Lcom/amap/api/col/3l/ef$1$1;->a:I

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/amap/api/col/3l/ef$1$1;->c:Lcom/amap/api/col/3l/ef$1;

    iget-object v2, v2, Lcom/amap/api/col/3l/ef$1;->a:Lcom/amap/api/col/3l/ef;

    .line 146
    invoke-static {v2}, Lcom/amap/api/col/3l/ef;->b(Lcom/amap/api/col/3l/ef;)I

    move-result v2

    add-int/2addr v1, v2

    const/4 v2, 0x0

    .line 144
    invoke-virtual {v0, v2, v1}, Lcom/amap/api/col/3l/ef;->smoothScrollTo(II)V

    .line 147
    iget-object v0, p0, Lcom/amap/api/col/3l/ef$1$1;->c:Lcom/amap/api/col/3l/ef$1;

    iget-object v0, v0, Lcom/amap/api/col/3l/ef$1;->a:Lcom/amap/api/col/3l/ef;

    iget v1, p0, Lcom/amap/api/col/3l/ef$1$1;->b:I

    iget-object v2, p0, Lcom/amap/api/col/3l/ef$1$1;->c:Lcom/amap/api/col/3l/ef$1;

    iget-object v2, v2, Lcom/amap/api/col/3l/ef$1;->a:Lcom/amap/api/col/3l/ef;

    invoke-static {v2}, Lcom/amap/api/col/3l/ef;->c(Lcom/amap/api/col/3l/ef;)I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/amap/api/col/3l/ef;->b:I

    .line 148
    iget-object v0, p0, Lcom/amap/api/col/3l/ef$1$1;->c:Lcom/amap/api/col/3l/ef$1;

    iget-object v0, v0, Lcom/amap/api/col/3l/ef$1;->a:Lcom/amap/api/col/3l/ef;

    invoke-static {v0}, Lcom/amap/api/col/3l/ef;->d(Lcom/amap/api/col/3l/ef;)V

    return-void
.end method
