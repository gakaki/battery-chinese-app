.class public Lcom/ali/ha/fulltrace/ProtocolConstants;
.super Ljava/lang/Object;
.source "ProtocolConstants.java"


# static fields
.field public static EVENT_APP_START_UP_BEGIN:S = 0x1s

.field public static EVENT_APP_START_UP_END:S = 0x2s

.field public static EVENT_BACKGROUD:S = 0x7s

.field public static EVENT_BACKGROUND_LAUNCH:S = 0x22s

.field public static EVENT_CPU_USAGE:S = 0x8s

.field public static EVENT_CRASH:S = 0x15s

.field public static EVENT_DISPLAYED:S = 0x17s

.field public static EVENT_FINISH_LOAD_PAGE:S = 0x5s

.field public static EVENT_FIRST_DRAW:S = 0x18s

.field public static EVENT_FIRST_INTERACTION:S = 0x19s

.field public static EVENT_FLING:S = 0x21s

.field public static EVENT_FOREGROUND:S = 0x6s

.field public static EVENT_FPS:S = 0x10s

.field public static EVENT_GC:S = 0x16s

.field public static EVENT_JANK:S = 0x14s

.field public static EVENT_LAUNCHER_USABLE:S = 0x23s

.field public static EVENT_MEM_USAGE:S = 0x9s

.field public static EVENT_OPEN_APP_FROM_URL:S = 0x3s

.field public static EVENT_OPEN_PAGE:S = 0x4s

.field public static EVENT_RECEIVE_MEMORY_WARN:S = 0x13s

.field public static EVENT_SCROLL:S = 0x12s

.field public static EVENT_TAP:S = 0x11s

.field public static EVENT_USABLE:S = 0x20s

.field public static PROTOCAL_APP_START_UP_BEGIN:Ljava/lang/String; = "startupBegin firstInstall:z,isBackgroundLaunch:z,type:u4:u1*"

.field public static PROTOCAL_APP_START_UP_END:Ljava/lang/String; = "startupEnd"

.field public static PROTOCAL_BACKGROUD:Ljava/lang/String; = "background"

.field public static PROTOCAL_CPU_USAGE:Ljava/lang/String; = "cpuUsage cpuUsageOfApp:f,cpuUsageOfDevice:f"

.field public static PROTOCAL_CRASH:Ljava/lang/String; = "crash"

.field public static PROTOCAL_DISPLAYED:Ljava/lang/String; = "displayed"

.field public static PROTOCAL_FINISH_LOAD_PAGE:Ljava/lang/String; = "finishLoadPage page:u4:u1*,duration:f,freeMemory:f,residentMemory:f,virtualMemory:f,cpuUsageOfApp:f,cpuUsageOfDevice:f"

.field public static PROTOCAL_FIRST_DRAW:Ljava/lang/String; = "firstDraw"

.field public static PROTOCAL_FIRST_INTERACTION:Ljava/lang/String; = "firstInteraction"

.field public static PROTOCAL_FLING:Ljava/lang/String; = "fling direction:u1"

.field public static PROTOCAL_FOREGROUND:Ljava/lang/String; = "foreground"

.field public static PROTOCAL_FPS:Ljava/lang/String; = "fps loadFps:f,useFps:f"

.field public static PROTOCAL_GC:Ljava/lang/String; = "gc"

.field public static PROTOCAL_JANK:Ljava/lang/String; = "jank"

.field public static PROTOCAL_LAUNCHER_USEBLE:Ljava/lang/String; = "launcherUsable duration:f"

.field public static PROTOCAL_MEM_USAGE:Ljava/lang/String; = "memoryUsage freeMemory:f,residentMemory:f,virtualMemory:f"

.field public static PROTOCAL_OPEN_APP_FROM_URL:Ljava/lang/String; = "openApplicationFromUrl url:u4:u1*"

.field public static PROTOCAL_OPEN_PAGE:Ljava/lang/String; = "openPage page:u4:u1*,freeMemory:f,residentMemory:f,virtualMemory:f,cpuUsageOfApp:f,cpuUsageOfDevice:f"

.field public static PROTOCAL_RECEIVE_MEMORY_WARN:Ljava/lang/String; = "receiveMemoryWarning level:f"

.field public static PROTOCAL_SCROLL:Ljava/lang/String; = "scroll beginX:f,endX:f,beginY:f,endY:f"

.field public static PROTOCAL_TAP:Ljava/lang/String; = "tap x:f,y:f,isLongTouch:z"

