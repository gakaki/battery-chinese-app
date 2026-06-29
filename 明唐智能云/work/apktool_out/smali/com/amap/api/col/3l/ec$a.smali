.class final Lcom/amap/api/col/3l/ec$a;
.super Ljava/lang/Object;
.source "OverlayerStrategy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/ec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field a:Ljava/lang/String;

.field b:Ljava/lang/String;

.field c:I

.field final d:Ljava/util/concurrent/atomic/AtomicInteger;

.field final synthetic e:Lcom/amap/api/col/3l/ec;


# direct methods
.method public constructor <init>(Lcom/amap/api/col/3l/ec;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 20
    iput-object p1, p0, Lcom/amap/api/col/3l/ec$a;->e:Lcom/amap/api/col/3l/ec;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p1, ""

    .line 15
    iput-object p1, p0, Lcom/amap/api/col/3l/ec$a;->a:Ljava/lang/String;

    .line 16
    iput-object p1, p0, Lcom/amap/api/col/3l/ec$a;->b:Ljava/lang/String;

    .line 21
    iput-object p3, p0, Lcom/amap/api/col/3l/ec$a;->a:Ljava/lang/String;

    .line 22
    iput-object p4, p0, Lcom/amap/api/col/3l/ec$a;->b:Ljava/lang/String;

    .line 23
    iput p2, p0, Lcom/amap/api/col/3l/ec$a;->c:I

    .line 24
    new-instance p1, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object p1, p0, Lcom/amap/api/col/3l/ec$a;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/amap/api/col/3l/ec$a;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    return v0
.end method
