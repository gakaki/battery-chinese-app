.class Lcom/ali/telescope/data/DeviceInfoManager$TeleRenderer;
.super Ljava/lang/Object;
.source "DeviceInfoManager.java"

# interfaces
.implements Landroid/opengl/GLSurfaceView$Renderer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/data/DeviceInfoManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "TeleRenderer"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ali/telescope/data/DeviceInfoManager;


# direct methods
.method constructor <init>(Lcom/ali/telescope/data/DeviceInfoManager;)V
    .locals 0

    .line 928
    iput-object p1, p0, Lcom/ali/telescope/data/DeviceInfoManager$TeleRenderer;->this$0:Lcom/ali/telescope/data/DeviceInfoManager;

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
    .locals 0

    .line 936
    :try_start_0
    iget-object p1, p0, Lcom/ali/telescope/data/DeviceInfoManager$TeleRenderer;->this$0:Lcom/ali/telescope/data/DeviceInfoManager;

    invoke-virtual {p1}, Lcom/ali/telescope/data/DeviceInfoManager;->destroy()V

    .line 939
    iget-object p1, p0, Lcom/ali/telescope/data/DeviceInfoManager$TeleRenderer;->this$0:Lcom/ali/telescope/data/DeviceInfoManager;

    invoke-virtual {p1}, Lcom/ali/telescope/data/DeviceInfoManager;->saveCpuAndGpuInfo()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
