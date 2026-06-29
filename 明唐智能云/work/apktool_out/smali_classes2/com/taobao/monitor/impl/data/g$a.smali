.class Lcom/taobao/monitor/impl/data/g$a;
.super Ljava/lang/Object;
.source "LineTreeCalculator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/taobao/monitor/impl/data/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static a:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lcom/taobao/monitor/impl/data/g$a;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field direction:I

.field end:I

.field start:I

.field x:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 187
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    sput-object v0, Lcom/taobao/monitor/impl/data/g$a;->a:Ljava/util/Queue;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 194
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(III)Lcom/taobao/monitor/impl/data/g$a;
    .locals 1

    .line 198
    sget-object v0, Lcom/taobao/monitor/impl/data/g$a;->a:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/taobao/monitor/impl/data/g$a;

    if-nez v0, :cond_0

    .line 200
    new-instance v0, Lcom/taobao/monitor/impl/data/g$a;

    invoke-direct {v0}, Lcom/taobao/monitor/impl/data/g$a;-><init>()V

    .line 202
    :cond_0
    iput p0, v0, Lcom/taobao/monitor/impl/data/g$a;->x:I

    .line 203
    iput p1, v0, Lcom/taobao/monitor/impl/data/g$a;->start:I

    .line 204
    iput p2, v0, Lcom/taobao/monitor/impl/data/g$a;->end:I

    return-object v0
.end method

.method static synthetic a(Lcom/taobao/monitor/impl/data/g$a;)V
    .locals 0

    .line 181
    invoke-direct {p0}, Lcom/taobao/monitor/impl/data/g$a;->recycle()V

    return-void
.end method

.method static synthetic b(III)Lcom/taobao/monitor/impl/data/g$a;
    .locals 0

    .line 181
    invoke-static {p0, p1, p2}, Lcom/taobao/monitor/impl/data/g$a;->a(III)Lcom/taobao/monitor/impl/data/g$a;

    move-result-object p0

    return-object p0
.end method

.method private recycle()V
    .locals 2

    .line 209
    sget-object v0, Lcom/taobao/monitor/impl/data/g$a;->a:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->size()I

    move-result v0

    const/16 v1, 0x64

    if-ge v0, v1, :cond_0

    .line 210
    sget-object v0, Lcom/taobao/monitor/impl/data/g$a;->a:Ljava/util/Queue;

    invoke-interface {v0, p0}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method
