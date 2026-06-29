.class Lcom/ali/telescope/internal/b/a$b;
.super Ljava/lang/Object;
.source "Loopers.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/b/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# static fields
.field public static a:Landroid/os/Handler;

.field public static a:Landroid/os/Looper;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 19
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "Telescope_Main_Thread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 20
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 21
    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    sput-object v0, Lcom/ali/telescope/internal/b/a$b;->a:Landroid/os/Looper;

    .line 22
    new-instance v0, Landroid/os/Handler;

    sget-object v1, Lcom/ali/telescope/internal/b/a$b;->a:Landroid/os/Looper;

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/ali/telescope/internal/b/a$b;->a:Landroid/os/Handler;

    return-void
.end method
