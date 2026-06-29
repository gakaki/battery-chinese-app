.class public Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListenerByJsProxy;
.super Ljava/lang/Object;
.source "index.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u0016\u0018\u00002\u00020\u0001B\u000f\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0010\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000cH\u0016J\u0010\u0010\r\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000cH\u0016J\u0010\u0010\u000e\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000cH\u0016J\u0008\u0010\u000f\u001a\u00020\nH\u0016R\u001a\u0010\u0005\u001a\u00020\u0003X\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\u0004\u00a8\u0006\u0010"
    }
    d2 = {
        "Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListenerByJsProxy;",
        "",
        "ins",
        "Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListener;",
        "(Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListener;)V",
        "__instance",
        "get__instance",
        "()Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListener;",
        "set__instance",
        "onCompleteByJs",
        "",
        "callback",
        "Lio/dcloud/uts/UTSCallback;",
        "onConfirmByJs",
        "onRequestByJs",
        "stopByJs",
        "uni-createRequestPermissionListener_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private __instance:Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListener;


# direct methods
.method public constructor <init>(Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListener;)V
    .locals 1

    const-string v0, "ins"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    invoke-virtual {p0, p1}, Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListenerByJsProxy;->set__instance(Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListener;)V

    return-void
.end method


# virtual methods
.method public get__instance()Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListener;
    .locals 1

    iget-object v0, p0, Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListenerByJsProxy;->__instance:Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListener;

    return-object v0
.end method

.method public onCompleteByJs(Lio/dcloud/uts/UTSCallback;)V
    .locals 2

    const-string v0, "callback"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 95
    invoke-virtual {p0}, Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListenerByJsProxy;->get__instance()Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListener;

    move-result-object v0

    new-instance v1, Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListenerByJsProxy$onCompleteByJs$1;

    invoke-direct {v1, p1}, Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListenerByJsProxy$onCompleteByJs$1;-><init>(Lio/dcloud/uts/UTSCallback;)V

    check-cast v1, Lkotlin/jvm/functions/Function1;

    invoke-interface {v0, v1}, Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListener;->onComplete(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public onConfirmByJs(Lio/dcloud/uts/UTSCallback;)V
    .locals 2

    const-string v0, "callback"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 89
    invoke-virtual {p0}, Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListenerByJsProxy;->get__instance()Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListener;

    move-result-object v0

    new-instance v1, Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListenerByJsProxy$onConfirmByJs$1;

    invoke-direct {v1, p1}, Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListenerByJsProxy$onConfirmByJs$1;-><init>(Lio/dcloud/uts/UTSCallback;)V

    check-cast v1, Lkotlin/jvm/functions/Function1;

    invoke-interface {v0, v1}, Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListener;->onConfirm(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public onRequestByJs(Lio/dcloud/uts/UTSCallback;)V
    .locals 2

    const-string v0, "callback"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 83
    invoke-virtual {p0}, Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListenerByJsProxy;->get__instance()Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListener;

    move-result-object v0

    new-instance v1, Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListenerByJsProxy$onRequestByJs$1;

    invoke-direct {v1, p1}, Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListenerByJsProxy$onRequestByJs$1;-><init>(Lio/dcloud/uts/UTSCallback;)V

    check-cast v1, Lkotlin/jvm/functions/Function1;

    invoke-interface {v0, v1}, Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListener;->onRequest(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public set__instance(Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListener;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListenerByJsProxy;->__instance:Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListener;

    return-void
.end method

.method public stopByJs()V
    .locals 1

    .line 101
    invoke-virtual {p0}, Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListenerByJsProxy;->get__instance()Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListener;

    move-result-object v0

    invoke-interface {v0}, Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListener;->stop()V

    return-void
.end method
