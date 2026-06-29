.class final Lcom/amap/api/col/3l/ia$d;
.super Ljava/lang/Object;
.source "HttpUrlUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/ia;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "d"
.end annotation


# instance fields
.field private a:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Lcom/amap/api/col/3l/ia$e;",
            ">;"
        }
    .end annotation
.end field

.field private volatile b:Lcom/amap/api/col/3l/ia$e;


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 1545
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1547
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/ia$d;->a:Ljava/util/Vector;

    .line 1549
    new-instance v0, Lcom/amap/api/col/3l/ia$e;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/amap/api/col/3l/ia$e;-><init>(B)V

    iput-object v0, p0, Lcom/amap/api/col/3l/ia$d;->b:Lcom/amap/api/col/3l/ia$e;

    return-void
.end method

.method synthetic constructor <init>(B)V
    .locals 0

    .line 1545
    invoke-direct {p0}, Lcom/amap/api/col/3l/ia$d;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Lcom/amap/api/col/3l/ia$e;
    .locals 4

    .line 1556
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1557
    iget-object p1, p0, Lcom/amap/api/col/3l/ia$d;->b:Lcom/amap/api/col/3l/ia$e;

    return-object p1

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1560
    :goto_0
    iget-object v2, p0, Lcom/amap/api/col/3l/ia$d;->a:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 1561
    iget-object v2, p0, Lcom/amap/api/col/3l/ia$d;->a:Ljava/util/Vector;

    invoke-virtual {v2, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/col/3l/ia$e;

    if-eqz v2, :cond_1

    .line 1566
    invoke-virtual {v2}, Lcom/amap/api/col/3l/ia$e;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    return-object v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1571
    :cond_2
    new-instance v1, Lcom/amap/api/col/3l/ia$e;

    invoke-direct {v1, v0}, Lcom/amap/api/col/3l/ia$e;-><init>(B)V

    .line 1572
    invoke-virtual {v1, p1}, Lcom/amap/api/col/3l/ia$e;->b(Ljava/lang/String;)V

    .line 1573
    iget-object p1, p0, Lcom/amap/api/col/3l/ia$d;->a:Ljava/util/Vector;

    invoke-virtual {p1, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    return-object v1
.end method
