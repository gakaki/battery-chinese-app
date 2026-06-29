.class final Lcom/amap/api/col/3l/ff$a$1;
.super Lcom/amap/api/col/3l/je;
.source "TraceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/ff$a;->runTask()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/fe;

.field final synthetic b:Lcom/amap/api/col/3l/ff$a;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/ff$a;Lcom/amap/api/col/3l/fe;)V
    .locals 0

    .line 599
    iput-object p1, p0, Lcom/amap/api/col/3l/ff$a$1;->b:Lcom/amap/api/col/3l/ff$a;

    iput-object p2, p0, Lcom/amap/api/col/3l/ff$a$1;->a:Lcom/amap/api/col/3l/fe;

    invoke-direct {p0}, Lcom/amap/api/col/3l/je;-><init>()V

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 1

    .line 602
    iget-object v0, p0, Lcom/amap/api/col/3l/ff$a$1;->a:Lcom/amap/api/col/3l/fe;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/fe;->run()V

    return-void
.end method
