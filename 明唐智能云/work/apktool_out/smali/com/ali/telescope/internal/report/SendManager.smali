.class public Lcom/ali/telescope/internal/report/SendManager;
.super Ljava/lang/Object;
.source "SendManager.java"


# static fields
.field public static SEND_TOOL_SWITCH:B

.field private static dataListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ali/telescope/interfaces/TelescopeEventData;",
            ">;"
        }
    .end annotation
.end field

.field private static s_session_start_timestamp:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 23
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/ali/telescope/internal/report/SendManager;->s_session_start_timestamp:J

    .line 26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/ali/telescope/internal/report/SendManager;->dataListeners:Ljava/util/List;

    const/4 v0, 0x1

    .line 40
    sput-byte v0, Lcom/ali/telescope/internal/report/SendManager;->SEND_TOOL_SWITCH:B

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addListener(Lcom/ali/telescope/interfaces/TelescopeEventData;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 34
    sget-object v0, Lcom/ali/telescope/internal/report/SendManager;->dataListeners:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public static initRestAPI(Landroid/content/Context;)V
    .locals 0

    return-void
.end method

.method public static sendReport(Ljava/lang/String;)Z
    .locals 15

    .line 52
    sget-byte v0, Lcom/ali/telescope/internal/report/SendManager;->SEND_TOOL_SWITCH:B

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string p0, "Telescope.SendManager"

    const-string v0, "send report error,us send tool switch is 0"

    .line 53
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_0
    const/4 v2, 0x1

    if-ne v0, v2, :cond_2

    .line 56
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v11, "ALIHA"

    const-string v12, "telescope"

    const v1, 0xee4c

    .line 59
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    .line 61
    invoke-static {}, Lcom/alibaba/motu/tbrest/SendService;->getInstance()Lcom/alibaba/motu/tbrest/SendService;

    move-result-object v1

    const/4 v2, 0x0

    .line 62
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v6

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v5, v11

    move-object v7, v12

    move-object v8, p0

    .line 61
    invoke-virtual/range {v1 .. v10}, Lcom/alibaba/motu/tbrest/SendService;->sendRequest(Ljava/lang/String;JLjava/lang/String;ILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Map;)Ljava/lang/Boolean;

    move-result-object v10

    .line 64
    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 66
    sget-object v1, Lcom/ali/telescope/internal/report/SendManager;->dataListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_0
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ali/telescope/interfaces/TelescopeEventData;

    .line 67
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v4, v11

    move-object v6, v12

    move-object v7, p0

    invoke-interface/range {v1 .. v9}, Lcom/ali/telescope/interfaces/TelescopeEventData;->onListener(JLjava/lang/String;ILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Map;)V

    goto :goto_0

    .line 71
    :cond_1
    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_2
    return v1
.end method
