.class public Lcom/ali/telescope/util/StrictRuntime;
.super Ljava/lang/Object;
.source "StrictRuntime.java"


# static fields
.field public static sStrict:Z = false


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static onHandle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 13
    invoke-static {p0, p1, p2}, Lcom/ali/telescope/util/TelescopeLog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 14
    sget-boolean p0, Lcom/ali/telescope/util/StrictRuntime;->sStrict:Z

    if-nez p0, :cond_0

    return-void

    .line 15
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0, p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p0
.end method

.method public static onHandle(Ljava/lang/Throwable;)V
    .locals 1

    .line 20
    sget-boolean v0, Lcom/ali/telescope/util/StrictRuntime;->sStrict:Z

    if-nez v0, :cond_0

    return-void

    .line 21
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method
