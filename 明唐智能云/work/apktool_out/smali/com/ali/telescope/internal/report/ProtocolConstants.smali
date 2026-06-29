.class public Lcom/ali/telescope/internal/report/ProtocolConstants;
.super Ljava/lang/Object;
.source "ProtocolConstants.java"


# static fields
.field public static EVENT_ACTIVITY_CREATE:S = 0x101s

.field public static EVENT_ACTIVITY_DESOTRY:S = 0x106s

.field public static EVENT_ACTIVITY_OPEN_PREF:S = 0x204s

.field public static EVENT_ACTIVITY_PAGE_LOAD_FINISH:S = 0x108s

.field public static EVENT_ACTIVITY_PAGE_OPEN:S = 0x107s

.field public static EVENT_ACTIVITY_PAUSE:S = 0x104s

.field public static EVENT_ACTIVITY_RESUME:S = 0x103s

.field public static EVENT_ACTIVITY_START:S = 0x102s

.field public static EVENT_ACTIVITY_STOP:S = 0x105s

.field public static EVENT_ALARM_BG_LEAK:S = 0x30bs

.field public static EVENT_ALARM_BG_SET:S = 0x30as

.field public static EVENT_APP_BACKGROUND:S = 0x4s

.field public static EVENT_APP_FOREGROUND:S = 0x3s

.field public static EVENT_APP_START_UP_BEGIN:S = 0x1s

.field public static EVENT_APP_START_UP_END:S = 0x2s

.field public static EVENT_BACKGROUND_ACTION:S = 0x308s

.field public static EVENT_BITMAP_MEMORY:S = 0x303s

.field public static EVENT_COMPONENT_TRACE:S = 0x305s

.field public static EVENT_CPU:S = 0x202s

.field public static EVENT_FD_OVERFLOW:S = 0x309s

.field public static EVENT_FPS:S = 0x201s

.field public static EVENT_LAUNCH_TASK_END:S = 0x6s

.field public static EVENT_LAUNCH_TASK_START:S = 0x5s

.field public static EVENT_MAINTHREAD_BLOCK:S = 0x30cs

.field public static EVENT_MAINTHREAD_IO:S = 0x306s

.field public static EVENT_MEMORY:S = 0x203s

.field public static EVENT_MEMORY_LEAK:S = 0x301s

.field public static EVENT_ONLINE_ACTIVITY_LOAD:S = 0x404s

.field public static EVENT_ONLINE_ANR:S = 0x40as

.field public static EVENT_ONLINE_BLOCK_OR_CLOSE_GUARD:S = 0x403s

.field public static EVENT_ONLINE_BOOT_FINISH:S = 0x401s

.field public static EVENT_ONLINE_BOOT_PERFORMANCE:S = 0x40ds

.field public static EVENT_ONLINE_CREATE_PERFORMANCE_REPORT:S = 0x40es

.field public static EVENT_ONLINE_GOTO_SLEEP:S = 0x407s

.field public static EVENT_ONLINE_MEMORY_LEAK:S = 0x402s

.field public static EVENT_ONLINE_MEMORY_PROBLEM:S = 0x409s

.field public static EVENT_ONLINE_RESOURCE_BITMAP:S = 0x405s

.field public static EVENT_ONLINE_RESOURCE_CLEANER:S = 0x406s

.field public static EVENT_ONLINE_THREAD_IO_TIMES:S = 0x408s

.field public static EVENT_ONLINE_THREAD_POOL_PROBLEM:S = 0x40bs

.field public static EVENT_ONLINE_WHITE_SCREEN:S = 0x40cs

.field public static EVENT_RESOURCE_LEAK:S = 0x307s

.field public static EVENT_TRACE:S = 0x302s

.field public static EVENT_VIEW_HIERARCHY:S = 0x304s

.field public static PROTOCAL_ACTIVITY_CREATE:Ljava/lang/String; = "actCreate page:u4:u1*,pageHashCode:u4:u1*"

