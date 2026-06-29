.class public Lcom/taobao/weex/bridge/ModuleFactoryImpl;
.super Ljava/lang/Object;


# instance fields
.field public hasRigster:Z

.field public mFactory:Lcom/taobao/weex/bridge/ModuleFactory;


# direct methods
.method public constructor <init>(Lcom/taobao/weex/bridge/ModuleFactory;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/taobao/weex/bridge/ModuleFactoryImpl;->hasRigster:Z

    iput-object p1, p0, Lcom/taobao/weex/bridge/ModuleFactoryImpl;->mFactory:Lcom/taobao/weex/bridge/ModuleFactory;

    return-void
.end method

.method public constructor <init>(Lcom/taobao/weex/bridge/ModuleFactory;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/taobao/weex/bridge/ModuleFactoryImpl;->mFactory:Lcom/taobao/weex/bridge/ModuleFactory;

    iput-boolean p2, p0, Lcom/taobao/weex/bridge/ModuleFactoryImpl;->hasRigster:Z

    return-void
.end method
