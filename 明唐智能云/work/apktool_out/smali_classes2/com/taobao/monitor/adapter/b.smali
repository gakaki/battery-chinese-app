.class public Lcom/taobao/monitor/adapter/b;
.super Ljava/lang/Object;
.source "TBAPMAdapterSubTaskManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/taobao/monitor/adapter/b$a;
    }
.end annotation


# static fields
.field private static a:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/taobao/monitor/adapter/b$a;",
            ">;"
        }
    .end annotation
.end field

.field private static b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/taobao/monitor/procedure/IProcedure;",
            ">;"
        }
    .end annotation
.end field

.field private static b:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 28
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/taobao/monitor/adapter/b;->a:Ljava/util/Map;

    .line 29
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/taobao/monitor/adapter/b;->b:Ljava/util/Map;

    const/4 v0, 0x1

    .line 31
    sput-boolean v0, Lcom/taobao/monitor/adapter/b;->b:Z

    return-void
.end method

.method static synthetic a()Ljava/util/Map;
    .locals 1

    .line 17
    sget-object v0, Lcom/taobao/monitor/adapter/b;->a:Ljava/util/Map;

    return-object v0
.end method

.method protected static a()V
    .locals 1

    .line 122
    new-instance v0, Lcom/taobao/monitor/adapter/b$1;

    invoke-direct {v0}, Lcom/taobao/monitor/adapter/b$1;-><init>()V

    invoke-static {v0}, Lcom/taobao/monitor/adapter/b;->async(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic a(Z)Z
    .locals 0

    .line 17
    sput-boolean p0, Lcom/taobao/monitor/adapter/b;->b:Z

    return p0
.end method

.method private static async(Ljava/lang/Runnable;)V
    .locals 1

    .line 160
    invoke-static {}, Lcom/taobao/monitor/a;->a()Lcom/taobao/monitor/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/monitor/a;->handler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
