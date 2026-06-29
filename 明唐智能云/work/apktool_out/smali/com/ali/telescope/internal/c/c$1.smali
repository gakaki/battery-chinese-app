.class Lcom/ali/telescope/internal/c/c$1;
.super Ljava/lang/Object;
.source "TelescopeContextImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ali/telescope/internal/c/c;->broadcastEvent(Lcom/ali/telescope/base/event/Event;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ali/telescope/base/event/Event;

.field final synthetic a:Lcom/ali/telescope/internal/c/c;


# direct methods
.method constructor <init>(Lcom/ali/telescope/internal/c/c;Lcom/ali/telescope/base/event/Event;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/ali/telescope/internal/c/c$1;->a:Lcom/ali/telescope/internal/c/c;

    iput-object p2, p0, Lcom/ali/telescope/internal/c/c$1;->a:Lcom/ali/telescope/base/event/Event;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 54
    iget-object v0, p0, Lcom/ali/telescope/internal/c/c$1;->a:Lcom/ali/telescope/internal/c/c;

    iget-object v1, p0, Lcom/ali/telescope/internal/c/c$1;->a:Lcom/ali/telescope/base/event/Event;

    invoke-static {v0, v1}, Lcom/ali/telescope/internal/c/c;->a(Lcom/ali/telescope/internal/c/c;Lcom/ali/telescope/base/event/Event;)V

    .line 55
    iget-object v0, p0, Lcom/ali/telescope/internal/c/c$1;->a:Lcom/ali/telescope/internal/c/c;

    iget-object v1, p0, Lcom/ali/telescope/internal/c/c$1;->a:Lcom/ali/telescope/base/event/Event;

    invoke-static {v0, v1}, Lcom/ali/telescope/internal/c/c;->b(Lcom/ali/telescope/internal/c/c;Lcom/ali/telescope/base/event/Event;)V

    return-void
.end method
