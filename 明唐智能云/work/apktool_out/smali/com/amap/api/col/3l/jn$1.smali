.class final Lcom/amap/api/col/3l/jn$1;
.super Ljava/lang/Object;
.source "WifiCollector.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/jn;->b(Ljava/util/List;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/amap/api/col/3l/ks;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/jn;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/jn;)V
    .locals 0

    .line 243
    iput-object p1, p0, Lcom/amap/api/col/3l/jn$1;->a:Lcom/amap/api/col/3l/jn;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Lcom/amap/api/col/3l/ks;Lcom/amap/api/col/3l/ks;)I
    .locals 0

    .line 245
    iget p1, p1, Lcom/amap/api/col/3l/ks;->c:I

    iget p0, p0, Lcom/amap/api/col/3l/ks;->c:I

    sub-int/2addr p1, p0

    return p1
.end method


# virtual methods
.method public final synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 243
    check-cast p1, Lcom/amap/api/col/3l/ks;

    check-cast p2, Lcom/amap/api/col/3l/ks;

    invoke-static {p1, p2}, Lcom/amap/api/col/3l/jn$1;->a(Lcom/amap/api/col/3l/ks;Lcom/amap/api/col/3l/ks;)I

    move-result p1

    return p1
.end method
