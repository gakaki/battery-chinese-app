.class public Lc/t/m/g/q0$a;
.super Lc/t/m/g/r4;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lc/t/m/g/q0;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lc/t/m/g/r4;-><init>()V

    return-void
.end method


# virtual methods
.method public c()V
    .locals 4

    .line 1
    const-string v0, "last_pull_time"

    .line 0
    const-string v1, "last_pull_time is reset 0, "

    .line 1
    :try_start_0
    invoke-static {}, Lc/t/m/g/q0;->i()Lc/t/m/g/q0;

    .line 2
    invoke-static {}, Lc/t/m/g/s0;->a()Lc/t/m/g/s0;

    .line 3
    invoke-static {}, Lc/t/m/g/r0;->b()Lc/t/m/g/r0;

    .line 5
    invoke-static {}, Lc/t/m/g/s0;->a()Lc/t/m/g/s0;

    move-result-object v2

    invoke-virtual {v2}, Lc/t/m/g/s0;->b()Landroid/content/SharedPreferences;

    move-result-object v2

    const/4 v3, 0x0

    .line 6
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 7
    invoke-static {v2, v0, v3}, Lc/t/m/g/f5;->b(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "TxCC"

    .line 9
    :try_start_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lc/t/m/g/r0;->b()Lc/t/m/g/r0;

    move-result-object v1

    invoke-virtual {v1, v0}, Lc/t/m/g/r0;->d(Ljava/lang/String;)J

    move-result-wide v0

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    return-void
.end method
