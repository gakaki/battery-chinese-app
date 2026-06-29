.class public Lc/t/m/g/v6$a;
.super Lc/t/m/g/k2;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/v6;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lc/t/m/g/v6;


# direct methods
.method public constructor <init>(Lc/t/m/g/v6;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/v6$a;->a:Lc/t/m/g/v6;

    invoke-direct {p0}, Lc/t/m/g/k2;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lc/t/m/g/j2;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Lc/t/m/g/j2;->a()I

    move-result v0

    const/16 v1, 0x2717

    if-ne v0, v1, :cond_1

    .line 2
    check-cast p1, Lc/t/m/g/n2;

    .line 3
    invoke-virtual {p1}, Lc/t/m/g/n2;->b()I

    move-result v0

    const/16 v1, 0x3ea

    if-ne v0, v1, :cond_0

    .line 4
    iget-object v0, p0, Lc/t/m/g/v6$a;->a:Lc/t/m/g/v6;

    invoke-virtual {p1}, Lc/t/m/g/n2;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lc/t/m/g/n2;->d()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lc/t/m/g/v6;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 5
    :cond_0
    invoke-virtual {p1}, Lc/t/m/g/n2;->b()I

    move-result v0

    const/16 v1, 0x3eb

    if-ne v0, v1, :cond_1

    .line 6
    iget-object v0, p0, Lc/t/m/g/v6$a;->a:Lc/t/m/g/v6;

    invoke-virtual {p1}, Lc/t/m/g/n2;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lc/t/m/g/n2;->d()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lc/t/m/g/v6;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method
