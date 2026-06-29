.class public Lcom/ali/telescope/base/plugin/PluginIDContant;
.super Ljava/lang/Object;
.source "PluginIDContant.java"


# static fields
.field public static final KEY_ALARMMANAGERPLUGIN:Ljava/lang/String; = "AlarmManagerPlugin"

.field public static final KEY_APP_EVENT_DETECT_PLUGIN:Ljava/lang/String; = "AppEventDetectPlugin"

.field public static final KEY_APP_PERFORMANCE:Ljava/lang/String; = "KEY_APP_PERFORMANCE"

.field public static final KEY_BITMAP_HOLDER_PLUGIN:Ljava/lang/String; = "BitmapHolderPlugin"

.field public static final KEY_CPUPLUGIN:Ljava/lang/String; = "CpuPlugin"

.field public static final KEY_CRASH_REPORT_PLUGIN:Ljava/lang/String; = "CrashReportPlugin"

.field public static final KEY_FDOVERFLOWPLUGIN:Ljava/lang/String; = "FdOverflowPlugin"

.field public static final KEY_FPS_PLUGIN:Ljava/lang/String; = "FpsPlugin"

.field public static final KEY_MAINTHREADBLOCKPLUGIN:Ljava/lang/String; = "MainThreadBlockPlugin"

.field public static final KEY_MAINTHREADIOPLUGIN:Ljava/lang/String; = "MainThreadIoPlugin"

.field public static final KEY_MEMBITMAPPLUGIN:Ljava/lang/String; = "MemBitmapPlugin"

.field public static final KEY_MEMLEAKPLUGIN:Ljava/lang/String; = "MemoryLeakPlugin"

.field public static final KEY_MEMORYPLUGIN:Ljava/lang/String; = "MemoryPlugin"

.field public static final KEY_OVER_DRAW_PLUGIN:Ljava/lang/String; = "OverDrawPlugin"

.field public static final KEY_OVER_LAYOUT_PLUGIN:Ljava/lang/String; = "OverLayoutPlugin"

.field public static final KEY_PAGE_LOAD_PLUGIN:Ljava/lang/String; = "PageLoadPlugin"

.field public static final KEY_PAGE_PERFORMANCE:Ljava/lang/String; = "KEY_PAGE_PERFORMANCE"

.field public static final KEY_RESOURCELEAKPLUGIN:Ljava/lang/String; = "ResourceLeakPlugin"

.field public static final KEY_SMOOTHPREF:Ljava/lang/String; = "SmoothPlugin"

.field public static final KEY_STARTPREF:Ljava/lang/String; = "StartPrefPlugin"

.field public static final KEY_SYSTEMCOMPONENTPLUGIN:Ljava/lang/String; = "SystemComponentPlugin"

.field public static final KEY_SYSTEM_PERFORMANCE:Ljava/lang/String; = "KEY_SYSTEM_PERFORMANCE"

.field public static final KEY_THREADPLUGIN:Ljava/lang/String; = "ThreadPlugin"

.field public static final KEY_TOO_LARGE_BITMAP_PLUGIN:Ljava/lang/String; = "TooLargeBitmapPlugin"

.field public static final KEY_TRAFFIC_PLUGIN:Ljava/lang/String; = "TrafficPlugin"

.field public static final KEY_UPLOADPLUGIN:Ljava/lang/String; = "UploadPlugin"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isOuterPlugin(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "CrashReportPlugin"

    .line 41
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method
