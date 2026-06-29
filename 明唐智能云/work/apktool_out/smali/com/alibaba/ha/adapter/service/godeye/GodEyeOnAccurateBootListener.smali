.class public Lcom/alibaba/ha/adapter/service/godeye/GodEyeOnAccurateBootListener;
.super Ljava/lang/Object;
.source "GodEyeOnAccurateBootListener.java"

# interfaces
.implements Lcom/ali/telescope/interfaces/OnAccurateBootListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public OnAccurateBootFinished(Ljava/util/HashMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 21
    invoke-static {}, Lcom/taobao/tao/log/godeye/GodeyeInitializer;->getInstance()Lcom/taobao/tao/log/godeye/GodeyeInitializer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/taobao/tao/log/godeye/GodeyeInitializer;->onAccurateBootFinished(Ljava/util/HashMap;)V

    return-void
.end method
