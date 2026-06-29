.class public Lc/t/m/g/u5$b;
.super Ljava/lang/Object;
.source "TML"

# interfaces
.implements Lc/t/m/g/x1$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lc/t/m/g/u5;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lc/t/m/g/u5;


# direct methods
.method public constructor <init>(Lc/t/m/g/u5;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/u5$b;->a:Lc/t/m/g/u5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method public b()Ljava/lang/String;
    .locals 1

    const-string v0, "Android"

    return-object v0
.end method

.method public c()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-static {}, Lc/t/m/g/g5;->k()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public d()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method public e()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method public f()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method public g()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method public h()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method public i()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/u5$b;->a:Lc/t/m/g/u5;

    invoke-static {v0}, Lc/t/m/g/u5;->a(Lc/t/m/g/u5;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lc/t/m/g/v5;->a(Landroid/content/Context;)Lc/t/m/g/v5;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/v5;->a()Lc/t/m/g/w5;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/w5;->p()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public j()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/u5$b;->a:Lc/t/m/g/u5;

    invoke-static {v0}, Lc/t/m/g/u5;->a(Lc/t/m/g/u5;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lc/t/m/g/v5;->a(Landroid/content/Context;)Lc/t/m/g/v5;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/v5;->a()Lc/t/m/g/w5;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/w5;->r()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public k()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method public l()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method public m()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public n()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method public o()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-static {}, Lc/t/m/g/b1;->b()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
