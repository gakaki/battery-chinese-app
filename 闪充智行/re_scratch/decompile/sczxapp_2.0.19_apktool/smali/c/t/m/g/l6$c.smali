.class public Lc/t/m/g/l6$c;
.super Ljava/lang/Object;
.source "TML"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/l6;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public a:Lc/t/m/g/e7;


# direct methods
.method public constructor <init>(Lc/t/m/g/v5;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lc/t/m/g/e7;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/l6$c;->a:Lc/t/m/g/e7;

    return-void
.end method

.method public run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lc/t/m/g/l6$c;->a:Lc/t/m/g/e7;

    if-eqz v0, :cond_0

    .line 5
    invoke-static {}, Lc/t/m/g/i2;->a()Lc/t/m/g/i2;

    move-result-object v1

    invoke-virtual {v1, v0}, Lc/t/m/g/i2;->a(Lc/t/m/g/j2;)V

    :cond_0
    return-void
.end method
