.class public Lcom/taobao/monitor/impl/common/a;
.super Ljava/lang/Object;
.source "APMContext.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/taobao/monitor/impl/common/a$a;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/taobao/monitor/impl/common/a$1;)V
    .locals 0

    .line 6
    invoke-direct {p0}, Lcom/taobao/monitor/impl/common/a;-><init>()V

    return-void
.end method

.method public static a()Lcom/taobao/monitor/impl/common/a;
    .locals 1

    .line 32
    invoke-static {}, Lcom/taobao/monitor/impl/common/a$a;->b()Lcom/taobao/monitor/impl/common/a;

    move-result-object v0

    return-object v0
.end method

.method public static a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;
    .locals 0

    .line 36
    invoke-static {p0}, Lcom/taobao/monitor/impl/trace/g;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object p0

    return-object p0
.end method
