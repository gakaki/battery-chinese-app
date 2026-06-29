.class public Lc/t/m/g/f3$a;
.super Ljava/lang/Object;
.source "TML"

# interfaces
.implements Lc/t/m/g/x0$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lc/t/m/g/f3;-><init>(Lc/t/m/g/g3;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lc/t/m/g/f3;


# direct methods
.method public constructor <init>(Lc/t/m/g/f3;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/f3$a;->a:Lc/t/m/g/f3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 2

    const-string v0, "CommEncryptRsaAes"

    const-string v1, "onPublicKeyUpdateFailed"

    .line 6
    invoke-static {v0, v1}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a([BLjava/lang/String;)V
    .locals 2

    const-string v0, "CommEncryptRsaAes"

    const-string v1, "onPublicKeyChanged"

    .line 1
    invoke-static {v0, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    iget-object v0, p0, Lc/t/m/g/f3$a;->a:Lc/t/m/g/f3;

    invoke-virtual {v0, p1, p2}, Lc/t/m/g/f3;->a([BLjava/lang/String;)V

    .line 3
    iget-object p1, p0, Lc/t/m/g/f3$a;->a:Lc/t/m/g/f3;

    invoke-static {p1}, Lc/t/m/g/f3;->a(Lc/t/m/g/f3;)Lc/t/m/g/d3;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 5
    invoke-interface {p1}, Lc/t/m/g/d3;->a()V

    :cond_0
    return-void
.end method