.field public static PROTOCAL_ACTIVITY_DESTORY:Ljava/lang/String; = "actDestory page:u4:u1*,pageHashCode:u4:u1*"

.field public static PROTOCAL_ACTIVITY_OPEN_PREF:Ljava/lang/String; = "viewOpenPref time:u8,viewOpenPrefArr:u4:array:u4[page_name=u4:u1*|page_load_time=u4|page_stay_time=u4|page_start_stamp=u8]"

.field public static PROTOCAL_ACTIVITY_PAGE_LOAD_FINISH:Ljava/lang/String; = "pageLoadFinish time:u8,page:u4:u1*,pageHashCode:u4:u1*,totalPss:u4,nativePss:u4,dalvikPss:u4,cpuUsageOfApp:u2,cpuUsageOfDevice:u2"

.field public static PROTOCAL_ACTIVITY_PAGE_OPEN:Ljava/lang/String; = "pageOpen page:u4:u1*,pageHashCode:u4:u1*,totalPss:u4,nativePss:u4,dalvikPss:u4,cpuUsageOfApp:u2,cpuUsageOfDevice:u2"

.field public static PROTOCAL_ACTIVITY_PAUSE:Ljava/lang/String; = "actPause page:u4:u1*,pageHashCode:u4:u1*"

.field public static PROTOCAL_ACTIVITY_RESUME:Ljava/lang/String; = "actResume page:u4:u1*,pageHashCode:u4:u1*"

.field public static PROTOCAL_ACTIVITY_START:Ljava/lang/String; = "actStart page:u4:u1*,pageHashCode:u4:u1*"

.field public static PROTOCAL_ACTIVITY_STOP:Ljava/lang/String; = "actStop page:u4:u1*,pageHashCode:u4:u1*"

.field public static PROTOCAL_ALARM_BG_LEAK:Ljava/lang/String; = "alarmBgLeak detail:u4:json"

.field public static PROTOCAL_ALARM_BG_SET:Ljava/lang/String; = "alarmBgSet detail:u4:json"

.field public static PROTOCAL_APP_BACKGROUD:Ljava/lang/String; = "background"

.field public static PROTOCAL_APP_FOREGROUND:Ljava/lang/String; = "foreground"

.field public static PROTOCAL_APP_START_UP_BEGIN:Ljava/lang/String; = "startupBegin"

.field public static PROTOCAL_APP_START_UP_END:Ljava/lang/String; = "startupEnd time:u8,bootType:u1,startTimeStamp:u8,boot1Duration:u8,totalPss:u4,nativePss:u4,dalvikPss:u4,cpuUsageOfApp:u2,cpuUsageOfDevice:u2"

.field public static PROTOCAL_BACKGROUND_ACTION:Ljava/lang/String; = "backGroundAction detail:u4:json"

.field public static PROTOCAL_BITMAP_MEMORY:Ljava/lang/String; = "bitmapMemory detail:u4:json"

.field public static PROTOCAL_COMPONENT_TRACE:Ljava/lang/String; = "componentTrace detail:u4:json"

.field public static PROTOCAL_CPU:Ljava/lang/String; = "cpu time:u8,cpuUsageOfApp:u2,cpuUsageOfDevice:u2"

.field public static PROTOCAL_FD_OVERFLOW:Ljava/lang/String; = "fdOverflow detail:u4:json"

.field public static PROTOCAL_FPS:Ljava/lang/String; = "fps fps:u2,page:u4:u1*,pageHashCode:u4:u1*,dragFlingCount:u2,frameCount:u2,frameDuration:u4,badFrameCount:u2,badFrameDuration:u4"

.field public static PROTOCAL_LAUNCH_TASK_END:Ljava/lang/String; = "runtimeTaskEnd taskName:u4:u1*"

.field public static PROTOCAL_LAUNCH_TASK_START:Ljava/lang/String; = "runtimeTaskBegin taskName:u4:u1*"

