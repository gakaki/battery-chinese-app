.class public Lcom/amap/api/col/3sl/nq;
.super Ljava/lang/Object;
.source "AmapLocation.java"


# instance fields
.field public a:Ljava/lang/String;

.field public b:J

.field public c:J

.field public d:D

.field public e:D

.field public f:D

.field public g:F

.field public h:F

.field public i:F

.field public j:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/amap/api/col/3sl/nq;->b:J

    iput-wide v0, p0, Lcom/amap/api/col/3sl/nq;->c:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/amap/api/col/3sl/nq;->d:D

    iput-wide v0, p0, Lcom/amap/api/col/3sl/nq;->e:D

    iput-wide v0, p0, Lcom/amap/api/col/3sl/nq;->f:D

    const/4 v0, 0x0

    iput v0, p0, Lcom/amap/api/col/3sl/nq;->g:F

    iput v0, p0, Lcom/amap/api/col/3sl/nq;->h:F

    iput v0, p0, Lcom/amap/api/col/3sl/nq;->i:F

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/nq;->j:Z

    iput-object p1, p0, Lcom/amap/api/col/3sl/nq;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Lcom/amap/api/col/3sl/nq;)D
    .locals 8

    if-eqz p1, :cond_0

    iget-wide v0, p0, Lcom/amap/api/col/3sl/nq;->e:D

    iget-wide v2, p0, Lcom/amap/api/col/3sl/nq;->d:D

    .line 29
    iget-wide v4, p1, Lcom/amap/api/col/3sl/nq;->e:D

    iget-wide v6, p1, Lcom/amap/api/col/3sl/nq;->d:D

    invoke-static/range {v0 .. v7}, Lcom/amap/api/col/3sl/ob;->a(DDDD)D

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method
