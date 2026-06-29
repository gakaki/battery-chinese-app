.class public Lcom/amap/api/col/3l/kq;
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

    .line 13
    iput-wide v0, p0, Lcom/amap/api/col/3l/kq;->b:J

    .line 14
    iput-wide v0, p0, Lcom/amap/api/col/3l/kq;->c:J

    const-wide/16 v0, 0x0

    .line 15
    iput-wide v0, p0, Lcom/amap/api/col/3l/kq;->d:D

    .line 16
    iput-wide v0, p0, Lcom/amap/api/col/3l/kq;->e:D

    .line 17
    iput-wide v0, p0, Lcom/amap/api/col/3l/kq;->f:D

    const/4 v0, 0x0

    .line 18
    iput v0, p0, Lcom/amap/api/col/3l/kq;->g:F

    .line 19
    iput v0, p0, Lcom/amap/api/col/3l/kq;->h:F

    .line 20
    iput v0, p0, Lcom/amap/api/col/3l/kq;->i:F

    const/4 v0, 0x0

    .line 21
    iput-boolean v0, p0, Lcom/amap/api/col/3l/kq;->j:Z

    .line 24
    iput-object p1, p0, Lcom/amap/api/col/3l/kq;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Lcom/amap/api/col/3l/kq;)D
    .locals 8

    if-eqz p1, :cond_0

    .line 29
    iget-wide v0, p0, Lcom/amap/api/col/3l/kq;->e:D

    iget-wide v2, p0, Lcom/amap/api/col/3l/kq;->d:D

    iget-wide v4, p1, Lcom/amap/api/col/3l/kq;->e:D

    iget-wide v6, p1, Lcom/amap/api/col/3l/kq;->d:D

    invoke-static/range {v0 .. v7}, Lcom/amap/api/col/3l/lb;->a(DDDD)D

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method
