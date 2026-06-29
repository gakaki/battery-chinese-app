.class public final Lcom/amap/api/col/3l/hb;
.super Ljava/lang/Object;
.source "MsgProcessorDelegate.java"


# instance fields
.field private a:Landroid/content/Context;

.field private b:Lcom/amap/api/col/3l/fu;

.field private c:Z

.field private d:Ljava/lang/String;

.field private e:Lcom/amap/api/col/3l/he;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 13
    iput-boolean v0, p0, Lcom/amap/api/col/3l/hb;->c:Z

    const-string v0, "40C27E38DCAD404B5465362914090908"

    .line 18
    iput-object v0, p0, Lcom/amap/api/col/3l/hb;->d:Ljava/lang/String;

    .line 19
    new-instance v1, Lcom/amap/api/col/3l/he;

    invoke-direct {v1, v0}, Lcom/amap/api/col/3l/he;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/amap/api/col/3l/hb;->e:Lcom/amap/api/col/3l/he;

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 1

    .line 1
    :try_start_0
    new-instance v0, Lcom/amap/api/col/3l/fu$a;

    invoke-direct {v0, p3, p4, p3}, Lcom/amap/api/col/3l/fu$a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, p6}, Lcom/amap/api/col/3l/fu$a;->a([Ljava/lang/String;)Lcom/amap/api/col/3l/fu$a;

    move-result-object p3

    invoke-virtual {p3, p5}, Lcom/amap/api/col/3l/fu$a;->a(Ljava/lang/String;)Lcom/amap/api/col/3l/fu$a;

    move-result-object p3

    invoke-virtual {p3}, Lcom/amap/api/col/3l/fu$a;->a()Lcom/amap/api/col/3l/fu;

    move-result-object p3

    if-eqz p1, :cond_0

    .line 2
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/hb;->a:Landroid/content/Context;

    .line 3
    iput-object p3, p0, Lcom/amap/api/col/3l/hb;->b:Lcom/amap/api/col/3l/fu;

    .line 4
    iput-boolean p2, p0, Lcom/amap/api/col/3l/hb;->c:Z

    .line 7
    iget-object p2, p0, Lcom/amap/api/col/3l/hb;->e:Lcom/amap/api/col/3l/he;

    invoke-virtual {p2, p1, p3}, Lcom/amap/api/col/3l/he;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;)V
    :try_end_0
    .catch Lcom/amap/api/col/3l/fi; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/amap/api/col/3l/hb;->e:Lcom/amap/api/col/3l/he;

    iget-object v1, p0, Lcom/amap/api/col/3l/hb;->a:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/he;->a(Landroid/content/Context;)Ljava/util/List;

    move-result-object v5

    .line 2
    sget-object v0, Lcom/amap/api/col/3l/hc$a;->a:Lcom/amap/api/col/3l/hc;

    .line 3
    iget-object v2, p0, Lcom/amap/api/col/3l/hb;->a:Landroid/content/Context;

    iget-boolean v6, p0, Lcom/amap/api/col/3l/hb;->c:Z

    iget-object v7, p0, Lcom/amap/api/col/3l/hb;->b:Lcom/amap/api/col/3l/fu;

    move-object v3, p1

    move-object v4, p2

    invoke-static/range {v2 .. v7}, Lcom/amap/api/col/3l/hc;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLcom/amap/api/col/3l/fu;)Z

    return-void
.end method
