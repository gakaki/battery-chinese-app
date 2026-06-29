.class public Lcom/ali/telescope/base/plugin/Plugin;
.super Ljava/lang/Object;
.source "Plugin.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ali/telescope/base/plugin/Plugin$BoundType;
    }
.end annotation


# static fields
.field public static final BOUND_TYPE_CPU:I = 0x2

.field public static final BOUND_TYPE_IO:I = 0x1

.field public static final BOUND_TYPE_MEM:I = 0x4

.field public static final BOUND_TYPE_NONE:I


# instance fields
.field public boundType:I

.field public pluginID:Ljava/lang/String;

.field public priority:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 35
    iput v0, p0, Lcom/ali/telescope/base/plugin/Plugin;->boundType:I

    return-void
.end method


# virtual methods
.method public isMatchBoundType(I)Z
    .locals 1

    .line 64
    iget v0, p0, Lcom/ali/telescope/base/plugin/Plugin;->boundType:I

    and-int/2addr p1, v0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public isPaused()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V
    .locals 0

    return-void
.end method

.method public onDestroy()V
    .locals 0

    return-void
.end method

.method public onEvent(ILcom/ali/telescope/base/event/Event;)V
    .locals 0

    return-void
.end method

.method public onPause(II)V
    .locals 0

    return-void
.end method

.method public onResume(II)V
    .locals 0

    return-void
.end method
