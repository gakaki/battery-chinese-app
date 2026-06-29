.class public final Lc/t/m/g/o7$b;
.super Landroid/os/Handler;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/o7;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation


# instance fields
.field public a:Ljava/io/File;

.field public b:Lc/t/m/g/o7$c;

.field public final synthetic c:Lc/t/m/g/o7;


# direct methods
.method public constructor <init>(Lc/t/m/g/o7;Landroid/os/Looper;)V
    .locals 2

    .line 2
    iput-object p1, p0, Lc/t/m/g/o7$b;->c:Lc/t/m/g/o7;

    .line 3
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 4
    invoke-virtual {p0}, Lc/t/m/g/o7$b;->a()Ljava/io/File;

    move-result-object p2

    iput-object p2, p0, Lc/t/m/g/o7$b;->a:Ljava/io/File;

    .line 6
    invoke-static {p1}, Lc/t/m/g/o7;->a(Lc/t/m/g/o7;)Landroid/content/Context;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lc/t/m/g/k4;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    .line 7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "txwatchdog.tmp"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 8
    new-instance v0, Lc/t/m/g/o7$c;

    iget-object v1, p0, Lc/t/m/g/o7$b;->a:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1, p2}, Lc/t/m/g/o7$c;-><init>(Lc/t/m/g/o7;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lc/t/m/g/o7$b;->b:Lc/t/m/g/o7$c;

    return-void
.end method

.method public synthetic constructor <init>(Lc/t/m/g/o7;Landroid/os/Looper;Lc/t/m/g/o7$a;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lc/t/m/g/o7$b;-><init>(Lc/t/m/g/o7;Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final a()Ljava/io/File;
    .locals 3

    .line 16
    iget-object v0, p0, Lc/t/m/g/o7$b;->c:Lc/t/m/g/o7;

    invoke-static {v0}, Lc/t/m/g/o7;->c(Lc/t/m/g/o7;)Ljava/io/File;

    move-result-object v0

    .line 17
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 18
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 19
    invoke-static {}, Lc/t/m/g/o7;->b()Z

    .line 21
    :cond_0
    new-instance v1, Ljava/io/File;

    const-string v2, "txwatchdog"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 23
    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->createNewFile()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception v0

    .line 25
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    return-object v1
.end method

.method public final a(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p1, :cond_0

    goto :goto_1

    .line 26
    :cond_0
    invoke-static {}, Lc/t/m/g/o7;->d()Z

    move-result v0

    const-string v1, "GBK"

    if-eqz v0, :cond_1

    .line 27
    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/t/m/g/o7$b;->a([B)[B

    move-result-object p1

    goto :goto_0

    .line 29
    :cond_1
    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 32
    :goto_0
    iget-object v0, p0, Lc/t/m/g/o7$b;->b:Lc/t/m/g/o7$c;

    if-eqz v0, :cond_2

    .line 33
    invoke-virtual {v0, p1}, Lc/t/m/g/o7$c;->a([B)V

    :cond_2
    :goto_1
    return-void
.end method

.method public final a(Z)V
    .locals 6

    .line 1
    iget-object v0, p0, Lc/t/m/g/o7$b;->c:Lc/t/m/g/o7;

    invoke-static {v0}, Lc/t/m/g/o7;->c(Lc/t/m/g/o7;)Ljava/io/File;

    move-result-object v0

    .line 2
    iget-object v1, p0, Lc/t/m/g/o7$b;->a:Ljava/io/File;

    if-eqz v0, :cond_3

    if-nez v1, :cond_0

    goto :goto_1

    .line 9
    :cond_0
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-static {}, Lc/t/m/g/o7;->c()I

    move-result v3

    int-to-long v3, v3

    cmp-long v5, v1, v3

    if-gtz v5, :cond_2

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    return-void

    .line 11
    :cond_2
    :goto_0
    iget-object p1, p0, Lc/t/m/g/o7$b;->a:Ljava/io/File;

    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "txwatchdog_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "yyyyMMdd_HHmmss"

    invoke-static {v3}, Lc/t/m/g/c4;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-static {p1, v1, v0}, Lc/t/m/g/y3;->a(Ljava/io/File;Ljava/io/File;Z)Z

    .line 14
    iget-object p1, p0, Lc/t/m/g/o7$b;->a:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object p1

    sget v0, Lc/t/m/g/o7;->i:I

    int-to-long v0, v0

    invoke-static {p1, v0, v1}, Lc/t/m/g/k4;->a(Ljava/lang/String;J)V

    return-void

    .line 15
    :cond_3
    :goto_1
    invoke-static {}, Lc/t/m/g/o7;->b()Z

    return-void
.end method

.method public final a([B)[B
    .locals 3

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 34
    :cond_0
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 37
    aget-byte v2, p1, v1

    xor-int/lit8 v2, v2, 0x34

    int-to-byte v2, v2

    aput-byte v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object p1
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 1
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 3
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x3e9

    if-eq v0, v1, :cond_2

    const/16 p1, 0x3ea

    if-eq v0, p1, :cond_0

    goto/16 :goto_0

    .line 43
    :cond_0
    iget-object p1, p0, Lc/t/m/g/o7$b;->b:Lc/t/m/g/o7$c;

    if-eqz p1, :cond_1

    .line 44
    invoke-virtual {p1}, Lc/t/m/g/o7$c;->b()V

    :cond_1
    const/4 p1, 0x1

    .line 47
    invoke-virtual {p0, p1}, Lc/t/m/g/o7$b;->a(Z)V

    return-void

    .line 48
    :cond_2
    iget-object v0, p0, Lc/t/m/g/o7$b;->c:Lc/t/m/g/o7;

    invoke-static {v0}, Lc/t/m/g/o7;->b(Lc/t/m/g/o7;)Landroid/os/HandlerThread;

    move-result-object v0

    if-eqz v0, :cond_8

    iget-object v0, p0, Lc/t/m/g/o7$b;->c:Lc/t/m/g/o7;

    invoke-static {v0}, Lc/t/m/g/o7;->b(Lc/t/m/g/o7;)Landroid/os/HandlerThread;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/HandlerThread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    .line 51
    :cond_3
    invoke-static {}, Lc/t/m/g/o7;->b()Z

    .line 57
    iget-object v0, p0, Lc/t/m/g/o7$b;->a:Ljava/io/File;

    if-eqz v0, :cond_7

    .line 58
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lc/t/m/g/o7$b;->a:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "txwatchdog"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 59
    :cond_4
    invoke-static {}, Lc/t/m/g/o7;->b()Z

    .line 60
    invoke-virtual {p0}, Lc/t/m/g/o7$b;->a()Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lc/t/m/g/o7$b;->a:Ljava/io/File;

    .line 61
    invoke-static {}, Lc/t/m/g/o7;->b()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lc/t/m/g/o7$b;->a:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 65
    :cond_5
    :try_start_0
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/t/m/g/o7$b;->a(Ljava/lang/String;)V

    .line 66
    invoke-static {}, Lc/t/m/g/o7;->b()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 75
    invoke-static {}, Lc/t/m/g/o7;->b()Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Lc/t/m/g/o7$b;->a:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    :cond_6
    const/4 p1, 0x0

    .line 81
    invoke-virtual {p0, p1}, Lc/t/m/g/o7$b;->a(Z)V

    return-void

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 82
    iput-object v0, p0, Lc/t/m/g/o7$b;->a:Ljava/io/File;

    .line 84
    invoke-static {}, Lc/t/m/g/o7;->b()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    goto :goto_0

    .line 90
    :cond_7
    invoke-static {}, Lc/t/m/g/o7;->b()Z

    :cond_8
    :goto_0
    return-void
.end method
