.class public interface abstract Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;
.super Ljava/lang/Object;
.source "OnSocketClientCallBackList.java"


# virtual methods
.method public abstract onSocketConnectionFailed(Ljava/lang/String;Ljava/lang/Exception;)V
.end method

.method public abstract onSocketConnectionSuccess(Ljava/lang/String;)V
.end method

.method public abstract onSocketDisconnection(Ljava/lang/String;Ljava/lang/Exception;)V
.end method

.method public abstract onSocketReadResponse([B)V
.end method

.method public abstract onSocketWriteResponse([B)V
.end method
