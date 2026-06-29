.class public Lcom/taobao/monitor/d/b;
.super Ljava/lang/Object;
.source "NetworkSenderProxy.java"

# interfaces
.implements Lcom/taobao/monitor/d/a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/taobao/monitor/d/b$a;
    }
.end annotation


# instance fields
.field private a:Lcom/taobao/monitor/d/a;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    new-instance v0, Lcom/taobao/monitor/d/b$1;

    invoke-direct {v0, p0}, Lcom/taobao/monitor/d/b$1;-><init>(Lcom/taobao/monitor/d/b;)V

    iput-object v0, p0, Lcom/taobao/monitor/d/b;->a:Lcom/taobao/monitor/d/a;

    return-void
.end method

.method synthetic constructor <init>(Lcom/taobao/monitor/d/b$1;)V
    .locals 0

    .line 3
    invoke-direct {p0}, Lcom/taobao/monitor/d/b;-><init>()V

    return-void
.end method

.method public static a()Lcom/taobao/monitor/d/b;
    .locals 1

    .line 15
    sget-object v0, Lcom/taobao/monitor/d/b$a;->b:Lcom/taobao/monitor/d/b;

    return-object v0
.end method


# virtual methods
.method public a(Lcom/taobao/monitor/d/a;)Lcom/taobao/monitor/d/b;
    .locals 0

    .line 19
    iput-object p1, p0, Lcom/taobao/monitor/d/b;->a:Lcom/taobao/monitor/d/a;

    return-object p0
.end method

.method public b(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/taobao/monitor/d/b;->a:Lcom/taobao/monitor/d/a;

    if-eqz v0, :cond_0

    .line 26
    invoke-interface {v0, p1, p2}, Lcom/taobao/monitor/d/a;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
