.class public Lcom/alibaba/ha/adapter/service/godeye/GodEyeAppAllInfoListener;
.super Ljava/lang/Object;
.source "GodEyeAppAllInfoListener.java"

# interfaces
.implements Lcom/taobao/tao/log/godeye/core/GodEyeAppListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAppInfo()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method
