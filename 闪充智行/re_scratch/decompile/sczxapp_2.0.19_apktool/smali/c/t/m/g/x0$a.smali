.class public Lc/t/m/g/x0$a;
.super Ljava/util/TimerTask;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lc/t/m/g/x0;->a(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/util/Timer;

.field public final synthetic b:Lc/t/m/g/x0;


# direct methods
.method public constructor <init>(Lc/t/m/g/x0;Ljava/util/Timer;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/x0$a;->b:Lc/t/m/g/x0;

    iput-object p2, p0, Lc/t/m/g/x0$a;->a:Ljava/util/Timer;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    new-instance v0, Lc/t/m/g/x0$b;

    iget-object v1, p0, Lc/t/m/g/x0$a;->b:Lc/t/m/g/x0;

    invoke-direct {v0, v1}, Lc/t/m/g/x0$b;-><init>(Lc/t/m/g/x0;)V

    const-string v1, "th_loc_task_t_consume"

    invoke-static {v1, v0}, Lc/t/m/g/l4;->a(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 2
    iget-object v0, p0, Lc/t/m/g/x0$a;->a:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    return-void
.end method
