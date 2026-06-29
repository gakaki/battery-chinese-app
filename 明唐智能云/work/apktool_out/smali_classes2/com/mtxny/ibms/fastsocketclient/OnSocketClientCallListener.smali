.class public Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallListener;
.super Ljava/lang/Object;
.source "OnSocketClientCallListener.java"

# interfaces
.implements Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSocketConnectionFailed(Ljava/lang/String;Ljava/lang/Exception;)V
    .locals 0

    return-void
.end method

.method public onSocketConnectionSuccess(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onSocketDisconnection(Ljava/lang/String;Ljava/lang/Exception;)V
    .locals 0

    return-void
.end method

.method public onSocketReadResponse([B)V
    .locals 0

    return-void
.end method

.method public onSocketWriteResponse([B)V
    .locals 0

    return-void
.end method
