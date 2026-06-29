.class Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController$3;
.super Lcom/taobao/tao/log/godeye/api/control/IGodeyeJointPointCenter$GodeyeJointPointCallback;
.source "MemoryDumpController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->installJointPoints()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;


# direct methods
.method constructor <init>(Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;)V
    .locals 0

    .line 223
    iput-object p1, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController$3;->this$0:Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;

    invoke-direct {p0}, Lcom/taobao/tao/log/godeye/api/control/IGodeyeJointPointCenter$GodeyeJointPointCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public doCallback()V
    .locals 0

    return-void
.end method

.method public isDisposable()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
