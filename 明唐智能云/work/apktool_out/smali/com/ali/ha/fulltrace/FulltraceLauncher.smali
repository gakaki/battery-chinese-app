.class public Lcom/ali/ha/fulltrace/FulltraceLauncher;
.super Ljava/lang/Object;
.source "FulltraceLauncher.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static init(Landroid/app/Application;Ljava/util/HashMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Application;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "appVersion"

    .line 12
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sput-object v0, Lcom/ali/ha/fulltrace/FTHeader;->appVersion:Ljava/lang/String;

    const-string v0, "appBuild"

    .line 13
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sput-object v0, Lcom/ali/ha/fulltrace/FTHeader;->appBuild:Ljava/lang/String;

    const-string v0, "appId"

    .line 14
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sput-object v0, Lcom/ali/ha/fulltrace/FTHeader;->appId:Ljava/lang/String;

    const-string v0, "appKey"

    .line 15
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sput-object v0, Lcom/ali/ha/fulltrace/FTHeader;->appKey:Ljava/lang/String;

    const-string v0, "channel"

    .line 16
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sput-object v0, Lcom/ali/ha/fulltrace/FTHeader;->channel:Ljava/lang/String;

    const-string v0, "utdid"

    .line 17
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sput-object v0, Lcom/ali/ha/fulltrace/FTHeader;->utdid:Ljava/lang/String;

    const-string v0, "userId"

    .line 18
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sput-object v0, Lcom/ali/ha/fulltrace/FTHeader;->userId:Ljava/lang/String;

    const-string v0, "userNick"

    .line 19
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sput-object v0, Lcom/ali/ha/fulltrace/FTHeader;->userNick:Ljava/lang/String;

    const-string v0, "ttid"

    .line 20
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sput-object v0, Lcom/ali/ha/fulltrace/FTHeader;->ttid:Ljava/lang/String;

    const-string v0, "apmVersion"

    .line 21
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sput-object v0, Lcom/ali/ha/fulltrace/FTHeader;->apmVersion:Ljava/lang/String;

    const-string v0, "brand"

    .line 22
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sput-object v0, Lcom/ali/ha/fulltrace/FTHeader;->brand:Ljava/lang/String;

    const-string v0, "deviceModel"

    .line 23
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sput-object v0, Lcom/ali/ha/fulltrace/FTHeader;->deviceModel:Ljava/lang/String;

    const-string v0, "clientIp"

    .line 24
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sput-object v0, Lcom/ali/ha/fulltrace/FTHeader;->clientIp:Ljava/lang/String;

    const-string v0, "os"

    .line 25
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sput-object v0, Lcom/ali/ha/fulltrace/FTHeader;->os:Ljava/lang/String;

    const-string v0, "osVersion"

    .line 26
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sput-object v0, Lcom/ali/ha/fulltrace/FTHeader;->osVersion:Ljava/lang/String;

    const-string v0, "processName"

    .line 27
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    sput-object p1, Lcom/ali/ha/fulltrace/FTHeader;->processName:Ljava/lang/String;

    .line 29
    invoke-static {}, Lcom/ali/ha/fulltrace/FulltraceGlobal;->instance()Lcom/ali/ha/fulltrace/FulltraceGlobal;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ali/ha/fulltrace/FulltraceGlobal;->dumpHandler()Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/ali/ha/fulltrace/FulltraceLauncher$1;

    invoke-direct {v0, p0}, Lcom/ali/ha/fulltrace/FulltraceLauncher$1;-><init>(Landroid/app/Application;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
