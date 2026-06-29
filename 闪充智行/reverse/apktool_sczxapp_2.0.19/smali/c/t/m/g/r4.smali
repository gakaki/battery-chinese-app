.class public abstract Lc/t/m/g/r4;
.super Ljava/lang/Object;
.source "TML"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public a:J

.field public b:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lc/t/m/g/r4;->a:J

    return-wide v0
.end method

.method public a(J)V
    .locals 0

    return-void
.end method

.method public b()J
    .locals 2

    .line 2
    iget-wide v0, p0, Lc/t/m/g/r4;->b:J

    return-wide v0
.end method

.method public b(J)V
    .locals 0

    .line 1
    iput-wide p1, p0, Lc/t/m/g/r4;->a:J

    return-void
.end method

.method public abstract c()V
.end method

.method public c(J)V
    .locals 0

    .line 1
    iput-wide p1, p0, Lc/t/m/g/r4;->b:J

    return-void
.end method

.method public run()V
    .locals 4

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lc/t/m/g/r4;->a:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lc/t/m/g/r4;->b:J

    .line 2
    invoke-virtual {p0}, Lc/t/m/g/r4;->c()V

    return-void
.end method