.field public static PROTOCAL_MAINTHREAD_BLOCK:Ljava/lang/String; = "mainThreadBlock detail:u4:json"

.field public static PROTOCAL_MAINTHREAD_IO:Ljava/lang/String; = "mainThreadIO detail:u4:json"

.field public static PROTOCAL_MEMORY:Ljava/lang/String; = "memory time:u8,totalPss:u4,nativePss:u4,dalvikPss:u4"

.field public static PROTOCAL_MEMORY_LEAK:Ljava/lang/String; = "memoryLeak detail:u4:json"

.field public static PROTOCAL_ONLINE_ACTIVITY_LOAD:Ljava/lang/String; = "activityload activityName:u4:u1*,CpuCore:u4:u1*,APILevel:u4:u1*,IsLowMemroy:u4:u1*,MemoryLevel:u4:u1*,onCreate:u4:u1*,firstCreate:u4:u1*,isHotLauncher:u4:u1*,Info:u4:u1*,StayTime:u8,JankTime:u8,IdleTime:u8,FrameTime:u8,JankCount:u8,FrameCount:u8,DeviceMem:u8,BadCountOne:u8,BadCountTwo:u8,BadCountThree:u8,BadCountFour:u8,BadCountFive:u8,BadCountSix:u8,BadCountSeven:u8,BadCountEight:u8,BadCountNine:u8,BadCountTen:u8,BadCountEleven:u8,BadCountTwelve:u8,loadTime:u8,EnterIdleTime:u8,CpuMaxFreq:u8,DeviceAvailMem:u8,TotalUsedMem:u8,RemainMem:u8,NativeHeapSize:u8,JavaHeapSize:u8,SysCpuPercent:u8,PidCpuPercent:u8,SysLoadAvg:u8,RuntimeThread:u8,RunningThread:u8,ActivityScore:u8,DeviceScore:u8,SysScore:u8,PidScore:u8,RunningProgress:u8,RunningService:u8,StartActivityTime:u8,LoadSmUsedTime:u8,LoadSmCount:u8,LoadBadSmCount:u8,LoadBadSmUsedTime:u8,OpenFileCount:u8,TotalTx:u8,TotalRx:u8"

.field public static PROTOCAL_ONLINE_ANR:Ljava/lang/String; = "anr fileName:u4:u1*,stack:u4:u1*,activityname:u4:u1*,CpuCore:u4:u1*,APILevel:u4:u1*,IsLowMemroy:u4:u1*,MemoryLevel:u4:u1*,Info:u4:u1*,DeviceMem:u8,CpuMaxFreq:u8,TotalUsedMem:u8,SysCpuPercent:u8,PidCpuPercent:u8,SysLoadAvg:u8,RuntimeThread:u8,RunningThread:u8,DeviceScore:u8,SysScore:u8,PidScore:u8,RunningProgress:u8,RunningService:u8"

.field public static PROTOCAL_ONLINE_BLOCK_OR_CLOSE_GUARD:Ljava/lang/String; = "BlockOrCloseGuard activityName:u4:u1*,threadName:u4:u1*,typeString:u4:u1*,stacks:u4:u1*,type:u8,size:u8"

.field public static PROTOCAL_ONLINE_BOOT_FINISH:Ljava/lang/String; = "LaunchAll isFirstInstall:u4:u1*,CpuCore:u4:u1*,APILevel:u4:u1*,IsLowMemory:u4:u1*,MemoryLevel:u4:u1*,BootType:u4:u1*,Info:u4:u1*,BootTotalTime:u8,loadTime:u8,BlockingGCCount:u8,CpuMaxFreq:u8,DeviceMem:u8,DeviceAvailMem:u8,TotalUsedMem:u8,RemainMem:u8,NativeHeapSize:u8,JavaHeapSize:u8,SysCpuPercent:u8,PidCpuPercent:u8,IOWaitTime:u8,SysLoadAvg:u8,RuntimeThread:u8,RunningThread:u8,DeviceScore:u8,SysScore:u8,PidScore:u8,RunningProgress:u8,RunningService:u8,PidPrepareTime:u8,AdvTime:u8"

