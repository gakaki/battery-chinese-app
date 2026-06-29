.class final Lcom/amap/api/col/s/am$a;
.super Ljava/lang/Object;
.source "RequestCacheControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/s/am;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field private a:Z

.field private b:J

.field private c:I

.field private d:D


# direct methods
.method constructor <init>()V
    .locals 2

    .line 157
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 159
    iput-boolean v0, p0, Lcom/amap/api/col/s/am$a;->a:Z

    const-wide/32 v0, 0x15180

    .line 162
    iput-wide v0, p0, Lcom/amap/api/col/s/am$a;->b:J

    const/16 v0, 0xa

    .line 165
    iput v0, p0, Lcom/amap/api/col/s/am$a;->c:I

    const-wide/16 v0, 0x0

    .line 168
    iput-wide v0, p0, Lcom/amap/api/col/s/am$a;->d:D

    return-void
.end method


# virtual methods
.method public final a(D)V
    .locals 0

    .line 199
    iput-wide p1, p0, Lcom/amap/api/col/s/am$a;->d:D

    return-void
.end method

.method public final a(I)V
    .locals 0

    .line 191
    iput p1, p0, Lcom/amap/api/col/s/am$a;->c:I

    return-void
.end method

.method public final a(J)V
    .locals 0

    .line 183
    iput-wide p1, p0, Lcom/amap/api/col/s/am$a;->b:J

    return-void
.end method

.method public final a(Z)V
    .locals 0

    .line 175
    iput-boolean p1, p0, Lcom/amap/api/col/s/am$a;->a:Z

    return-void
.end method

.method public final a()Z
    .locals 1

    .line 171
    iget-boolean v0, p0, Lcom/amap/api/col/s/am$a;->a:Z

    return v0
.end method

.method public final b()J
    .locals 2

    .line 179
    iget-wide v0, p0, Lcom/amap/api/col/s/am$a;->b:J

    return-wide v0
.end method

.method public final c()I
    .locals 1

    .line 187
    iget v0, p0, Lcom/amap/api/col/s/am$a;->c:I

    return v0
.end method

.method public final d()D
    .locals 2

    .line 195
    iget-wide v0, p0, Lcom/amap/api/col/s/am$a;->d:D

    return-wide v0
.end method
