.class Lcom/ali/telescope/api/Telescope$1;
.super Ljava/lang/Object;
.source "Telescope.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ali/telescope/api/Telescope;->initSuperlog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ali/telescope/api/Telescope;


# direct methods
.method constructor <init>(Lcom/ali/telescope/api/Telescope;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lcom/ali/telescope/api/Telescope$1;->this$0:Lcom/ali/telescope/api/Telescope;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 147
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 148
    sget-object v1, Lcom/ali/telescope/data/AppConfig;->isAliyunos:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string v2, "appId"

    if-eqz v1, :cond_0

    .line 149
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/ali/telescope/data/AppConfig;->appKey:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "@aliyunos"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 151
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/ali/telescope/data/AppConfig;->appKey:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "@android"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    :goto_0
    sget-object v1, Lcom/ali/telescope/data/AppConfig;->appKey:Ljava/lang/String;

    const-string v2, "appKey"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 154
    sget-object v1, Lcom/ali/telescope/data/AppConfig;->versionName:Ljava/lang/String;

    const-string v2, "appVersion"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    sget-object v1, Lcom/ali/telescope/data/AppConfig;->packageName:Ljava/lang/String;

    const-string v2, "packageName"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 156
    sget-object v1, Lcom/ali/telescope/data/AppConfig;->utdid:Ljava/lang/String;

    const-string v2, "utdid"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 157
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 158
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ali/telescope/data/DeviceInfoManager;->getIsRooted()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    const-string v3, "isRooted"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 159
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ali/telescope/data/DeviceInfoManager;->isEmulator()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    const-string v3, "isEmulator"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ali/telescope/data/DeviceInfoManager;->getMobileBrand()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "mobileBrand"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ali/telescope/data/DeviceInfoManager;->getMobileModel()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "mobileModel"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 162
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ali/telescope/data/DeviceInfoManager;->getApiLevel()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "apiLevel"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ali/telescope/data/DeviceInfoManager;->getStoreTotalSize()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "storeTotalSize"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ali/telescope/data/DeviceInfoManager;->getDeviceTotalMemory()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    const-string v3, "deviceTotalMemory"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 165
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ali/telescope/data/DeviceInfoManager;->getMemoryThreshold()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    const-string v3, "memoryThreshold"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ali/telescope/data/DeviceInfoManager;->getCpuModel()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "cpuModel"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ali/telescope/data/DeviceInfoManager;->getCpuBrand()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "cpuBrand"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 168
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ali/telescope/data/DeviceInfoManager;->getCpuArch()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "cpuArch"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 169
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ali/telescope/data/DeviceInfoManager;->getCpuProcessCount()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "cpuProcessCount"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 170
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ali/telescope/data/DeviceInfoManager;->getCpuFreqArray()[F

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v2

    const-string v3, "cpuFreqArray"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ali/telescope/data/DeviceInfoManager;->getCpuMaxFreq()F

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    const-string v3, "cpuMaxFreq"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 172
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ali/telescope/data/DeviceInfoManager;->getCpuMinFreq()F

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    const-string v3, "cpuMinFreq"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 173
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ali/telescope/data/DeviceInfoManager;->getGpuMaxFreq()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    const-string v3, "gpuMaxFreq"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 174
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ali/telescope/data/DeviceInfoManager;->getScreenWidth()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "screenWidth"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ali/telescope/data/DeviceInfoManager;->getScreenHeight()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "screenHeight"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 176
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ali/telescope/data/DeviceInfoManager;->getScreenDensity()F

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    const-string v3, "screenDensity"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    invoke-static {}, Lcom/ali/telescope/internal/report/ReportManager;->getInstance()Lcom/ali/telescope/internal/report/ReportManager;

    move-result-object v2

    iget-object v3, p0, Lcom/ali/telescope/api/Telescope$1;->this$0:Lcom/ali/telescope/api/Telescope;

    invoke-static {v3}, Lcom/ali/telescope/api/Telescope;->access$500(Lcom/ali/telescope/api/Telescope;)Landroid/app/Application;

    move-result-object v3

    invoke-virtual {v2, v3, v0, v1}, Lcom/ali/telescope/internal/report/ReportManager;->initSuperLog(Landroid/app/Application;Ljava/util/HashMap;Ljava/util/HashMap;)V

    .line 179
    sget-byte v0, Lcom/ali/telescope/internal/report/SendManager;->SEND_TOOL_SWITCH:B

    if-nez v0, :cond_1

    .line 180
    iget-object v0, p0, Lcom/ali/telescope/api/Telescope$1;->this$0:Lcom/ali/telescope/api/Telescope;

    invoke-static {v0}, Lcom/ali/telescope/api/Telescope;->access$500(Lcom/ali/telescope/api/Telescope;)Landroid/app/Application;

    move-result-object v0

    invoke-static {v0}, Lcom/ali/telescope/internal/report/SendManager;->initRestAPI(Landroid/content/Context;)V

    :cond_1
    return-void
.end method
