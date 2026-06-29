.class public Lc/t/m/g/p6$c$a;
.super Ljava/lang/Object;
.source "TML"

# interfaces
.implements Lc/t/m/g/t6$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/p6$c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lc/t/m/g/p6$c;


# direct methods
.method public constructor <init>(Lc/t/m/g/p6$c;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/p6$c$a;->a:Lc/t/m/g/p6$c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lc/t/m/g/v7;I)V
    .locals 3

    .line 1
    iget-object v0, p0, Lc/t/m/g/p6$c$a;->a:Lc/t/m/g/p6$c;

    iget-object v0, v0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->w(Lc/t/m/g/p6;)Lc/t/m/g/t6;

    move-result-object v0

    invoke-static {v0}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lc/t/m/g/p6$c$a;->a:Lc/t/m/g/p6$c;

    iget-object v0, v0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->w(Lc/t/m/g/p6;)Lc/t/m/g/t6;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/t6;->a()Z

    .line 4
    :cond_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    const-string v1, "TxLocationManagerImpl"

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onTxNlpLocationChanged: error= "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    if-eqz p1, :cond_4

    .line 5
    sget-object v0, Lc/t/m/g/v7;->q:Lc/t/m/g/v7;

    if-ne p1, v0, :cond_2

    goto :goto_0

    .line 10
    :cond_2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p2

    if-eqz p2, :cond_3

    const-string p2, "nlp location is ok, update lastlocation"

    invoke-static {v1, p2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 11
    :cond_3
    iget-object p2, p0, Lc/t/m/g/p6$c$a;->a:Lc/t/m/g/p6$c;

    iget-object p2, p2, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    const/4 v0, 0x0

    invoke-static {p2, v0, p1}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;ILc/t/m/g/v7;)Z

    .line 12
    iget-object p1, p0, Lc/t/m/g/p6$c$a;->a:Lc/t/m/g/p6$c;

    invoke-static {p1, v0}, Lc/t/m/g/p6$c;->a(Lc/t/m/g/p6$c;I)V

    return-void

    .line 13
    :cond_4
    :goto_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_5

    const-string p1, "nlp location is failed, update lastlocation"

    invoke-static {v1, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    :cond_5
    iget-object p1, p0, Lc/t/m/g/p6$c$a;->a:Lc/t/m/g/p6$c;

    iget-object p1, p1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    sget-object v0, Lc/t/m/g/v7;->q:Lc/t/m/g/v7;

    invoke-static {p1, p2, v0}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;ILc/t/m/g/v7;)Z

    .line 15
    iget-object p1, p0, Lc/t/m/g/p6$c$a;->a:Lc/t/m/g/p6$c;

    invoke-static {p1, p2}, Lc/t/m/g/p6$c;->a(Lc/t/m/g/p6$c;I)V

    return-void
.end method
