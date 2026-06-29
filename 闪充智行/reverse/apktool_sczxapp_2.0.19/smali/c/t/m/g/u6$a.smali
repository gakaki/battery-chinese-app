.class public Lc/t/m/g/u6$a;
.super Ljava/lang/Object;
.source "TML"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lc/t/m/g/u6;->a(Landroid/os/Handler;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lc/t/m/g/u6;


# direct methods
.method public constructor <init>(Lc/t/m/g/u6;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/u6$a;->a:Lc/t/m/g/u6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/u6$a;->a:Lc/t/m/g/u6;

    invoke-static {v0}, Lc/t/m/g/u6;->a(Lc/t/m/g/u6;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    .line 2
    iget-object v0, p0, Lc/t/m/g/u6$a;->a:Lc/t/m/g/u6;

    invoke-static {v0}, Lc/t/m/g/u6;->b(Lc/t/m/g/u6;)V

    return-void
.end method
