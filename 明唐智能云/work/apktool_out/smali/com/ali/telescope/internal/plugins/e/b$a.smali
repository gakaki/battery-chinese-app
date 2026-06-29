.class public Lcom/ali/telescope/internal/plugins/e/b$a;
.super Ljava/lang/Object;
.source "LoadTimeCalculate.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/e/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic b:Lcom/ali/telescope/internal/plugins/e/b;


# direct methods
.method public constructor <init>(Lcom/ali/telescope/internal/plugins/e/b;)V
    .locals 0

    .line 998
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b$a;->b:Lcom/ali/telescope/internal/plugins/e/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doFrame(J)V
    .locals 5

    .line 1002
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b$a;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-object p1, p1, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/e;

    if-eqz p1, :cond_2

    .line 1003
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide p1

    .line 1004
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$a;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->O:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->O:I

    .line 1005
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$a;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-wide v0, v0, Lcom/ali/telescope/internal/plugins/e/b;->t:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 1006
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$a;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iput-wide p1, v0, Lcom/ali/telescope/internal/plugins/e/b;->t:J

    .line 1008
    :cond_0
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$a;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-wide v0, v0, Lcom/ali/telescope/internal/plugins/e/b;->u:J

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    .line 1009
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$a;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-wide v0, v0, Lcom/ali/telescope/internal/plugins/e/b;->u:J

    sub-long v0, p1, v0

    long-to-float v0, v0

    const v1, 0x49742400    # 1000000.0f

    div-float/2addr v0, v1

    .line 1010
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/b$a;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-object v1, v1, Lcom/ali/telescope/internal/plugins/e/b;->a:[S

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/b$a;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-short v1, v1, Lcom/ali/telescope/internal/plugins/e/b;->m:S

    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/e/b$a;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-object v2, v2, Lcom/ali/telescope/internal/plugins/e/b;->a:[S

    array-length v2, v2

    if-ge v1, v2, :cond_1

    .line 1011
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/b$a;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-object v1, v1, Lcom/ali/telescope/internal/plugins/e/b;->a:[S

    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/e/b$a;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-short v2, v2, Lcom/ali/telescope/internal/plugins/e/b;->m:S

    float-to-int v0, v0

    int-to-short v0, v0

    aput-short v0, v1, v2

    .line 1012
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$a;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-short v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->m:S

    add-int/lit8 v1, v1, 0x1

    int-to-short v1, v1

    iput-short v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->m:S

    .line 1016
    :cond_1
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/b$a;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-object v1, v1, Lcom/ali/telescope/internal/plugins/e/b;->b:Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 1017
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$a;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iput-wide p1, v0, Lcom/ali/telescope/internal/plugins/e/b;->u:J

    :cond_2
    return-void
.end method
