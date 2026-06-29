.class public Lcom/ali/ha/fulltrace/SendManager;
.super Ljava/lang/Object;
.source "SendManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "SendManager"

.field private static final arg1:Ljava/lang/String; = "AliHA"

.field private static final eventId:Ljava/lang/Integer;

.field private static final host:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const v0, 0xee4c

    .line 9
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lcom/ali/ha/fulltrace/SendManager;->eventId:Ljava/lang/Integer;

    const/4 v0, 0x0

    .line 12
    sput-object v0, Lcom/ali/ha/fulltrace/SendManager;->host:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static send(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 11

    const/4 v0, 0x0

    .line 16
    :try_start_0
    invoke-static {}, Lcom/alibaba/motu/tbrest/SendService;->getInstance()Lcom/alibaba/motu/tbrest/SendService;

    move-result-object v1

    sget-object v2, Lcom/ali/ha/fulltrace/SendManager;->host:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const/4 v5, 0x0

    sget-object v6, Lcom/ali/ha/fulltrace/SendManager;->eventId:Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    const-string v7, "AliHA"

    const/4 v10, 0x0

    move-object v8, p1

    move-object v9, p0

    invoke-virtual/range {v1 .. v10}, Lcom/alibaba/motu/tbrest/SendService;->sendRequest(Ljava/lang/String;JLjava/lang/String;ILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Map;)Ljava/lang/Boolean;

    move-result-object p0

    .line 19
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x1

    const-string v2, "SendManager"

    if-eqz p1, :cond_0

    :try_start_1
    new-array p1, v1, [Ljava/lang/Object;

    const-string v1, "send success"

    aput-object v1, p1, v0

    .line 20
    invoke-static {v2, p1}, Lcom/ali/ha/fulltrace/logger/Logger;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-array p1, v1, [Ljava/lang/Object;

    const-string v1, "send failure"

    aput-object v1, p1, v0

    .line 22
    invoke-static {v2, p1}, Lcom/ali/ha/fulltrace/logger/Logger;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 25
    :goto_0
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    .line 27
    invoke-static {p0}, Lcom/ali/ha/fulltrace/logger/Logger;->throwException(Ljava/lang/Throwable;)V

    return v0
.end method
