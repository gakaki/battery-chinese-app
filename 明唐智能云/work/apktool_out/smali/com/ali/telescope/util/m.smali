.class public Lcom/ali/telescope/util/m;
.super Ljava/lang/Object;
.source "TimeUtils.java"


# direct methods
.method public static getTime()J
    .locals 2

    .line 10
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method
