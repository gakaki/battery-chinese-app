.class public Lc/t/m/g/g$b;
.super Ljava/lang/Object;
.source "TML"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lc/t/m/g/g;->a(Ljava/io/File;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/io/File;

.field public final synthetic b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lc/t/m/g/g;Ljava/io/File;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p2, p0, Lc/t/m/g/g$b;->a:Ljava/io/File;

    iput-object p3, p0, Lc/t/m/g/g$b;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const-string v0, "DC_Pro"

    const-string v1, "file "

    .line 1
    :try_start_0
    iget-object v2, p0, Lc/t/m/g/g$b;->a:Ljava/io/File;

    invoke-static {v2}, Lc/t/m/g/k4;->c(Ljava/io/File;)[B

    move-result-object v2

    .line 2
    invoke-static {v2}, Lc/t/m/g/b5;->a([B)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 3
    iget-object v2, p0, Lc/t/m/g/g$b;->a:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 4
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lc/t/m/g/g$b;->a:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " is empty, then delete."

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 8
    :cond_0
    sget-object v1, Lc/t/m/g/l;->n:Lc/t/m/g/v2;

    iget-object v3, p0, Lc/t/m/g/g$b;->b:Ljava/lang/String;

    new-instance v4, Lc/t/m/g/g$b$a;

    invoke-direct {v4, p0}, Lc/t/m/g/g$b$a;-><init>(Lc/t/m/g/g$b;)V

    invoke-interface {v1, v3, v2, v4}, Lc/t/m/g/v2;->a(Ljava/lang/String;[BLc/t/m/g/u2;)Landroid/os/Bundle;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v1

    .line 22
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 23
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "upload error,url="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lc/t/m/g/g$b;->b:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    return-void
.end method
