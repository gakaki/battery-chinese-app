.class final Lcom/amap/api/col/3sl/bv$1;
.super Ljava/lang/Object;
.source "UnZipFile.java"

# interfaces
.implements Lcom/amap/api/col/3sl/bv$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/bv;->a(Lcom/amap/api/col/3sl/bv$b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/br;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/br;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/bv$1;->a:Lcom/amap/api/col/3sl/br;

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/bv$1;->a:Lcom/amap/api/col/3sl/br;

    if-eqz v0, :cond_0

    .line 123
    invoke-interface {v0}, Lcom/amap/api/col/3sl/br;->q()V

    :cond_0
    return-void
.end method

.method public final a(J)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/bv$1;->a:Lcom/amap/api/col/3sl/br;

    if-eqz v0, :cond_0

    .line 111
    invoke-interface {v0, p1, p2}, Lcom/amap/api/col/3sl/br;->a(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method
