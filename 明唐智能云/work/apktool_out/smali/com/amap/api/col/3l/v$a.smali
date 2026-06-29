.class final Lcom/amap/api/col/3l/v$a;
.super Lcom/amap/api/col/3l/je;
.source "AuthTerrainTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/v;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private a:Landroid/content/Context;

.field private b:Lcom/amap/api/col/3l/v;

.field private c:Lcom/amap/api/col/3l/v$b;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/col/3l/v;)V
    .locals 1

    .line 118
    invoke-direct {p0}, Lcom/amap/api/col/3l/je;-><init>()V

    .line 119
    iput-object p1, p0, Lcom/amap/api/col/3l/v$a;->a:Landroid/content/Context;

    .line 120
    iput-object p2, p0, Lcom/amap/api/col/3l/v$a;->b:Lcom/amap/api/col/3l/v;

    .line 121
    new-instance p2, Lcom/amap/api/col/3l/v$b;

    const-string v0, ""

    invoke-direct {p2, p1, v0}, Lcom/amap/api/col/3l/v$b;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/amap/api/col/3l/v$a;->c:Lcom/amap/api/col/3l/v$b;

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 3

    const-wide/16 v0, 0x7530

    .line 127
    :try_start_0
    iget-object v2, p0, Lcom/amap/api/col/3l/v$a;->c:Lcom/amap/api/col/3l/v$b;

    invoke-virtual {v2}, Lcom/amap/api/col/3l/v$b;->d()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/col/3l/v$c;

    if-nez v2, :cond_0

    .line 129
    iget-object v2, p0, Lcom/amap/api/col/3l/v$a;->b:Lcom/amap/api/col/3l/v;

    invoke-virtual {v2, v0, v1}, Lcom/amap/api/col/3l/v;->a(J)V

    return-void

    .line 133
    :cond_0
    iget-boolean v2, v2, Lcom/amap/api/col/3l/v$c;->d:Z

    if-nez v2, :cond_1

    .line 134
    iget-object v2, p0, Lcom/amap/api/col/3l/v$a;->b:Lcom/amap/api/col/3l/v;

    invoke-static {v2}, Lcom/amap/api/col/3l/v;->d(Lcom/amap/api/col/3l/v;)V
    :try_end_0
    .catch Lcom/amap/api/col/3l/fa; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    move-exception v2

    .line 137
    invoke-virtual {v2}, Lcom/amap/api/col/3l/fa;->printStackTrace()V

    .line 138
    iget-object v2, p0, Lcom/amap/api/col/3l/v$a;->b:Lcom/amap/api/col/3l/v;

    invoke-virtual {v2, v0, v1}, Lcom/amap/api/col/3l/v;->a(J)V

    return-void
.end method
