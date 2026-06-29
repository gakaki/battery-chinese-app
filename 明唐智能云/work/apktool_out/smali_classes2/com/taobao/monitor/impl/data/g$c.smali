.class Lcom/taobao/monitor/impl/data/g$c;
.super Ljava/lang/Object;
.source "LineTreeCalculator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/taobao/monitor/impl/data/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "c"
.end annotation


# instance fields
.field a:Lcom/taobao/monitor/impl/data/g$c;

.field b:Lcom/taobao/monitor/impl/data/g$c;

.field count:I

.field e:I

.field end:I

.field start:I


# direct methods
.method constructor <init>(III)V
    .locals 1

    .line 242
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 239
    iput-object v0, p0, Lcom/taobao/monitor/impl/data/g$c;->a:Lcom/taobao/monitor/impl/data/g$c;

    .line 240
    iput-object v0, p0, Lcom/taobao/monitor/impl/data/g$c;->b:Lcom/taobao/monitor/impl/data/g$c;

    if-lez p1, :cond_0

    sub-int v0, p3, p2

    add-int/lit8 v0, v0, 0x1

    .line 244
    iput v0, p0, Lcom/taobao/monitor/impl/data/g$c;->e:I

    .line 246
    :cond_0
    iput p1, p0, Lcom/taobao/monitor/impl/data/g$c;->count:I

    .line 247
    iput p2, p0, Lcom/taobao/monitor/impl/data/g$c;->start:I

    .line 248
    iput p3, p0, Lcom/taobao/monitor/impl/data/g$c;->end:I

    return-void
.end method
