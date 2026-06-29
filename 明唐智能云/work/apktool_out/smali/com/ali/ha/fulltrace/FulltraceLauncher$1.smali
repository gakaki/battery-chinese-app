.class final Lcom/ali/ha/fulltrace/FulltraceLauncher$1;
.super Ljava/lang/Object;
.source "FulltraceLauncher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ali/ha/fulltrace/FulltraceLauncher;->init(Landroid/app/Application;Ljava/util/HashMap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$application:Landroid/app/Application;


# direct methods
.method constructor <init>(Landroid/app/Application;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/ali/ha/fulltrace/FulltraceLauncher$1;->val$application:Landroid/app/Application;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 32
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 33
    sget-object v1, Lcom/ali/ha/fulltrace/FTHeader;->appVersion:Ljava/lang/String;

    const-string v2, "appVersion"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    sget-object v1, Lcom/ali/ha/fulltrace/FTHeader;->appBuild:Ljava/lang/String;

    const-string v2, "appBuild"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    sget-object v1, Lcom/ali/ha/fulltrace/FTHeader;->appId:Ljava/lang/String;

    const-string v2, "appId"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    sget-object v1, Lcom/ali/ha/fulltrace/FTHeader;->appKey:Ljava/lang/String;

    const-string v2, "appKey"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    sget-object v1, Lcom/ali/ha/fulltrace/FTHeader;->channel:Ljava/lang/String;

    const-string v2, "channel"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    sget-object v1, Lcom/ali/ha/fulltrace/FTHeader;->utdid:Ljava/lang/String;

    const-string v2, "utdid"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    sget-object v1, Lcom/ali/ha/fulltrace/FTHeader;->userId:Ljava/lang/String;

    const-string v2, "userId"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    sget-object v1, Lcom/ali/ha/fulltrace/FTHeader;->userNick:Ljava/lang/String;

    const-string v2, "userNick"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    sget-object v1, Lcom/ali/ha/fulltrace/FTHeader;->ttid:Ljava/lang/String;

    const-string v2, "ttid"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    sget-object v1, Lcom/ali/ha/fulltrace/FTHeader;->apmVersion:Ljava/lang/String;

    const-string v2, "apmVersion"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    sget-object v1, Lcom/ali/ha/fulltrace/FTHeader;->session:Ljava/lang/String;

    const-string v2, "session"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    sget-object v1, Lcom/ali/ha/fulltrace/FTHeader;->processName:Ljava/lang/String;

    const-string v2, "processName"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 48
    sget-object v2, Lcom/ali/ha/fulltrace/FTHeader;->brand:Ljava/lang/String;

    const-string v3, "brand"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    sget-object v2, Lcom/ali/ha/fulltrace/FTHeader;->deviceModel:Ljava/lang/String;

    const-string v3, "deviceModel"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    sget-object v2, Lcom/ali/ha/fulltrace/FTHeader;->clientIp:Ljava/lang/String;

    const-string v3, "clientIp"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    sget-object v2, Lcom/ali/ha/fulltrace/FTHeader;->os:Ljava/lang/String;

    const-string v3, "os"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    sget-object v2, Lcom/ali/ha/fulltrace/FTHeader;->osVersion:Ljava/lang/String;

    const-string v3, "osVersion"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    invoke-static {}, Lcom/ali/ha/fulltrace/dump/DumpManager;->getInstance()Lcom/ali/ha/fulltrace/dump/DumpManager;

    move-result-object v2

    iget-object v3, p0, Lcom/ali/ha/fulltrace/FulltraceLauncher$1;->val$application:Landroid/app/Application;

    invoke-virtual {v2, v3, v0, v1}, Lcom/ali/ha/fulltrace/dump/DumpManager;->initTraceLog(Landroid/app/Application;Ljava/util/HashMap;Ljava/util/HashMap;)V

    .line 56
    invoke-static {}, Lcom/ali/ha/fulltrace/upload/UploadManager;->getInstance()Lcom/ali/ha/fulltrace/upload/UploadManager;

    move-result-object v0

    iget-object v1, p0, Lcom/ali/ha/fulltrace/FulltraceLauncher$1;->val$application:Landroid/app/Application;

    invoke-virtual {v0, v1}, Lcom/ali/ha/fulltrace/upload/UploadManager;->init(Landroid/app/Application;)V

    return-void
.end method
