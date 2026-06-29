.class public Lc/t/m/g/v8$a;
.super Lc/t/m/g/k2;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/v8;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lc/t/m/g/v8;


# direct methods
.method public constructor <init>(Lc/t/m/g/v8;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/v8$a;->a:Lc/t/m/g/v8;

    invoke-direct {p0}, Lc/t/m/g/k2;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lc/t/m/g/j2;)V
    .locals 3

    .line 1
    invoke-virtual {p1}, Lc/t/m/g/j2;->a()I

    move-result v0

    const/16 v1, 0x2711

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 3
    :cond_0
    check-cast p1, Lc/t/m/g/m2;

    if-eqz p1, :cond_1

    .line 5
    iget-object v0, p0, Lc/t/m/g/v8$a;->a:Lc/t/m/g/v8;

    invoke-static {v0}, Lc/t/m/g/v8;->a(Lc/t/m/g/v8;)Lc/t/m/g/v8$b;

    move-result-object v0

    iget-object p1, p1, Lc/t/m/g/m2;->a:Landroid/location/Location;

    const/16 v1, 0xfa5

    const/4 v2, 0x0

    invoke-static {v0, v1, v2, v2, p1}, Lc/t/m/g/n4;->b(Landroid/os/Handler;IIILjava/lang/Object;)Z

    :cond_1
    :goto_0
    return-void
.end method
