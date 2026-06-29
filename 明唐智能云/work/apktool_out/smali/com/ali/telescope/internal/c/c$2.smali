.class Lcom/ali/telescope/internal/c/c$2;
.super Ljava/lang/Object;
.source "TelescopeContextImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ali/telescope/internal/c/c;->registerBroadcast(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic a:Lcom/ali/telescope/internal/c/c;

.field final synthetic c:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/ali/telescope/internal/c/c;ILjava/lang/String;)V
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/ali/telescope/internal/c/c$2;->a:Lcom/ali/telescope/internal/c/c;

    iput p2, p0, Lcom/ali/telescope/internal/c/c$2;->a:I

    iput-object p3, p0, Lcom/ali/telescope/internal/c/c$2;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 69
    iget-object v0, p0, Lcom/ali/telescope/internal/c/c$2;->a:Lcom/ali/telescope/internal/c/c;

    iget v1, p0, Lcom/ali/telescope/internal/c/c$2;->a:I

    iget-object v2, p0, Lcom/ali/telescope/internal/c/c$2;->c:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/ali/telescope/internal/c/c;->a(Lcom/ali/telescope/internal/c/c;ILjava/lang/String;)V

    return-void
.end method
