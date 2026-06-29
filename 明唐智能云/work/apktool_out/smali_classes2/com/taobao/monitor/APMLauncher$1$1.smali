.class Lcom/taobao/monitor/APMLauncher$1$1;
.super Ljava/lang/Object;
.source "APMLauncher.java"

# interfaces
.implements Landroid/os/MessageQueue$IdleHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/monitor/APMLauncher$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/taobao/monitor/APMLauncher$1;


# direct methods
.method constructor <init>(Lcom/taobao/monitor/APMLauncher$1;)V
    .locals 0

    .line 159
    iput-object p1, p0, Lcom/taobao/monitor/APMLauncher$1$1;->a:Lcom/taobao/monitor/APMLauncher$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public queueIdle()Z
    .locals 2

    .line 163
    sget v0, Lcom/taobao/monitor/impl/data/GlobalStats;->createdPageCount:I

    if-nez v0, :cond_0

    const-string v0, "HOT"

    .line 164
    sput-object v0, Lcom/taobao/monitor/impl/processor/launcher/b;->c:Ljava/lang/String;

    const/4 v1, 0x1

    .line 165
    sput-boolean v1, Lcom/taobao/monitor/impl/processor/launcher/b;->isBackgroundLaunch:Z

    .line 166
    invoke-static {}, Lcom/taobao/monitor/APMLauncher;->access$000()Lcom/taobao/application/common/data/c;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/taobao/application/common/data/c;->a(Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
