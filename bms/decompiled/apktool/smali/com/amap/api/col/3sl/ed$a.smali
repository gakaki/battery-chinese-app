.class final Lcom/amap/api/col/3sl/ed$a;
.super Ljava/lang/Object;
.source "OverlayerStrategy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/ed;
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

.field final synthetic e:Lcom/amap/api/col/3sl/ed;


# direct methods
.method public constructor <init>(Lcom/amap/api/col/3sl/ed;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/ed$a;->e:Lcom/amap/api/col/3sl/ed;

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Lcom/amap/api/col/3sl/ed$a;->a:Ljava/lang/String;

    iput-object p4, p0, Lcom/amap/api/col/3sl/ed$a;->b:Ljava/lang/String;

    iput p2, p0, Lcom/amap/api/col/3sl/ed$a;->c:I

    .line 24
    new-instance p1, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object p1, p0, Lcom/amap/api/col/3sl/ed$a;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ed$a;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 28
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    return v0
.end method
