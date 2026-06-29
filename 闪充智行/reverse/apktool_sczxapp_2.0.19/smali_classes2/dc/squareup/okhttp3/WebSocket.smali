.class public interface abstract Ldc/squareup/okhttp3/WebSocket;
.super Ljava/lang/Object;
.source "r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldc/squareup/okhttp3/WebSocket$Factory;
    }
.end annotation


# virtual methods
.method public abstract cancel()V
.end method

.method public abstract close(ILjava/lang/String;)Z
.end method

.method public abstract queueSize()J
.end method

.method public abstract request()Ldc/squareup/okhttp3/Request;
.end method

.method public abstract send(Ldc/squareup/okio/ByteString;)Z
.end method

.method public abstract send(Ljava/lang/String;)Z
.end method
