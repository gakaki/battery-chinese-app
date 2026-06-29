.class public Lc/t/m/g/i$b;
.super Ljava/lang/Object;
.source "TML"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lc/t/m/g/i;->g()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lc/t/m/g/i;


# direct methods
.method public constructor <init>(Lc/t/m/g/i;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/i$b;->a:Lc/t/m/g/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1
    iget-object v0, p0, Lc/t/m/g/i$b;->a:Lc/t/m/g/i;

    invoke-static {v0}, Lc/t/m/g/i;->b(Lc/t/m/g/i;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 4
    :cond_0
    iget-object v0, p0, Lc/t/m/g/i$b;->a:Lc/t/m/g/i;

    invoke-static {v0}, Lc/t/m/g/i;->b(Lc/t/m/g/i;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const/4 v0, 0x0

    .line 6
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/i$b;->a:Lc/t/m/g/i;

    invoke-static {v1}, Lc/t/m/g/i;->c(Lc/t/m/g/i;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 10
    :try_start_1
    const-string v2, "UserTrackPro"

    const-string v3, "uploadUTR() error."

    .line 11
    invoke-static {v2, v3, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 10
    :goto_0
    iget-object v1, p0, Lc/t/m/g/i$b;->a:Lc/t/m/g/i;

    invoke-static {v1}, Lc/t/m/g/i;->b(Lc/t/m/g/i;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    :catchall_1
    move-exception v1

    .line 13
    iget-object v2, p0, Lc/t/m/g/i$b;->a:Lc/t/m/g/i;

    invoke-static {v2}, Lc/t/m/g/i;->b(Lc/t/m/g/i;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 14
    throw v1
.end method
