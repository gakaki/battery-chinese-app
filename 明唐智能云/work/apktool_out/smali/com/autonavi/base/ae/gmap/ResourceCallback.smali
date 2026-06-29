.class public Lcom/autonavi/base/ae/gmap/ResourceCallback;
.super Ljava/lang/Object;
.source "ResourceCallback.java"


# instance fields
.field private instance:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 9
    iput-wide v0, p0, Lcom/autonavi/base/ae/gmap/ResourceCallback;->instance:J

    return-void
.end method

.method public constructor <init>(J)V
    .locals 2

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 9
    iput-wide v0, p0, Lcom/autonavi/base/ae/gmap/ResourceCallback;->instance:J

    .line 15
    iput-wide p1, p0, Lcom/autonavi/base/ae/gmap/ResourceCallback;->instance:J

    return-void
.end method

.method private static native nativeCallCancel()V
.end method

.method private static native nativeCallFailed(JLjava/lang/String;)V
.end method

.method private static native nativeCallSuccess(JLcom/autonavi/base/ae/gmap/AMapAppResourceItem;)V
.end method


# virtual methods
.method public callCancel()V
    .locals 0

    .line 39
    invoke-static {}, Lcom/autonavi/base/ae/gmap/ResourceCallback;->nativeCallCancel()V

    return-void
.end method

.method public callFailed(Ljava/lang/String;)V
    .locals 2

    .line 34
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/ResourceCallback;->instance:J

    invoke-static {v0, v1, p1}, Lcom/autonavi/base/ae/gmap/ResourceCallback;->nativeCallFailed(JLjava/lang/String;)V

    return-void
.end method

.method public callSuccess(Lcom/autonavi/base/ae/gmap/AMapAppResourceItem;)V
    .locals 2

    .line 30
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/ResourceCallback;->instance:J

    invoke-static {v0, v1, p1}, Lcom/autonavi/base/ae/gmap/ResourceCallback;->nativeCallSuccess(JLcom/autonavi/base/ae/gmap/AMapAppResourceItem;)V

    return-void
.end method

.method public getInstance()J
    .locals 2

    .line 20
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/ResourceCallback;->instance:J

    return-wide v0
.end method

.method public setInstance(J)V
    .locals 0

    .line 25
    iput-wide p1, p0, Lcom/autonavi/base/ae/gmap/ResourceCallback;->instance:J

    return-void
.end method