.field public static PROTOCAL_ONLINE_BOOT_PERFORMANCE:Ljava/lang/String; = "BootPerformance MemoryLevel:u4:u1*,BootType:u4:u1*,InBootStep:u4:u1*,TaskName:u4:u1*,DeviceMem:u8,DeviceAvailMem:u8,TotalUsedMem:u8,RemainMem:u8,NativeHeapSize:u8,JavaHeapSize:u8,SysCpuPercent:u8,PidCpuPercent:u8,SysLoadAvg:u8,ThreadCount:u8,DeviceScore:u8,SysScore:u8,PidScore:u8,RunningProgress:u8,RunningService:u8,PercentInBoot:u8,PercentInPid:u8,PercentInSystem:u8,PercentInDevice:u8,TaskUsedTime:u8,TaskCpuTime:u8"

.field public static PROTOCAL_ONLINE_CREATE_PERFORMANCE_REPORT:Ljava/lang/String; = ""

.field public static PROTOCAL_ONLINE_GOTO_SLEEP:Ljava/lang/String; = "OnGotoSleep CpuCore:u4:u1*,APILevel:u4:u1*,CpuUser:u4:u1*,Info:u4:u1*,DeviceTotalAvailMem:u8,DeviceMem:u8,CpuMaxFreq:u8,DeviceAvailMem:u8,TotalUsedMem:u8,RemainMem:u8,NativeHeapSize:u8,JavaHeapSize:u8,DeviceScore:u8,SysScore:u8,PidScore:u8,MaxCpuSys:u8,MaxCpuDev:u8,CpuSys:u8,CpuDev:u8,IsThread:u8"

.field public static PROTOCAL_ONLINE_MEMORY_LEAK:Ljava/lang/String; = "activityLeak activityName:u4:u1*,chain:u4:u1*,leakSize:u8"

.field public static PROTOCAL_ONLINE_MEMORY_PROBLEM:Ljava/lang/String; = "OnMemoryProblem APILevel:u4:u1*,ActivityName:u4:u1*,Info:u4:u1*,MemoryLevel:u4:u1*,Activitys:u4:u1*,Threads:u4:u1*,MemoryType:u4:u1*,DeviceMem:u8,TotalUsedMem:u8,DeviceScore:u8,SysScore:u8,PidScore:u8,RuntimeThread:u8,RunningThread:u8,OtherSo:u8,OtherJar:u8,OtherApk:u8,OtherTtf:u8,OtherDex:u8,OtherOat:u8,OtherArt:u8,OtherMap:u8,OtherAshmem:u8"

.field public static PROTOCAL_ONLINE_RESOURCE_BITMAP:Ljava/lang/String; = "BitmapStatic APILevel:u4:u1*,activityName:u4:u1*,Info:u4:u1*,DeviceMem:u8,DeviceTotalAvailMem:u8,DeviceAvailMem:u8,TotalUsedMem:u8,RemainMem:u8,NativeHeapSize:u8,JavaHeapSize:u8,DeviceScore:u8,SysScore:u8,PidScore:u8,BitmapCount:u8,Bitmap565Count:u8,Bitmap8888Count:u8,BitmapByte:u8,Bitmap1M:u8,Bitmap2M:u8,Bitmap4M:u8,Bitmap6M:u8,Bitmap8M:u8,Bitmap10M:u8,Bitmap12M:u8,Bitmap15M:u8,Bitmap20M:u8,SizeScreen:u8,Size2Screen:u8,SizeHashScreen:u8,Size14Screen:u8"

.field public static PROTOCAL_ONLINE_RESOURCE_CLEANER:Ljava/lang/String; = "CleanerStatic APILevel:u4:u1*,activityName:u4:u1*,Info:u4:u1*,ClassName:u4:u1*,DeviceMem:u8,DeviceTotalAvailMem:u8,DeviceAvailMem:u8,TotalUsedMem:u8,RemainMem:u8,NativeHeapSize:u8,JavaHeapSize:u8,DeviceScore:u8,SysScore:u8,PidScore:u8,ClassCount:u8"