.field public static PROTOCAL_USABLE:Ljava/lang/String; = "usable duration:f"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDocTypeDescriptor()V
    .locals 9

    .line 102
    invoke-static {}, Lcom/ali/ha/fulltrace/ProtocolConstants;->getTypeDescriptor()Ljava/util/HashMap;

    move-result-object v0

    .line 103
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 104
    new-instance v0, Lcom/ali/ha/fulltrace/ProtocolConstants$1;

    invoke-direct {v0}, Lcom/ali/ha/fulltrace/ProtocolConstants$1;-><init>()V

    invoke-static {v1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const/4 v0, 0x1

    new-array v2, v0, [Ljava/lang/Object;

    const-string v3, "*type-descriptors"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "ProtocolConstants"

    .line 113
    invoke-static {v3, v2}, Lcom/ali/ha/fulltrace/logger/Logger;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 114
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 115
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    new-array v5, v0, [Ljava/lang/Object;

    .line 116
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    new-array v7, v0, [Ljava/lang/Object;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v4

    const-string v8, "0x%04X"

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v5, v4

    invoke-static {v3, v5}, Lcom/ali/ha/fulltrace/logger/Logger;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "*end"

    aput-object v1, v0, v4

    .line 118
    invoke-static {v3, v0}, Lcom/ali/ha/fulltrace/logger/Logger;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static getTypeDescriptor()Ljava/util/HashMap;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 66
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 67
    sget-short v1, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_APP_START_UP_BEGIN:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/ha/fulltrace/ProtocolConstants;->PROTOCAL_APP_START_UP_BEGIN:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    sget-short v1, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_APP_START_UP_END:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/ha/fulltrace/ProtocolConstants;->PROTOCAL_APP_START_UP_END:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    sget-short v1, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_OPEN_APP_FROM_URL:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/ha/fulltrace/ProtocolConstants;->PROTOCAL_OPEN_APP_FROM_URL:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    sget-short v1, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_OPEN_PAGE:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/ha/fulltrace/ProtocolConstants;->PROTOCAL_OPEN_PAGE:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    sget-short v1, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_FINISH_LOAD_PAGE:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/ha/fulltrace/ProtocolConstants;->PROTOCAL_FINISH_LOAD_PAGE:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    sget-short v1, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_FOREGROUND:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/ha/fulltrace/ProtocolConstants;->PROTOCAL_FOREGROUND:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    sget-short v1, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_BACKGROUD:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/ha/fulltrace/ProtocolConstants;->PROTOCAL_BACKGROUD:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    sget-short v1, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_CPU_USAGE:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/ha/fulltrace/ProtocolConstants;->PROTOCAL_CPU_USAGE:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    sget-short v1, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_MEM_USAGE:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/ha/fulltrace/ProtocolConstants;->PROTOCAL_MEM_USAGE:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    sget-short v1, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_FPS:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/ha/fulltrace/ProtocolConstants;->PROTOCAL_FPS:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    sget-short v1, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_TAP:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/ha/fulltrace/ProtocolConstants;->PROTOCAL_TAP:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    sget-short v1, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_SCROLL:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/ha/fulltrace/ProtocolConstants;->PROTOCAL_SCROLL:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    sget-short v1, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_RECEIVE_MEMORY_WARN:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/ha/fulltrace/ProtocolConstants;->PROTOCAL_RECEIVE_MEMORY_WARN:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    sget-short v1, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_JANK:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/ha/fulltrace/ProtocolConstants;->PROTOCAL_JANK:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    sget-short v1, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_CRASH:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/ha/fulltrace/ProtocolConstants;->PROTOCAL_CRASH:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    sget-short v1, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_GC:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/ha/fulltrace/ProtocolConstants;->PROTOCAL_GC:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    sget-short v1, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_DISPLAYED:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/ha/fulltrace/ProtocolConstants;->PROTOCAL_DISPLAYED:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    sget-short v1, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_FIRST_DRAW:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/ha/fulltrace/ProtocolConstants;->PROTOCAL_FIRST_DRAW:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    sget-short v1, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_FIRST_INTERACTION:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/ha/fulltrace/ProtocolConstants;->PROTOCAL_FIRST_INTERACTION:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    sget-short v1, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_USABLE:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/ha/fulltrace/ProtocolConstants;->PROTOCAL_USABLE:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    sget-short v1, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_FLING:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/ha/fulltrace/ProtocolConstants;->PROTOCAL_FLING:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    sget-short v1, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_LAUNCHER_USABLE:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/ha/fulltrace/ProtocolConstants;->PROTOCAL_LAUNCHER_USEBLE:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method
