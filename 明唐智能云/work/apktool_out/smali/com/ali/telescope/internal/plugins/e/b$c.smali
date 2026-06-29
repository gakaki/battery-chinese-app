.class public Lcom/ali/telescope/internal/plugins/e/b$c;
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
    name = "c"
.end annotation


# instance fields
.field final synthetic b:Lcom/ali/telescope/internal/plugins/e/b;


# direct methods
.method public constructor <init>(Lcom/ali/telescope/internal/plugins/e/b;)V
    .locals 0

    .line 977
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b$c;->b:Lcom/ali/telescope/internal/plugins/e/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doFrame(J)V
    .locals 4

    .line 981
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b$c;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-boolean p1, p1, Lcom/ali/telescope/internal/plugins/e/b;->B:Z

    if-eqz p1, :cond_1

    .line 982
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b$c;->b:Lcom/ali/telescope/internal/plugins/e/b;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/ali/telescope/internal/plugins/e/b;->B:Z

    .line 984
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b$c;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-wide v2, p1, Lcom/ali/telescope/internal/plugins/e/b;->r:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    .line 985
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b$c;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-wide v2, p1, Lcom/ali/telescope/internal/plugins/e/b;->q:J

    cmp-long p1, v2, v0

    if-gez p1, :cond_0

    .line 986
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b$c;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iput-wide v0, p1, Lcom/ali/telescope/internal/plugins/e/b;->q:J

    .line 988
    :cond_0
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b$c;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-wide v2, p1, Lcom/ali/telescope/internal/plugins/e/b;->p:J

    add-long/2addr v2, v0

    iput-wide v2, p1, Lcom/ali/telescope/internal/plugins/e/b;->p:J

    .line 989
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ali/telescope/data/DeviceInfoManager;->getApiLevel()I

    move-result p1

    const/16 v0, 0x10

    if-lt p1, v0, :cond_1

    .line 990
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b$c;->b:Lcom/ali/telescope/internal/plugins/e/b;

    invoke-virtual {p1, p2}, Lcom/ali/telescope/internal/plugins/e/b;->a(Z)V

    :cond_1
    return-void
.end method
