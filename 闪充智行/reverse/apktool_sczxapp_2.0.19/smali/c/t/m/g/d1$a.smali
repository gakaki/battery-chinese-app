.class public Lc/t/m/g/d1$a;
.super Ljava/lang/Object;
.source "TML"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lc/t/m/g/d1;->a(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:Landroid/content/Context;

.field public final synthetic c:Lc/t/m/g/d1;


# direct methods
.method public constructor <init>(Lc/t/m/g/d1;Ljava/lang/String;Landroid/content/Context;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/d1$a;->c:Lc/t/m/g/d1;

    iput-object p2, p0, Lc/t/m/g/d1$a;->a:Ljava/lang/String;

    iput-object p3, p0, Lc/t/m/g/d1$a;->b:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v0, "ASUS"

    .line 1
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/d1$a;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    new-instance v0, Lc/t/m/g/c1;

    iget-object v1, p0, Lc/t/m/g/d1$a;->b:Landroid/content/Context;

    invoke-direct {v0, v1}, Lc/t/m/g/c1;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lc/t/m/g/d1$a;->c:Lc/t/m/g/d1;

    invoke-static {v1}, Lc/t/m/g/d1;->a(Lc/t/m/g/d1;)Lc/t/m/g/d1$b;

    move-result-object v1

    invoke-virtual {v0, v1}, Lc/t/m/g/c1;->a(Lc/t/m/g/d1$b;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :cond_0
    const-string v0, "HUAWEI"

    .line 4
    :try_start_1
    iget-object v1, p0, Lc/t/m/g/d1$a;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 5
    new-instance v0, Lc/t/m/g/e1;

    iget-object v1, p0, Lc/t/m/g/d1$a;->b:Landroid/content/Context;

    invoke-direct {v0, v1}, Lc/t/m/g/e1;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lc/t/m/g/d1$a;->c:Lc/t/m/g/d1;

    invoke-static {v1}, Lc/t/m/g/d1;->a(Lc/t/m/g/d1;)Lc/t/m/g/d1$b;

    move-result-object v1

    invoke-virtual {v0, v1}, Lc/t/m/g/e1;->a(Lc/t/m/g/d1$b;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :cond_1
    const-string v0, "OPPO"

    .line 7
    :try_start_2
    iget-object v1, p0, Lc/t/m/g/d1$a;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 8
    new-instance v0, Lc/t/m/g/j1;

    iget-object v1, p0, Lc/t/m/g/d1$a;->b:Landroid/content/Context;

    invoke-direct {v0, v1}, Lc/t/m/g/j1;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lc/t/m/g/d1$a;->c:Lc/t/m/g/d1;

    invoke-static {v1}, Lc/t/m/g/d1;->a(Lc/t/m/g/d1;)Lc/t/m/g/d1$b;

    move-result-object v1

    invoke-virtual {v0, v1}, Lc/t/m/g/j1;->a(Lc/t/m/g/d1$b;)Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :cond_2
    const-string v0, "ONEPLUS"

    .line 10
    :try_start_3
    iget-object v1, p0, Lc/t/m/g/d1$a;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 11
    new-instance v0, Lc/t/m/g/i1;

    iget-object v1, p0, Lc/t/m/g/d1$a;->b:Landroid/content/Context;

    invoke-direct {v0, v1}, Lc/t/m/g/i1;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lc/t/m/g/d1$a;->c:Lc/t/m/g/d1;

    invoke-static {v1}, Lc/t/m/g/d1;->a(Lc/t/m/g/d1;)Lc/t/m/g/d1$b;

    move-result-object v1

    invoke-virtual {v0, v1}, Lc/t/m/g/i1;->a(Lc/t/m/g/d1$b;)Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    return-void

    :cond_3
    const-string v0, "ZTE"

    .line 13
    :try_start_4
    iget-object v1, p0, Lc/t/m/g/d1$a;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 14
    new-instance v0, Lc/t/m/g/m1;

    iget-object v1, p0, Lc/t/m/g/d1$a;->b:Landroid/content/Context;

    invoke-direct {v0, v1}, Lc/t/m/g/m1;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lc/t/m/g/d1$a;->c:Lc/t/m/g/d1;

    invoke-static {v1}, Lc/t/m/g/d1;->a(Lc/t/m/g/d1;)Lc/t/m/g/d1$b;

    move-result-object v1

    invoke-virtual {v0, v1}, Lc/t/m/g/m1;->a(Lc/t/m/g/d1$b;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    return-void

    :cond_4
    const-string v0, "FERRMEOS"

    .line 16
    :try_start_5
    iget-object v1, p0, Lc/t/m/g/d1$a;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    iget-object v0, p0, Lc/t/m/g/d1$a;->c:Lc/t/m/g/d1;

    invoke-virtual {v0}, Lc/t/m/g/d1;->b()Z

    move-result v0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    if-eqz v0, :cond_5

    goto :goto_1

    :cond_5
    const-string v0, "SSUI"

    .line 19
    :try_start_6
    iget-object v1, p0, Lc/t/m/g/d1$a;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p0, Lc/t/m/g/d1$a;->c:Lc/t/m/g/d1;

    invoke-virtual {v0}, Lc/t/m/g/d1;->c()Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_0

    :cond_6
    return-void

    .line 20
    :cond_7
    :goto_0
    new-instance v0, Lc/t/m/g/m1;

    iget-object v1, p0, Lc/t/m/g/d1$a;->b:Landroid/content/Context;

    invoke-direct {v0, v1}, Lc/t/m/g/m1;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lc/t/m/g/d1$a;->c:Lc/t/m/g/d1;

    invoke-static {v1}, Lc/t/m/g/d1;->a(Lc/t/m/g/d1;)Lc/t/m/g/d1$b;

    move-result-object v1

    invoke-virtual {v0, v1}, Lc/t/m/g/m1;->a(Lc/t/m/g/d1$b;)V

    return-void

    .line 21
    :cond_8
    :goto_1
    new-instance v0, Lc/t/m/g/m1;

    iget-object v1, p0, Lc/t/m/g/d1$a;->b:Landroid/content/Context;

    invoke-direct {v0, v1}, Lc/t/m/g/m1;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lc/t/m/g/d1$a;->c:Lc/t/m/g/d1;

    invoke-static {v1}, Lc/t/m/g/d1;->a(Lc/t/m/g/d1;)Lc/t/m/g/d1$b;

    move-result-object v1

    invoke-virtual {v0, v1}, Lc/t/m/g/m1;->a(Lc/t/m/g/d1$b;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 27
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getIDFromNewThead error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DevicesIDsHelper"

    invoke-static {v1, v0}, Lc/t/m/g/u4;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
