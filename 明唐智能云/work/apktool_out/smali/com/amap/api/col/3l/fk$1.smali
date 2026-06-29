.class final Lcom/amap/api/col/3l/fk$1;
.super Lcom/amap/api/col/3l/je;
.source "AuthConfigManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1750
    iput-object p1, p0, Lcom/amap/api/col/3l/fk$1;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/amap/api/col/3l/fk$1;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/amap/api/col/3l/fk$1;->c:Ljava/lang/String;

    iput-object p4, p0, Lcom/amap/api/col/3l/fk$1;->d:Ljava/lang/String;

    invoke-direct {p0}, Lcom/amap/api/col/3l/je;-><init>()V

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 8

    .line 1753
    invoke-static {}, Lcom/amap/api/col/3l/fk;->h()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3l/fk$1;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/col/3l/fk$d;

    if-nez v0, :cond_0

    return-void

    .line 1757
    :cond_0
    iget-object v1, v0, Lcom/amap/api/col/3l/fk$d;->c:Lcom/amap/api/col/3l/fk$a;

    .line 1758
    iget-object v3, v0, Lcom/amap/api/col/3l/fk$d;->a:Lcom/amap/api/col/3l/fu;

    .line 1759
    iget-object v4, v0, Lcom/amap/api/col/3l/fk$d;->b:Ljava/lang/String;

    .line 1760
    sget-object v2, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    iget-object v5, p0, Lcom/amap/api/col/3l/fk$1;->b:Ljava/lang/String;

    iget-object v6, p0, Lcom/amap/api/col/3l/fk$1;->c:Ljava/lang/String;

    iget-object v7, p0, Lcom/amap/api/col/3l/fk$1;->d:Ljava/lang/String;

    invoke-static/range {v2 .. v7}, Lcom/amap/api/col/3l/fk;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/3l/fk$b;

    move-result-object v0

    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    .line 1763
    invoke-interface {v1, v0}, Lcom/amap/api/col/3l/fk$a;->a(Lcom/amap/api/col/3l/fk$b;)V

    :cond_1
    return-void
.end method
