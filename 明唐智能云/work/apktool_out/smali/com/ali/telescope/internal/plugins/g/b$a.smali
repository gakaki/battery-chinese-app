.class public Lcom/ali/telescope/internal/plugins/g/b$a;
.super Ljava/lang/Object;
.source "SmoothPlugin.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/g/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/ali/telescope/internal/plugins/g/b;

.field as:I


# direct methods
.method public constructor <init>(Lcom/ali/telescope/internal/plugins/g/b;)V
    .locals 0

    .line 826
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 827
    iput p1, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->as:I

    return-void
.end method


# virtual methods
.method public doFrame(J)V
    .locals 8

    .line 831
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iput-wide p1, v0, Lcom/ali/telescope/internal/plugins/g/b;->r:J

    .line 832
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide p1

    .line 833
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget v1, v0, Lcom/ali/telescope/internal/plugins/g/b;->O:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, v0, Lcom/ali/telescope/internal/plugins/g/b;->O:I

    .line 834
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-wide v0, v0, Lcom/ali/telescope/internal/plugins/g/b;->u:J

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-lez v5, :cond_4

    .line 835
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-wide v0, v0, Lcom/ali/telescope/internal/plugins/g/b;->u:J

    sub-long v0, p1, v0

    long-to-float v0, v0

    const v1, 0x49742400    # 1000000.0f

    div-float/2addr v0, v1

    const v1, 0x4185999a    # 16.7f

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_0

    .line 837
    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget v4, v3, Lcom/ali/telescope/internal/plugins/g/b;->N:I

    add-int/2addr v4, v2

    iput v4, v3, Lcom/ali/telescope/internal/plugins/g/b;->N:I

    .line 838
    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget v4, v3, Lcom/ali/telescope/internal/plugins/g/b;->P:I

    int-to-float v4, v4

    const v5, 0x4184cccd    # 16.6f

    sub-float v5, v0, v5

    add-float/2addr v4, v5

    float-to-int v4, v4

    iput v4, v3, Lcom/ali/telescope/internal/plugins/g/b;->P:I

    .line 840
    :cond_0
    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-object v3, v3, Lcom/ali/telescope/internal/plugins/g/b;->a:[S

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-short v3, v3, Lcom/ali/telescope/internal/plugins/g/b;->m:S

    iget-object v4, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-object v4, v4, Lcom/ali/telescope/internal/plugins/g/b;->a:[S

    array-length v4, v4

    if-ge v3, v4, :cond_1

    .line 841
    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-object v3, v3, Lcom/ali/telescope/internal/plugins/g/b;->a:[S

    iget-object v4, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-short v4, v4, Lcom/ali/telescope/internal/plugins/g/b;->m:S

    float-to-int v5, v0

    int-to-short v5, v5

    aput-short v5, v3, v4

    .line 842
    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-short v4, v3, Lcom/ali/telescope/internal/plugins/g/b;->m:S

    add-int/2addr v4, v2

    int-to-short v4, v4

    iput-short v4, v3, Lcom/ali/telescope/internal/plugins/g/b;->m:S

    .line 844
    :cond_1
    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-wide v3, v3, Lcom/ali/telescope/internal/plugins/g/b;->K:J

    float-to-long v5, v0

    cmp-long v7, v3, v5

    if-gez v7, :cond_2

    .line 845
    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iput-wide v5, v3, Lcom/ali/telescope/internal/plugins/g/b;->K:J

    :cond_2
    if-ltz v1, :cond_4

    float-to-int v0, v0

    .line 848
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget v1, v1, Lcom/ali/telescope/internal/plugins/g/b;->ar:I

    div-int/2addr v0, v1

    sub-int/2addr v0, v2

    .line 849
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-object v1, v1, Lcom/ali/telescope/internal/plugins/g/b;->b:[I

    array-length v1, v1

    sub-int/2addr v1, v2

    if-le v0, v1, :cond_3

    .line 850
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/g/b;->b:[I

    array-length v0, v0

    sub-int/2addr v0, v2

    :cond_3
    if-ltz v0, :cond_4

    .line 853
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-object v1, v1, Lcom/ali/telescope/internal/plugins/g/b;->b:[I

    aget v3, v1, v0

    add-int/2addr v3, v2

    aput v3, v1, v0

    .line 866
    :cond_4
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iput-wide p1, v0, Lcom/ali/telescope/internal/plugins/g/b;->u:J

    .line 867
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-boolean p1, p1, Lcom/ali/telescope/internal/plugins/g/b;->L:Z

    if-eqz p1, :cond_7

    .line 868
    iget p1, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->as:I

    add-int/2addr p1, v2

    iput p1, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->as:I

    .line 869
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget p2, p2, Lcom/ali/telescope/internal/plugins/g/b;->ai:I

    sub-int/2addr p1, p2

    const/4 p2, 0x2

    const-string v0, "SmoothPlugin"

    if-ge p1, p2, :cond_5

    const/4 p2, -0x2

    if-gt p1, p2, :cond_6

    :cond_5
    new-array p2, v2, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 871
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u505c\u6b62\u6ed1\u52a8\u7edf\u8ba1 , stopFrame="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, p2, v1

    invoke-static {v0, p2}, Lcom/ali/telescope/util/TelescopeLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 872
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    invoke-virtual {p2}, Lcom/ali/telescope/internal/plugins/g/b;->q()V

    .line 874
    :cond_6
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    const-wide/32 v5, 0xf4240

    div-long/2addr v3, v5

    if-ne p1, v2, :cond_7

    .line 875
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-wide p1, p1, Lcom/ali/telescope/internal/plugins/g/b;->E:J

    sub-long p1, v3, p1

    const-wide/16 v1, 0x2710

    cmp-long v5, p1, v1

    if-lez v5, :cond_7

    .line 876
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iput-wide v3, p1, Lcom/ali/telescope/internal/plugins/g/b;->E:J

    const-string p1, "\u754c\u9762\u6709\u4e0d\u505c\u7684\u5237\u65b0\uff0c\u53ef\u80fd\u6709\u89c6\u9891\u6216\u8005\u52a8\u753b!"

    .line 877
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/ali/telescope/util/TelescopeLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 878
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    invoke-virtual {p1}, Lcom/ali/telescope/internal/plugins/g/b;->q()V

    .line 881
    :cond_7
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-boolean p1, p1, Lcom/ali/telescope/internal/plugins/g/b;->O:Z

    if-nez p1, :cond_8

    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-boolean p1, p1, Lcom/ali/telescope/internal/plugins/g/b;->L:Z

    if-eqz p1, :cond_9

    .line 882
    :cond_8
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/g/b$a;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-object p2, p2, Lcom/ali/telescope/internal/plugins/g/b;->a:Lcom/ali/telescope/internal/plugins/g/b$a;

    invoke-virtual {p1, p2}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    :cond_9
    return-void
.end method
