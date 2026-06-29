.class final Lcom/amap/api/col/3sl/w$a;
.super Lcom/amap/api/col/3sl/me;
.source "AuthTerrainTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/w;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private a:Landroid/content/Context;

.field private b:Lcom/amap/api/col/3sl/w;

.field private c:Lcom/amap/api/col/3sl/w$b;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/col/3sl/w;)V
    .locals 1

    .line 118
    invoke-direct {p0}, Lcom/amap/api/col/3sl/me;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/w$a;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/amap/api/col/3sl/w$a;->b:Lcom/amap/api/col/3sl/w;

    .line 121
    new-instance p2, Lcom/amap/api/col/3sl/w$b;

    const-string v0, ""

    invoke-direct {p2, p1, v0}, Lcom/amap/api/col/3sl/w$b;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/amap/api/col/3sl/w$a;->c:Lcom/amap/api/col/3sl/w$b;

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 3

    const-wide/16 v0, 0x7530

    :try_start_0
    iget-object v2, p0, Lcom/amap/api/col/3sl/w$a;->c:Lcom/amap/api/col/3sl/w$b;

    .line 127
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/w$b;->d()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/col/3sl/w$c;

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/amap/api/col/3sl/w$a;->b:Lcom/amap/api/col/3sl/w;

    .line 129
    invoke-virtual {v2, v0, v1}, Lcom/amap/api/col/3sl/w;->a(J)V

    return-void

    .line 133
    :cond_0
    iget-boolean v2, v2, Lcom/amap/api/col/3sl/w$c;->d:Z

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/amap/api/col/3sl/w$a;->b:Lcom/amap/api/col/3sl/w;

    .line 134
    invoke-static {v2}, Lcom/amap/api/col/3sl/w;->d(Lcom/amap/api/col/3sl/w;)V
    :try_end_0
    .catch Lcom/amap/api/col/3sl/hy; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    move-exception v2

    .line 137
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/hy;->printStackTrace()V

    iget-object v2, p0, Lcom/amap/api/col/3sl/w$a;->b:Lcom/amap/api/col/3sl/w;

    .line 138
    invoke-virtual {v2, v0, v1}, Lcom/amap/api/col/3sl/w;->a(J)V

    return-void
.end method
