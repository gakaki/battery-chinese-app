.class final Lcom/taobao/monitor/b$2;
.super Ljava/lang/Object;
.source "ProcedureLauncher.java"

# interfaces
.implements Lcom/taobao/monitor/b$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/monitor/b;->b(Landroid/content/Context;Ljava/util/Map;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/taobao/monitor/b$a<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 1

    .line 82
    invoke-static {}, Lcom/taobao/monitor/e/a;->b()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .locals 1

    .line 79
    invoke-virtual {p0}, Lcom/taobao/monitor/b$2;->a()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
