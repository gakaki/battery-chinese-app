.class public Lc/t/m/g/q2;
.super Lc/t/m/g/p2;
.source "TML"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lc/t/m/g/p2;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lc/t/m/g/g3$a;)Lc/t/m/g/h3;
    .locals 2

    .line 1
    new-instance v0, Lc/t/m/g/f3;

    new-instance v1, Lc/t/m/g/e3;

    invoke-direct {v1, p1}, Lc/t/m/g/e3;-><init>(Lc/t/m/g/g3$a;)V

    invoke-direct {v0, v1}, Lc/t/m/g/f3;-><init>(Lc/t/m/g/g3;)V

    return-object v0
.end method
