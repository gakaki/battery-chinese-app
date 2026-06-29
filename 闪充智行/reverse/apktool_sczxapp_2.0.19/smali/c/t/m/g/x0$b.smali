.class public Lc/t/m/g/x0$b;
.super Ljava/lang/Object;
.source "TML"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/x0;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field public final synthetic a:Lc/t/m/g/x0;


# direct methods
.method public constructor <init>(Lc/t/m/g/x0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/x0$b;->a:Lc/t/m/g/x0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lc/t/m/g/x0$b;->a:Lc/t/m/g/x0;

    invoke-static {v0}, Lc/t/m/g/x0;->a(Lc/t/m/g/x0;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 4
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "rsa url: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lc/t/m/g/x0$b;->a:Lc/t/m/g/x0;

    invoke-static {v1}, Lc/t/m/g/x0;->b(Lc/t/m/g/x0;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UpdateRsaPublicKey"

    invoke-static {v1, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    iget-object v0, p0, Lc/t/m/g/x0$b;->a:Lc/t/m/g/x0;

    invoke-static {v0}, Lc/t/m/g/x0;->b(Lc/t/m/g/x0;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lc/t/m/g/x0$b$a;

    invoke-direct {v1, p0}, Lc/t/m/g/x0$b$a;-><init>(Lc/t/m/g/x0$b;)V

    invoke-static {v0, v1}, Lc/t/m/g/o4;->a(Ljava/lang/String;Ljava/lang/Object;)[B

    return-void
.end method
