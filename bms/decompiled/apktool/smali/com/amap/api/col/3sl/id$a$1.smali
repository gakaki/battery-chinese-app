.class final Lcom/amap/api/col/3sl/id$a$1;
.super Lcom/amap/api/col/3sl/me;
.source "TraceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/id$a;->runTask()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/ic;

.field final synthetic b:Lcom/amap/api/col/3sl/id$a;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/id$a;Lcom/amap/api/col/3sl/ic;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/id$a$1;->b:Lcom/amap/api/col/3sl/id$a;

    iput-object p2, p0, Lcom/amap/api/col/3sl/id$a$1;->a:Lcom/amap/api/col/3sl/ic;

    .line 599
    invoke-direct {p0}, Lcom/amap/api/col/3sl/me;-><init>()V

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/id$a$1;->a:Lcom/amap/api/col/3sl/ic;

    .line 602
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ic;->run()V

    return-void
.end method
