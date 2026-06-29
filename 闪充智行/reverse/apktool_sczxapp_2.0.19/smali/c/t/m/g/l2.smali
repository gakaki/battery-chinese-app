.class public Lc/t/m/g/l2;
.super Lc/t/m/g/j2;
.source "TML"


# instance fields
.field public a:I

.field public b:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lc/t/m/g/j2;-><init>()V

    .line 2
    iput p1, p0, Lc/t/m/g/l2;->a:I

    .line 3
    iput p2, p0, Lc/t/m/g/l2;->b:I

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    const/16 v0, 0x2715

    return v0
.end method

.method public b()I
    .locals 1

    .line 1
    iget v0, p0, Lc/t/m/g/l2;->a:I

    return v0
.end method

.method public c()I
    .locals 1

    .line 1
    iget v0, p0, Lc/t/m/g/l2;->b:I

    return v0
.end method
