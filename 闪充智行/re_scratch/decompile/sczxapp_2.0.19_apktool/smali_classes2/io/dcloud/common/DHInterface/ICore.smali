.class public interface abstract Lio/dcloud/common/DHInterface/ICore;
.super Ljava/lang/Object;
.source "r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/dcloud/common/DHInterface/ICore$ICoreEvent;,
        Lio/dcloud/common/DHInterface/ICore$ICoreStatusListener;
    }
.end annotation


# virtual methods
.method public abstract dispatchEvent(Lio/dcloud/common/DHInterface/IMgr$MgrType;ILjava/lang/Object;)Ljava/lang/Object;
.end method

.method public abstract obtainActivityContext()Landroid/content/Context;
.end method

.method public abstract obtainContext()Landroid/content/Context;
.end method

.method public abstract onActivityExecute(Landroid/app/Activity;Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;Ljava/lang/Object;)Z
.end method

.method public abstract onRestart(Landroid/content/Context;)V
.end method

.method public abstract setmCoreListener(Lio/dcloud/common/DHInterface/ICore$ICoreStatusListener;)V
.end method
