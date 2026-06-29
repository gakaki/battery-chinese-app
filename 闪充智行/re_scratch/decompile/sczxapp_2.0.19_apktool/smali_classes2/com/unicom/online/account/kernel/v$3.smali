.class final Lcom/unicom/online/account/kernel/v$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/unicom/online/account/kernel/ac$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/unicom/online/account/kernel/v;->a(Landroid/content/Context;ILcom/unicom/online/account/kernel/x;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic b:Landroid/content/Context;

.field final synthetic c:I

.field final synthetic d:Lcom/unicom/online/account/kernel/x;

.field final synthetic e:Lcom/unicom/online/account/kernel/v;


# direct methods
.method constructor <init>(Lcom/unicom/online/account/kernel/v;JLandroid/content/Context;ILcom/unicom/online/account/kernel/x;)V
    .locals 0

    iput-object p1, p0, Lcom/unicom/online/account/kernel/v$3;->e:Lcom/unicom/online/account/kernel/v;

    iput-wide p2, p0, Lcom/unicom/online/account/kernel/v$3;->a:J

    iput-object p4, p0, Lcom/unicom/online/account/kernel/v$3;->b:Landroid/content/Context;

    iput p5, p0, Lcom/unicom/online/account/kernel/v$3;->c:I

    iput-object p6, p0, Lcom/unicom/online/account/kernel/v$3;->d:Lcom/unicom/online/account/kernel/x;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(ZLjava/lang/Object;)V
    .locals 4

    if-eqz p1, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/unicom/online/account/kernel/v$3;->a:J

    sub-long/2addr v0, v2

    invoke-static {}, Lcom/unicom/online/account/kernel/e;->a()Lcom/unicom/online/account/kernel/d;

    move-result-object p1

    iput-wide v0, p1, Lcom/unicom/online/account/kernel/d;->b:J

    const-string p1, "selectDataChannel:"

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/unicom/online/account/kernel/ag;->b(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/unicom/online/account/kernel/v$3;->e:Lcom/unicom/online/account/kernel/v;

    iget-object v0, p0, Lcom/unicom/online/account/kernel/v$3;->b:Landroid/content/Context;

    iget v1, p0, Lcom/unicom/online/account/kernel/v$3;->c:I

    iget-object v2, p0, Lcom/unicom/online/account/kernel/v$3;->d:Lcom/unicom/online/account/kernel/x;

    invoke-virtual {p1, v0, v1, p2, v2}, Lcom/unicom/online/account/kernel/v;->a(Landroid/content/Context;ILjava/lang/Object;Lcom/unicom/online/account/kernel/x;)V

    return-void

    :cond_0
    iget-object p1, p0, Lcom/unicom/online/account/kernel/v$3;->d:Lcom/unicom/online/account/kernel/x;

    iget p2, p0, Lcom/unicom/online/account/kernel/v$3;->c:I

    const v0, 0x64193

    const-string/jumbo v1, "\u65e0\u6cd5\u5207\u6362\u81f3\u6570\u636e\u7f51\u7edc"

    invoke-interface {p1, p2, v0, v1}, Lcom/unicom/online/account/kernel/x;->a(IILjava/lang/String;)V

    return-void
.end method