.field public static PROTOCAL_ONLINE_THREAD_IO_TIMES:Ljava/lang/String; = "ThreadIoTimes Thread:u4:u1*,Info:u4:u1*,DeviceScore:u8,SysScore:u8,PidScore:u8,RWTimes:u8,RTimes:u8,WTimes:u8,NetTimes:u8,nice:u8,ioWaitCount:u8,ioWaitTime:u8"

.field public static PROTOCAL_ONLINE_THREAD_POOL_PROBLEM:Ljava/lang/String; = "ThreadPoolProblem activityName:u4:u1*,CpuCore:u4:u1*,APILevel:u4:u1*,IsLowMemroy:u4:u1*,MemoryLevel:u4:u1*,Info:u4:u1*,QueueThread:u4:u1*,PoolThread:u4:u1*,PoolThreadDetail:u4:u1*,QueueSize:u8,CoreSize:u8,MaxSize:u8,ActiveCount:u8,CompletedCount:u8,ThreadSize:u8,DeviceMem:u8,CpuMaxFreq:u8,DeviceAvailMem:u8,DeviceTotalAvailMem:u8,TotalUsedMem:u8,RemainMem:u8,NativeHeapSize:u8,JavaHeapSize:u8,SysCpuPercent:u8,PidCpuPercent:u8,SysLoadAvg:u8,RuntimeThread:u8,RunningThread:u8,DeviceScore:u8,SysScore:u8,PidScore:u8,RunningProgress:u8,RunningService:u8"

.field public static PROTOCAL_ONLINE_WHITE_SCREEN:Ljava/lang/String; = "WhiteScreen activityName:u4:u1*,CpuCore:u4:u1*,APILevel:u4:u1*,IsLowMemroy:u4:u1*,MemoryLevel:u4:u1*,WidthPercent:u8,HeightPercent:u8,UseTime:u8,DeviceMem:u8,CpuMaxFreq:u8,DeviceAvailMem:u8,TotalUsedMem:u8,RemainMem:u8,NativeHeapSize:u8,JavaHeapSize:u8,SysCpuPercent:u8,PidCpuPercent:u8,SysLoadAvg:u8,RuntimeThread:u8,RunningThread:u8,DeviceScore:u8,SysScore:u8,PidScore:u8,RunningProgress:u8,RunningService:u8"

.field public static PROTOCAL_RESOURCE_LEAK:Ljava/lang/String; = "resourceLeak detail:u4:u1*"

.field public static PROTOCAL_TRACE:Ljava/lang/String; = "trace detail:u4:json"

