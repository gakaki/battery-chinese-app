.class final Lcom/amap/api/col/3sl/jn$1;
.super Ljava/lang/Object;
.source "NetReuestParam.java"

# interfaces
.implements Lcom/amap/api/col/3sl/il$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/jn;->a()Lcom/amap/api/col/3sl/il$a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private a:Lcom/amap/api/col/3sl/jn;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Lcom/amap/api/col/3sl/jn;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/jn;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/jn$1;->a:Lcom/amap/api/col/3sl/jn;

    return-void
.end method


# virtual methods
.method public final a([BLjava/util/Map;)Lcom/amap/api/col/3sl/lc;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/amap/api/col/3sl/lc;"
        }
    .end annotation

    .line 48
    new-instance v0, Lcom/amap/api/col/3sl/ku;

    invoke-direct {v0, p1, p2}, Lcom/amap/api/col/3sl/ku;-><init>([BLjava/util/Map;)V

    return-object v0
.end method

.method public final a()Ljava/lang/String;
    .locals 1

    .line 53
    invoke-static {}, Lcom/amap/api/col/3sl/jn;->c()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 58
    invoke-static {p1, p2}, Lcom/amap/api/col/3sl/jn;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/jn$1;->a:Lcom/amap/api/col/3sl/jn;

    .line 68
    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/amap/api/col/3sl/jn;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final b()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/jn$1;->a:Lcom/amap/api/col/3sl/jn;

    .line 63
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/jn;->b()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method
