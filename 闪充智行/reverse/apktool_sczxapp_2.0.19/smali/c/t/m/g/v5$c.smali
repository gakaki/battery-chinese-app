.class public Lc/t/m/g/v5$c;
.super Ljava/lang/Object;
.source "TML"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lc/t/m/g/v5;->p()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lc/t/m/g/v5;


# direct methods
.method public constructor <init>(Lc/t/m/g/v5;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/v5$c;->a:Lc/t/m/g/v5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v5$c;->a:Lc/t/m/g/v5;

    invoke-virtual {v0}, Lc/t/m/g/v5;->q()V

    .line 2
    iget-object v0, p0, Lc/t/m/g/v5$c;->a:Lc/t/m/g/v5;

    invoke-static {v0}, Lc/t/m/g/v5;->a(Lc/t/m/g/v5;)Ljava/util/concurrent/CountDownLatch;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method
