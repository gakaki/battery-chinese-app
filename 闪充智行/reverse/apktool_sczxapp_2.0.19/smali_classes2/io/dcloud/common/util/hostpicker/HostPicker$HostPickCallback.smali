.class public interface abstract Lio/dcloud/common/util/hostpicker/HostPicker$HostPickCallback;
.super Ljava/lang/Object;
.source "r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/common/util/hostpicker/HostPicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "HostPickCallback"
.end annotation


# virtual methods
.method public abstract doRequest(Lio/dcloud/common/util/hostpicker/HostPicker$Host;)Z
.end method

.method public abstract onNoOnePicked()V
.end method

.method public abstract onOneSelected(Lio/dcloud/common/util/hostpicker/HostPicker$Host;)V
.end method
