.class public interface abstract Lcom/ali/telescope/base/plugin/ITelescopeContext;
.super Ljava/lang/Object;
.source "ITelescopeContext.java"


# virtual methods
.method public abstract broadcastEvent(Lcom/ali/telescope/base/event/Event;)V
.end method

.method public abstract getBeanReport()Lcom/ali/telescope/base/report/IBeanReport;
.end method

.method public abstract getNameConverter()Lcom/ali/telescope/base/plugin/INameConverter;
.end method

.method public abstract isMatchedPluginOnPauseState(ILjava/lang/String;)Z
.end method

.method public abstract registerBroadcast(ILjava/lang/String;)V
.end method

.method public abstract requestPause(ILjava/lang/String;I)Z
.end method

.method public abstract requestResume(ILjava/lang/String;I)Z
.end method

.method public abstract unregisterBroadcast(ILjava/lang/String;)V
.end method
