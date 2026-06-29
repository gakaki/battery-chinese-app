.class public interface abstract Lio/dcloud/common/DHInterface/IReqListener;
.super Ljava/lang/Object;
.source "r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/dcloud/common/DHInterface/IReqListener$NetState;
    }
.end annotation


# virtual methods
.method public abstract onNetStateChanged(Lio/dcloud/common/DHInterface/IReqListener$NetState;Z)V
.end method

.method public abstract onReceiving(Ljava/io/InputStream;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public abstract onResponsing(Ljava/io/InputStream;)V
.end method
