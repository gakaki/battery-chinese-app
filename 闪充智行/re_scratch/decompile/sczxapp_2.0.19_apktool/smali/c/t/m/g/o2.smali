.class public Lc/t/m/g/o2;
.super Lc/t/m/g/j2;
.source "TML"


# instance fields
.field public a:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lc/t/m/g/j2;-><init>()V

    .line 2
    iput p1, p0, Lc/t/m/g/o2;->a:I

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    const/16 v0, 0x2716

    return v0
.end method

.method public b()I
    .locals 1

    .line 1
    iget v0, p0, Lc/t/m/g/o2;->a:I

    return v0
.end method
