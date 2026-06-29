.class Lcom/taobao/monitor/adapter/b$a;
.super Ljava/lang/Object;
.source "TBAPMAdapterSubTaskManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/taobao/monitor/adapter/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private b:J

.field private c:J

.field private c:Z

.field private cpuStartTime:J

.field private d:Ljava/lang/String;

.field private startTime:J


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/taobao/monitor/adapter/b$a;)J
    .locals 2

    .line 19
    iget-wide v0, p0, Lcom/taobao/monitor/adapter/b$a;->startTime:J

    return-wide v0
.end method

.method static synthetic a(Lcom/taobao/monitor/adapter/b$a;)Ljava/lang/String;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/taobao/monitor/adapter/b$a;->d:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic a(Lcom/taobao/monitor/adapter/b$a;)Z
    .locals 0

    .line 19
    iget-boolean p0, p0, Lcom/taobao/monitor/adapter/b$a;->c:Z

    return p0
.end method

.method static synthetic b(Lcom/taobao/monitor/adapter/b$a;)J
    .locals 2

    .line 19
    iget-wide v0, p0, Lcom/taobao/monitor/adapter/b$a;->cpuStartTime:J

    return-wide v0
.end method

.method static synthetic c(Lcom/taobao/monitor/adapter/b$a;)J
    .locals 2

    .line 19
    iget-wide v0, p0, Lcom/taobao/monitor/adapter/b$a;->b:J

    return-wide v0
.end method

.method static synthetic d(Lcom/taobao/monitor/adapter/b$a;)J
    .locals 2

    .line 19
    iget-wide v0, p0, Lcom/taobao/monitor/adapter/b$a;->c:J

    return-wide v0
.end method
