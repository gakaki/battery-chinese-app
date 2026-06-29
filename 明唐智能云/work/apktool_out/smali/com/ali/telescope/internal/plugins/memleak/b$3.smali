.class Lcom/ali/telescope/internal/plugins/memleak/b$3;
.super Ljava/lang/Object;
.source "MemoryLeakPlugin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/memleak/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ali/telescope/internal/plugins/memleak/b;


# direct methods
.method constructor <init>(Lcom/ali/telescope/internal/plugins/memleak/b;)V
    .locals 0

    .line 246
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/memleak/b$3;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 251
    new-instance v0, Lcom/ali/telescope/internal/plugins/memleak/b$3$1;

    const-string v1, "leak-analyze"

    invoke-direct {v0, p0, v1}, Lcom/ali/telescope/internal/plugins/memleak/b$3$1;-><init>(Lcom/ali/telescope/internal/plugins/memleak/b$3;Ljava/lang/String;)V

    .line 265
    invoke-virtual {v0}, Lcom/ali/telescope/internal/plugins/memleak/b$3$1;->start()V

    return-void
.end method
