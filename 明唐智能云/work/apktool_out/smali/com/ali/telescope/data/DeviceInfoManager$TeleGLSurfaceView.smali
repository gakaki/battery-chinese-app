.class Lcom/ali/telescope/data/DeviceInfoManager$TeleGLSurfaceView;
.super Landroid/opengl/GLSurfaceView;
.source "DeviceInfoManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/data/DeviceInfoManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "TeleGLSurfaceView"
.end annotation


# instance fields
.field mRenderer:Lcom/ali/telescope/data/DeviceInfoManager$TeleRenderer;

.field final synthetic this$0:Lcom/ali/telescope/data/DeviceInfoManager;


# direct methods
.method public constructor <init>(Lcom/ali/telescope/data/DeviceInfoManager;Landroid/content/Context;)V
    .locals 7

    .line 919
    iput-object p1, p0, Lcom/ali/telescope/data/DeviceInfoManager$TeleGLSurfaceView;->this$0:Lcom/ali/telescope/data/DeviceInfoManager;

    .line 920
    invoke-direct {p0, p2}, Landroid/opengl/GLSurfaceView;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x8

    const/16 v2, 0x8

    const/16 v3, 0x8

    const/16 v4, 0x8

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    .line 921
    invoke-virtual/range {v0 .. v6}, Lcom/ali/telescope/data/DeviceInfoManager$TeleGLSurfaceView;->setEGLConfigChooser(IIIIII)V

    .line 922
    new-instance p2, Lcom/ali/telescope/data/DeviceInfoManager$TeleRenderer;

    invoke-direct {p2, p1}, Lcom/ali/telescope/data/DeviceInfoManager$TeleRenderer;-><init>(Lcom/ali/telescope/data/DeviceInfoManager;)V

    iput-object p2, p0, Lcom/ali/telescope/data/DeviceInfoManager$TeleGLSurfaceView;->mRenderer:Lcom/ali/telescope/data/DeviceInfoManager$TeleRenderer;

    .line 923
    invoke-virtual {p0, p2}, Lcom/ali/telescope/data/DeviceInfoManager$TeleGLSurfaceView;->setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V

    return-void
.end method
