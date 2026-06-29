.class public Lc/t/m/g/a2$a;
.super Lc/t/m/g/r4;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lc/t/m/g/a2;->g()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic c:Ljava/util/List;

.field public final synthetic d:Lc/t/m/g/a2;


# direct methods
.method public constructor <init>(Lc/t/m/g/a2;Ljava/util/List;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/a2$a;->d:Lc/t/m/g/a2;

    iput-object p2, p0, Lc/t/m/g/a2$a;->c:Ljava/util/List;

    invoke-direct {p0}, Lc/t/m/g/r4;-><init>()V

    return-void
.end method


# virtual methods
.method public c()V
    .locals 8

    .line 1
    :try_start_0
    iget-object v0, p0, Lc/t/m/g/a2$a;->d:Lc/t/m/g/a2;

    invoke-static {v0}, Lc/t/m/g/a2;->a(Lc/t/m/g/a2;)Lc/t/m/g/z1;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/z1;->z()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 3
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lc/t/m/g/a2$a;->d:Lc/t/m/g/a2;

    invoke-static {v1}, Lc/t/m/g/a2;->b(Lc/t/m/g/a2;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "moveOldLogToNewDir error."

    invoke-static {v1, v2, v0}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 6
    :cond_0
    :goto_0
    iget-object v0, p0, Lc/t/m/g/a2$a;->d:Lc/t/m/g/a2;

    invoke-static {v0}, Lc/t/m/g/a2;->a(Lc/t/m/g/a2;)Lc/t/m/g/z1;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/z1;->a()Ljava/lang/String;

    move-result-object v1

    iget-object v0, p0, Lc/t/m/g/a2$a;->d:Lc/t/m/g/a2;

    invoke-static {v0}, Lc/t/m/g/a2;->a(Lc/t/m/g/a2;)Lc/t/m/g/z1;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/z1;->c()J

    move-result-wide v2

    iget-object v0, p0, Lc/t/m/g/a2$a;->d:Lc/t/m/g/a2;

    invoke-static {v0}, Lc/t/m/g/a2;->a(Lc/t/m/g/a2;)Lc/t/m/g/z1;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/z1;->h()J

    move-result-wide v4

    iget-object v0, p0, Lc/t/m/g/a2$a;->d:Lc/t/m/g/a2;

    invoke-static {v0}, Lc/t/m/g/a2;->a(Lc/t/m/g/a2;)Lc/t/m/g/z1;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/z1;->g()I

    move-result v6

    iget-object v7, p0, Lc/t/m/g/a2$a;->c:Ljava/util/List;

    invoke-static/range {v1 .. v7}, Lc/t/m/g/f2;->a(Ljava/lang/String;JJILjava/util/List;)V

    return-void
.end method
