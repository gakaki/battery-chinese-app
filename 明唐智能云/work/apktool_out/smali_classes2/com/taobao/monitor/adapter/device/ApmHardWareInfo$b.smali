.class Lcom/taobao/monitor/adapter/device/ApmHardWareInfo$b;
.super Ljava/lang/Object;
.source "ApmHardWareInfo.java"

# interfaces
.implements Landroid/opengl/GLSurfaceView$Renderer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;


# direct methods
.method constructor <init>(Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;)V
    .locals 0

    .line 307
    iput-object p1, p0, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo$b;->a:Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 0

    return-void
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 0

    return-void
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 2

    .line 311
    :try_start_0
    iget-object p2, p0, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo$b;->a:Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;

    const/16 v0, 0x1f01

    invoke-interface {p1, v0}, Ljavax/microedition/khronos/opengles/GL10;->glGetString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p2, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;->e:Ljava/lang/String;

    .line 312
    iget-object p2, p0, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo$b;->a:Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;

    const/16 v0, 0x1f00

    invoke-interface {p1, v0}, Ljavax/microedition/khronos/opengles/GL10;->glGetString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;->f:Ljava/lang/String;

    .line 313
    iget-object p1, p0, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo$b;->a:Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;

    iget-object p2, p0, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo$b;->a:Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;

    invoke-virtual {p2}, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;->a()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;->d:J

    .line 314
    iget-object p1, p0, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo$b;->a:Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;

    invoke-static {p1}, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;->a(Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;)Lcom/taobao/monitor/adapter/device/a;

    move-result-object p1

    iget-object p2, p0, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo$b;->a:Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;

    iget-object p2, p2, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;->e:Ljava/lang/String;

    iget-object v0, p0, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo$b;->a:Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;

    iget-object v0, v0, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;->f:Ljava/lang/String;

    invoke-interface {p1, p2, v0}, Lcom/taobao/monitor/adapter/device/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 315
    iget-object p1, p0, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo$b;->a:Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;

    invoke-static {p1}, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;->a(Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "GPU_NAME"

    iget-object v0, p0, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo$b;->a:Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;

    iget-object v0, v0, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;->e:Ljava/lang/String;

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 316
    iget-object p1, p0, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo$b;->a:Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;

    invoke-static {p1}, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;->a(Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "GPU_BRAND"

    iget-object v0, p0, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo$b;->a:Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;

    iget-object v0, v0, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;->f:Ljava/lang/String;

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 317
    iget-object p1, p0, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo$b;->a:Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;

    invoke-static {p1}, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;->a(Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
