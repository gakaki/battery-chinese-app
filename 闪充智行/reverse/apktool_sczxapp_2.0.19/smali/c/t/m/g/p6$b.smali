.class public Lc/t/m/g/p6$b;
.super Lc/t/m/g/k2;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/p6;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lc/t/m/g/p6;


# direct methods
.method public constructor <init>(Lc/t/m/g/p6;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/p6$b;->a:Lc/t/m/g/p6;

    invoke-direct {p0}, Lc/t/m/g/k2;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lc/t/m/g/j2;)V
    .locals 3

    .line 1
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    const-string v1, "TxLocManagerImpl#updateInner"

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "databus,BaseBusData type: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lc/t/m/g/j2;->a()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-virtual {p1}, Lc/t/m/g/j2;->a()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    return-void

    .line 19
    :pswitch_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "databus,BaseBusData type: 10006"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    :cond_1
    check-cast p1, Lc/t/m/g/o2;

    .line 21
    iget-object v0, p0, Lc/t/m/g/p6$b;->a:Lc/t/m/g/p6;

    invoke-virtual {p1}, Lc/t/m/g/o2;->b()I

    move-result p1

    invoke-static {v0, p1}, Lc/t/m/g/p6;->d(Lc/t/m/g/p6;I)V

    return-void

    .line 24
    :pswitch_1
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "databus,BaseBusData type: 10005"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    :cond_2
    check-cast p1, Lc/t/m/g/l2;

    .line 26
    iget-object v0, p0, Lc/t/m/g/p6$b;->a:Lc/t/m/g/p6;

    invoke-virtual {p1}, Lc/t/m/g/l2;->b()I

    move-result v1

    invoke-virtual {p1}, Lc/t/m/g/l2;->c()I

    move-result p1

    invoke-static {v0, v1, p1}, Lc/t/m/g/p6;->b(Lc/t/m/g/p6;II)V

    return-void

    .line 27
    :pswitch_2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "databus,BaseBusData type: 10004"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 28
    :cond_3
    check-cast p1, Lc/t/m/g/k7;

    .line 29
    iget-object v0, p0, Lc/t/m/g/p6$b;->a:Lc/t/m/g/p6;

    invoke-static {v0, p1}, Lc/t/m/g/p6;->c(Lc/t/m/g/p6;Lc/t/m/g/k7;)V

    return-void

    .line 32
    :pswitch_3
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "databus,BaseBusData type: 10003"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    :cond_4
    check-cast p1, Lc/t/m/g/e7;

    .line 34
    iget-object v0, p0, Lc/t/m/g/p6$b;->a:Lc/t/m/g/p6;

    invoke-static {v0, p1}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;Lc/t/m/g/e7;)V

    return-void

    .line 35
    :pswitch_4
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "databus,BaseBusData type: 10002"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    :cond_5
    check-cast p1, Lc/t/m/g/f7;

    .line 37
    iget-object v0, p0, Lc/t/m/g/p6$b;->a:Lc/t/m/g/p6;

    invoke-static {v0, p1}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;Lc/t/m/g/f7;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x2712
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
