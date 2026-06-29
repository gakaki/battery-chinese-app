.class public final Lcom/amap/api/col/3sl/cr;
.super Ljava/lang/Object;
.source "GlShaderManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/cr$a;,
        Lcom/amap/api/col/3sl/cr$b;
    }
.end annotation


# instance fields
.field private a:Lcom/amap/api/col/3sl/cr$a;

.field private b:Lcom/amap/api/col/3sl/cr$b;

.field private c:Lcom/amap/api/col/3sl/cr$b;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final declared-synchronized a()V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/cr;->a:Lcom/amap/api/col/3sl/cr$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 37
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/cr$a;->a()V

    iput-object v1, p0, Lcom/amap/api/col/3sl/cr;->a:Lcom/amap/api/col/3sl/cr$a;

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/cr;->b:Lcom/amap/api/col/3sl/cr$b;

    if-eqz v0, :cond_1

    .line 41
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/cr$b;->a()V

    iput-object v1, p0, Lcom/amap/api/col/3sl/cr;->b:Lcom/amap/api/col/3sl/cr$b;

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/cr;->c:Lcom/amap/api/col/3sl/cr$b;

    if-eqz v0, :cond_2

    .line 46
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/cr$b;->a()V

    iput-object v1, p0, Lcom/amap/api/col/3sl/cr;->c:Lcom/amap/api/col/3sl/cr$b;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 50
    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
