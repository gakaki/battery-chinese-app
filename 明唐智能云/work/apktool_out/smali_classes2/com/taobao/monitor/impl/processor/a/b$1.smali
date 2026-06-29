.class Lcom/taobao/monitor/impl/processor/a/b$1;
.super Ljava/lang/Object;
.source "WeexProcessor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/monitor/impl/processor/a/b;->c(IJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/taobao/monitor/impl/processor/a/b;


# direct methods
.method constructor <init>(Lcom/taobao/monitor/impl/processor/a/b;)V
    .locals 0

    .line 237
    iput-object p1, p0, Lcom/taobao/monitor/impl/processor/a/b$1;->a:Lcom/taobao/monitor/impl/processor/a/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 240
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/b$1;->a:Lcom/taobao/monitor/impl/processor/a/b;

    invoke-virtual {v0}, Lcom/taobao/monitor/impl/processor/a/b;->o()V

    return-void
.end method
