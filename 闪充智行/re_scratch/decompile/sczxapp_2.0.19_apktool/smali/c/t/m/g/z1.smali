.class public abstract Lc/t/m/g/z1;
.super Ljava/lang/Object;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/t/m/g/z1$a;,
        Lc/t/m/g/z1$c;,
        Lc/t/m/g/z1$b;
    }
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public volatile c:Ljava/lang/String;

.field public d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public e:Lc/t/m/g/v2;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 271
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lc/t/m/g/z1;->d:Ljava/util/List;

    const/4 v0, 0x0

    .line 344
    iput-object v0, p0, Lc/t/m/g/z1;->e:Lc/t/m/g/v2;

    return-void
.end method


# virtual methods
.method public A()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public B()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public a()Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, Lc/t/m/g/z1;->b:Ljava/lang/String;

    invoke-static {v0}, Lc/t/m/g/b5;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lc/t/m/g/x3;->a()Landroid/content/Context;

    move-result-object v1

    const-string v2, "txCdRf"

    invoke-static {v1, v2}, Lc/t/m/g/k4;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/z1;->m()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lc/t/m/g/z1;->b:Ljava/lang/String;

    .line 8
    :cond_0
    iget-object v0, p0, Lc/t/m/g/z1;->b:Ljava/lang/String;

    return-object v0
.end method

.method public a(Lc/t/m/g/z1$a;)V
    .locals 2

    .line 9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lc/t/m/g/z1;->m()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lc/t/m/g/z1$a;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Reflow"

    invoke-static {v0, p1}, Lc/t/m/g/u4;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a([BZLjava/lang/String;)V
    .locals 0

    return-void
.end method

.method public a(Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public abstract a([B)[B
.end method

.method public abstract b()J
.end method

.method public abstract c()J
.end method

.method public d()Lc/t/m/g/v2;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/z1;->e:Lc/t/m/g/v2;

    if-nez v0, :cond_0

    .line 2
    new-instance v0, Lc/t/m/g/t2;

    invoke-direct {v0}, Lc/t/m/g/t2;-><init>()V

    iput-object v0, p0, Lc/t/m/g/z1;->e:Lc/t/m/g/v2;

    .line 4
    :cond_0
    iget-object v0, p0, Lc/t/m/g/z1;->e:Lc/t/m/g/v2;

    return-object v0
.end method

.method public e()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lc/t/m/g/z1;->d:Ljava/util/List;

    return-object v0
.end method

.method public abstract f()I
.end method

.method public g()I
    .locals 1

    const/16 v0, 0x3e8

    return v0
.end method

.method public abstract h()J
.end method

.method public i()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public abstract j()J
.end method

.method public abstract k()Ljava/lang/String;
.end method

.method public l()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/z1;->a:Ljava/lang/String;

    invoke-static {v0}, Lc/t/m/g/b5;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {p0}, Lc/t/m/g/z1;->m()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lc/t/m/g/f2;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lc/t/m/g/z1;->a:Ljava/lang/String;

    .line 4
    :cond_0
    iget-object v0, p0, Lc/t/m/g/z1;->a:Ljava/lang/String;

    return-object v0
.end method

.method public abstract m()Ljava/lang/String;
.end method

.method public n()J
    .locals 2

    const-wide/32 v0, 0x3200000

    return-wide v0
.end method

.method public abstract o()Lc/t/m/g/z1$c;
.end method

.method public abstract p()[J
.end method

.method public abstract q()[J
.end method

.method public r()J
    .locals 2

    const-wide v0, 0x1900000000L

    return-wide v0
.end method

.method public abstract s()Lc/t/m/g/z1$b;
.end method

.method public abstract t()Ljava/lang/String;
.end method

.method public u()Ljava/lang/String;
    .locals 4

    .line 1
    iget-object v0, p0, Lc/t/m/g/z1;->c:Ljava/lang/String;

    invoke-static {v0}, Lc/t/m/g/b5;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2
    invoke-static {}, Lc/t/m/g/g5;->k()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 3
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x8

    if-ge v1, v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    :goto_0
    const-string v0, "default"

    .line 5
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lc/t/m/g/z1;->m()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 6
    invoke-virtual {p0}, Lc/t/m/g/z1;->B()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lc/t/m/g/g5;->a()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 9
    :cond_2
    iput-object v0, p0, Lc/t/m/g/z1;->c:Ljava/lang/String;

    .line 11
    :cond_3
    iget-object v0, p0, Lc/t/m/g/z1;->c:Ljava/lang/String;

    return-object v0
.end method

.method public v()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method public w()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method public abstract x()Z
.end method

.method public y()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public z()V
    .locals 0

    return-void
.end method
