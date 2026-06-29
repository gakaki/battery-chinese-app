.class public Lc/t/m/g/q0$c;
.super Ljava/lang/Object;
.source "TML"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/q0;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "c"
.end annotation


# instance fields
.field public final synthetic a:Lc/t/m/g/q0;


# direct methods
.method public constructor <init>(Lc/t/m/g/q0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/q0$c;->a:Lc/t/m/g/q0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lc/t/m/g/q0;Lc/t/m/g/q0$a;)V
    .locals 0

    .line 2
    invoke-direct {p0, p1}, Lc/t/m/g/q0$c;-><init>(Lc/t/m/g/q0;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    new-instance v0, Lc/t/m/g/q0$b;

    iget-object v1, p0, Lc/t/m/g/q0$c;->a:Lc/t/m/g/q0;

    invoke-direct {v0, v1}, Lc/t/m/g/q0$b;-><init>(Lc/t/m/g/q0;)V

    invoke-static {v0}, Lc/t/m/g/h5;->a(Lc/t/m/g/r4;)V

    return-void
.end method
