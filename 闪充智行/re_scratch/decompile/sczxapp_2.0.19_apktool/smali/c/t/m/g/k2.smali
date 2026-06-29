.class public abstract Lc/t/m/g/k2;
.super Ljava/lang/Object;
.source "TML"

# interfaces
.implements Ljava/util/Observer;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract a(Lc/t/m/g/j2;)V
.end method

.method public update(Ljava/util/Observable;Ljava/lang/Object;)V
    .locals 0

    .line 1
    instance-of p1, p2, Lc/t/m/g/j2;

    if-eqz p1, :cond_0

    .line 2
    check-cast p2, Lc/t/m/g/j2;

    invoke-virtual {p0, p2}, Lc/t/m/g/k2;->a(Lc/t/m/g/j2;)V

    :cond_0
    return-void
.end method
