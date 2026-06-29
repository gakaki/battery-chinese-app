.class public abstract Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;
.super Ljava/lang/Object;
.source "GLOverlay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay$EAMapOverlayTpye;
    }
.end annotation


# instance fields
.field protected isNightStyle:Z

.field protected mCode:I

.field protected mEngineID:I

.field protected mGLMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

.field mIsInBundle:Z

.field protected mItemPriority:I

.field protected mNativeInstance:J


# direct methods
.method public constructor <init>(ILcom/autonavi/base/amap/api/mapcore/IAMapDelegate;I)V
    .locals 3

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 32
    iput-boolean v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->isNightStyle:Z

    .line 34
    iput-boolean v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mIsInBundle:Z

    const-wide/16 v1, 0x0

    .line 38
    iput-wide v1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mNativeInstance:J

    .line 40
    iput v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mItemPriority:I

    .line 44
    iput p1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mEngineID:I

    .line 45
    iput-object p2, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mGLMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 46
    iput p3, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mCode:I

    .line 47
    iput-wide v1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mNativeInstance:J

    .line 48
    iput v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mItemPriority:I

    return-void
.end method

.method private static native nativeGetCount(J)I
.end method

.method private static native nativeGetOverlayPriority(J)I
.end method

.method private static native nativeGetSubType(J)I
.end method

.method private static native nativeGetType(J)I
.end method

.method private static native nativeIsClickable(J)Z
.end method

.method private static native nativeIsVisible(J)Z
.end method

.method private static native nativeRemoveAll(J)V
.end method

.method private static native nativeRemoveItem(JI)V
.end method

.method private static native nativeSetClickable(JZ)V
.end method

.method private static native nativeSetMaxDisplayLevel(JF)V
.end method

.method private static native nativeSetMinDisplayLevel(JF)V
.end method

.method private static native nativeSetOverlayOnTop(JZ)V
.end method

.method private static native nativeSetOverlayPriority(JI)V
.end method

.method protected static native nativeSetVisible(JZ)V
.end method


# virtual methods
.method public clearFocus()V
    .locals 0

    return-void
.end method

.method public getCode()I
    .locals 1

    .line 56
    iget v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mCode:I

    return v0
.end method

.method public getIsInBundle()Z
    .locals 1

    .line 133
    iget-boolean v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mIsInBundle:Z

    return v0
.end method

.method public getNativeInstatnce()J
    .locals 2

    .line 52
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mNativeInstance:J

    return-wide v0
.end method

.method public getOverlayPriority()I
    .locals 2

    .line 180
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mNativeInstance:J

    invoke-static {v0, v1}, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->nativeGetOverlayPriority(J)I

    move-result v0

    return v0
.end method

.method public getSize()I
    .locals 5

    .line 92
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mNativeInstance:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x0

    return v0

    .line 95
    :cond_0
    invoke-static {v0, v1}, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->nativeGetCount(J)I

    move-result v0

    return v0
.end method

.method public getSubType()I
    .locals 5

    .line 67
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mNativeInstance:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, -0x1

    return v0

    .line 70
    :cond_0
    invoke-static {v0, v1}, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->nativeGetSubType(J)I

    move-result v0

    return v0
.end method

.method public getType()I
    .locals 5

    .line 60
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mNativeInstance:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, -0x1

    return v0

    .line 63
    :cond_0
    invoke-static {v0, v1}, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->nativeGetType(J)I

    move-result v0

    return v0
.end method

.method public isClickable()Z
    .locals 5

    .line 122
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mNativeInstance:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x0

    return v0

    .line 125
    :cond_0
    invoke-static {v0, v1}, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->nativeIsClickable(J)Z

    move-result v0

    return v0
.end method

.method public isVisible()Z
    .locals 5

    .line 108
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mNativeInstance:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x0

    return v0

    .line 111
    :cond_0
    invoke-static {v0, v1}, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->nativeIsVisible(J)Z

    move-result v0

    return v0
.end method

.method releaseInstance()V
    .locals 5

    .line 212
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mNativeInstance:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 214
    iput-wide v2, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mNativeInstance:J

    :cond_0
    return-void
.end method

.method public removeAll()V
    .locals 5

    .line 81
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mNativeInstance:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    return-void

    .line 84
    :cond_0
    invoke-static {v0, v1}, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->nativeRemoveAll(J)V

    return-void
.end method

.method public removeItem(I)V
    .locals 5

    .line 74
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mNativeInstance:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    return-void

    .line 77
    :cond_0
    invoke-static {v0, v1, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->nativeRemoveItem(JI)V

    return-void
.end method

.method public setClickable(Z)V
    .locals 5

    .line 115
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mNativeInstance:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    return-void

    .line 118
    :cond_0
    invoke-static {v0, v1, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->nativeSetClickable(JZ)V

    return-void
.end method

.method public setMaxDisplayLevel(F)V
    .locals 2

    .line 156
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mNativeInstance:J

    invoke-static {v0, v1, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->nativeSetMaxDisplayLevel(JF)V

    return-void
.end method

.method public setMinDisplayLevel(F)V
    .locals 2

    .line 146
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mNativeInstance:J

    invoke-static {v0, v1, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->nativeSetMinDisplayLevel(JF)V

    return-void
.end method

.method public setOverlayItemPriority(I)V
    .locals 0

    .line 189
    iput p1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mItemPriority:I

    return-void
.end method

.method public setOverlayOnTop(Z)V
    .locals 2

    .line 137
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mNativeInstance:J

    invoke-static {v0, v1, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->nativeSetOverlayOnTop(JZ)V

    return-void
.end method

.method public setOverlayPriority(I)V
    .locals 2

    .line 166
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mNativeInstance:J

    invoke-static {v0, v1, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->nativeSetOverlayPriority(JI)V

    .line 168
    iget-object p1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mGLMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 169
    iget-object p1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mGLMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object p1

    iget v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mEngineID:I

    invoke-virtual {p1, v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getOverlayBundle(I)Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlayBundle;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 171
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlayBundle;->sortOverlay()V

    :cond_0
    return-void
.end method

.method public setVisible(Z)V
    .locals 5

    .line 99
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->mNativeInstance:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    return-void

    .line 102
    :cond_0
    invoke-static {v0, v1, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->nativeSetVisible(JZ)V

    return-void
.end method

.method public useNightStyle(Z)V
    .locals 0

    .line 253
    iput-boolean p1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->isNightStyle:Z

    return-void
.end method
