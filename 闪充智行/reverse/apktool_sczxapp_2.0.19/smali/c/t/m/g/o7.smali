.class public final Lc/t/m/g/o7;
.super Ljava/lang/Object;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/t/m/g/o7$b;,
        Lc/t/m/g/o7$c;
    }
.end annotation


# static fields
.field public static f:Z = false

.field public static g:Z = true

.field public static h:I = 0x3200000

.field public static i:I = 0x12c00000


# instance fields
.field public a:Landroid/content/Context;

.field public b:Z

.field public final c:Ljava/io/File;

.field public d:Landroid/os/Handler;

.field public e:Landroid/os/HandlerThread;


# direct methods
.method public static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/io/File;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p2, :cond_0

    .line 3
    sget-boolean v0, Lc/t/m/g/o7;->f:Z

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 6
    :cond_0
    iput-object p1, p0, Lc/t/m/g/o7;->a:Landroid/content/Context;

    .line 7
    iput-object p2, p0, Lc/t/m/g/o7;->c:Ljava/io/File;

    if-eqz p2, :cond_2

    .line 9
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lc/t/m/g/o7;->b:Z

    if-eqz p1, :cond_3

    .line 12
    new-instance p1, Landroid/os/HandlerThread;

    const-string v0, "log_worker"

    const/16 v1, 0xa

    invoke-direct {p1, v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    iput-object p1, p0, Lc/t/m/g/o7;->e:Landroid/os/HandlerThread;

    .line 13
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 14
    new-instance p1, Lc/t/m/g/o7$b;

    iget-object v0, p0, Lc/t/m/g/o7;->e:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p1, p0, v0, v1}, Lc/t/m/g/o7$b;-><init>(Lc/t/m/g/o7;Landroid/os/Looper;Lc/t/m/g/o7$a;)V

    iput-object p1, p0, Lc/t/m/g/o7;->d:Landroid/os/Handler;

    .line 31
    :cond_3
    sget-boolean p1, Lc/t/m/g/o7;->f:Z

    if-eqz p1, :cond_4

    .line 32
    invoke-static {p2}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_4
    return-void
.end method

.method public static synthetic a(Lc/t/m/g/o7;)Landroid/content/Context;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/o7;->a:Landroid/content/Context;

    return-object p0
.end method

.method public static synthetic b(Lc/t/m/g/o7;)Landroid/os/HandlerThread;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/o7;->e:Landroid/os/HandlerThread;

    return-object p0
.end method

.method public static synthetic b()Z
    .locals 1

    .line 2
    sget-boolean v0, Lc/t/m/g/o7;->f:Z

    return v0
.end method

.method public static synthetic c()I
    .locals 1

    .line 2
    sget v0, Lc/t/m/g/o7;->h:I

    return v0
.end method

.method public static synthetic c(Lc/t/m/g/o7;)Ljava/io/File;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/o7;->c:Ljava/io/File;

    return-object p0
.end method

.method public static synthetic d()Z
    .locals 1

    .line 1
    sget-boolean v0, Lc/t/m/g/o7;->g:Z

    return v0
.end method

.method public static f()Z
    .locals 1

    .line 1
    sget-boolean v0, Lc/t/m/g/o7;->f:Z

    return v0
.end method


# virtual methods
.method public a(Ljava/lang/String;ILjava/lang/String;)V
    .locals 2

    .line 3
    invoke-virtual {p0}, Lc/t/m/g/o7;->a()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 4
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "yyyy-MM-dd HH:mm:ss.SSS"

    .line 5
    invoke-static {v0}, Lc/t/m/g/c4;->b(Ljava/lang/String;)Ljava/text/SimpleDateFormat;

    move-result-object v0

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6
    const-string v0, ":"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    iget-object p1, p0, Lc/t/m/g/o7;->d:Landroid/os/Handler;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/16 p3, 0x3e9

    invoke-virtual {p1, p3, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    :cond_0
    return-void
.end method

.method public final a()Z
    .locals 1

    .line 2
    iget-boolean v0, p0, Lc/t/m/g/o7;->b:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lc/t/m/g/o7;->d:Landroid/os/Handler;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public e()V
    .locals 2

    .line 1
    iget-object v0, p0, Lc/t/m/g/o7;->d:Landroid/os/Handler;

    if-eqz v0, :cond_0

    const/16 v1, 0x3ea

    .line 2
    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    :cond_0
    return-void
.end method
