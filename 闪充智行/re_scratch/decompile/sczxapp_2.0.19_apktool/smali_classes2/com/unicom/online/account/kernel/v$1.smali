.class final Lcom/unicom/online/account/kernel/v$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/unicom/online/account/kernel/v;->a(Landroid/content/Context;IILcom/unicom/online/account/kernel/h;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/unicom/online/account/kernel/v;


# direct methods
.method constructor <init>(Lcom/unicom/online/account/kernel/v;I)V
    .locals 0

    iput-object p1, p0, Lcom/unicom/online/account/kernel/v$1;->b:Lcom/unicom/online/account/kernel/v;

    iput p2, p0, Lcom/unicom/online/account/kernel/v$1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    iget-object v1, p0, Lcom/unicom/online/account/kernel/v$1;->b:Lcom/unicom/online/account/kernel/v;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/unicom/online/account/kernel/v$1;->b:Lcom/unicom/online/account/kernel/v;

    iget-object v0, v0, Lcom/unicom/online/account/kernel/v;->a:Lcom/unicom/online/account/kernel/w;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/unicom/online/account/kernel/v$1;->b:Lcom/unicom/online/account/kernel/v;

    iget-object v2, v0, Lcom/unicom/online/account/kernel/v;->a:Lcom/unicom/online/account/kernel/w;

    iget v3, p0, Lcom/unicom/online/account/kernel/v$1;->a:I

    const-string/jumbo v5, "\u8bf7\u6c42\u8d85\u65f6"

    const-string v6, ""

    const-string v7, ""

    const v4, 0x64190

    invoke-virtual/range {v2 .. v7}, Lcom/unicom/online/account/kernel/w;->a(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/unicom/online/account/kernel/v$1;->b:Lcom/unicom/online/account/kernel/v;

    const/4 v2, 0x0

    iput-object v2, v0, Lcom/unicom/online/account/kernel/v;->a:Lcom/unicom/online/account/kernel/w;

    iget-object v0, p0, Lcom/unicom/online/account/kernel/v$1;->b:Lcom/unicom/online/account/kernel/v;

    invoke-static {v0}, Lcom/unicom/online/account/kernel/v;->a(Lcom/unicom/online/account/kernel/v;)V

    :cond_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