.field public static PROTOCAL_VIEW_HIERARCHY:Ljava/lang/String; = "viewHierarchy detail:u4:json"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDocTypeDescriptor()V
    .locals 8

    .line 211
    invoke-static {}, Lcom/ali/telescope/internal/report/ProtocolConstants;->getTypeDescriptor()Ljava/util/HashMap;

    move-result-object v0

    .line 212
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 213
    new-instance v0, Lcom/ali/telescope/internal/report/ProtocolConstants$1;

    invoke-direct {v0}, Lcom/ali/telescope/internal/report/ProtocolConstants$1;-><init>()V

    invoke-static {v1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const-string v0, "*type-descriptors"

    .line 222
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v2, "ProtocolConstants"

    invoke-static {v2, v0}, Lcom/ali/telescope/util/TelescopeLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 223
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 224
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/String;

    .line 225
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    new-array v3, v3, [Ljava/lang/Object;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x0

    aput-object v6, v3, v7

    const-string v6, "0x%04X"

    invoke-static {v6, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "="

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v4, v7

    invoke-static {v2, v4}, Lcom/ali/telescope/util/TelescopeLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    const-string v0, "*end"

    .line 227
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/ali/telescope/util/TelescopeLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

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

    .line 146
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 148
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_APP_START_UP_BEGIN:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_APP_START_UP_BEGIN:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 149
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_APP_START_UP_END:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_APP_START_UP_END:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 150
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_APP_FOREGROUND:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_APP_FOREGROUND:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_APP_BACKGROUND:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_APP_BACKGROUD:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_LAUNCH_TASK_START:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_LAUNCH_TASK_START:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_LAUNCH_TASK_END:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_LAUNCH_TASK_END:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ACTIVITY_CREATE:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_ACTIVITY_CREATE:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 156
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ACTIVITY_RESUME:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_ACTIVITY_RESUME:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 157
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ACTIVITY_PAUSE:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_ACTIVITY_PAUSE:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 158
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ACTIVITY_START:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_ACTIVITY_START:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 159
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ACTIVITY_STOP:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_ACTIVITY_STOP:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ACTIVITY_DESOTRY:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_ACTIVITY_DESTORY:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ACTIVITY_PAGE_OPEN:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_ACTIVITY_PAGE_OPEN:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 162
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ACTIVITY_PAGE_LOAD_FINISH:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_ACTIVITY_PAGE_LOAD_FINISH:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 165
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_FPS:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_FPS:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_CPU:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_CPU:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_MEMORY:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_MEMORY:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 168
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ACTIVITY_OPEN_PREF:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_ACTIVITY_OPEN_PREF:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 170
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_MEMORY_LEAK:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_MEMORY_LEAK:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_TRACE:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_TRACE:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 172
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_BITMAP_MEMORY:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_BITMAP_MEMORY:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 173
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_VIEW_HIERARCHY:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_VIEW_HIERARCHY:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 174
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_COMPONENT_TRACE:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_COMPONENT_TRACE:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_MAINTHREAD_IO:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_MAINTHREAD_IO:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 176
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_RESOURCE_LEAK:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_RESOURCE_LEAK:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_BACKGROUND_ACTION:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_BACKGROUND_ACTION:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_FD_OVERFLOW:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_FD_OVERFLOW:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ALARM_BG_SET:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_ALARM_BG_SET:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 180
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ALARM_BG_LEAK:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_ALARM_BG_LEAK:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_MAINTHREAD_BLOCK:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_MAINTHREAD_BLOCK:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 183
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ONLINE_BOOT_FINISH:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_ONLINE_BOOT_FINISH:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ONLINE_MEMORY_LEAK:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_ONLINE_MEMORY_LEAK:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 185
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ONLINE_BLOCK_OR_CLOSE_GUARD:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_ONLINE_BLOCK_OR_CLOSE_GUARD:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 186
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ONLINE_ACTIVITY_LOAD:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_ONLINE_ACTIVITY_LOAD:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ONLINE_RESOURCE_BITMAP:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_ONLINE_RESOURCE_BITMAP:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ONLINE_RESOURCE_CLEANER:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_ONLINE_RESOURCE_CLEANER:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 189
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ONLINE_GOTO_SLEEP:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_ONLINE_GOTO_SLEEP:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 190
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ONLINE_THREAD_IO_TIMES:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_ONLINE_THREAD_IO_TIMES:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 191
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ONLINE_MEMORY_PROBLEM:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_ONLINE_MEMORY_PROBLEM:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 192
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ONLINE_ANR:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_ONLINE_ANR:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 193
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ONLINE_THREAD_POOL_PROBLEM:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_ONLINE_THREAD_POOL_PROBLEM:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 194
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ONLINE_WHITE_SCREEN:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_ONLINE_WHITE_SCREEN:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 195
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ONLINE_BOOT_PERFORMANCE:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_ONLINE_BOOT_PERFORMANCE:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 196
    sget-short v1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ONLINE_CREATE_PERFORMANCE_REPORT:S

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->PROTOCAL_ONLINE_CREATE_PERFORMANCE_REPORT:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method
