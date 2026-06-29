.class final Lcom/amap/api/col/3l/bu$1;
.super Ljava/lang/Object;
.source "UnZipFile.java"

# interfaces
.implements Lcom/amap/api/col/3l/bu$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/bu;->a(Lcom/amap/api/col/3l/bu$b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/bq;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/bq;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lcom/amap/api/col/3l/bu$1;->a:Lcom/amap/api/col/3l/bq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    .line 122
    iget-object v0, p0, Lcom/amap/api/col/3l/bu$1;->a:Lcom/amap/api/col/3l/bq;

    if-eqz v0, :cond_0

    .line 123
    invoke-interface {v0}, Lcom/amap/api/col/3l/bq;->q()V

    :cond_0
    return-void
.end method

.method public final a(J)V
    .locals 1

    .line 110
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/bu$1;->a:Lcom/amap/api/col/3l/bq;

    if-eqz v0, :cond_0

    .line 111
    iget-object v0, p0, Lcom/amap/api/col/3l/bu$1;->a:Lcom/amap/api/col/3l/bq;

    invoke-interface {v0, p1, p2}, Lcom/amap/api/col/3l/bq;->a(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method
