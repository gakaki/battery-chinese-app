.class public Lc/t/m/g/b8$a;
.super Lc/t/m/g/r4;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lc/t/m/g/b8;->a(Ljava/lang/String;Lc/t/m/g/v5;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic c:Lc/t/m/g/v5;

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lc/t/m/g/v5;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/b8$a;->c:Lc/t/m/g/v5;

    iput-object p2, p0, Lc/t/m/g/b8$a;->d:Ljava/lang/String;

    invoke-direct {p0}, Lc/t/m/g/r4;-><init>()V

    return-void
.end method


# virtual methods
.method public c()V
    .locals 3

    const-string v0, "permissionFlag,"

    .line 1
    :try_start_0
    invoke-static {}, Lc/t/m/g/f8;->c()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lc/t/m/g/s4;->a()Lc/t/m/g/s4;

    move-result-object v0

    iget-object v2, p0, Lc/t/m/g/b8$a;->c:Lc/t/m/g/v5;

    iget-object v2, v2, Lc/t/m/g/v5;->a:Landroid/content/Context;

    invoke-virtual {v0, v2}, Lc/t/m/g/s4;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lc/t/m/g/b8;->a(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 3
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lc/t/m/g/b8$a;->d:Ljava/lang/String;

    const-string v2, "printPermissionFlag error"

    invoke-static {v1, v2, v0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method
