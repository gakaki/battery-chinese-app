.class public final enum Lcom/alibaba/ha/adapter/Plugin;
.super Ljava/lang/Enum;
.source "Plugin.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/alibaba/ha/adapter/Plugin;",
        ">;"
    }
.end annotation


# static fields
.field public static final synthetic $VALUES:[Lcom/alibaba/ha/adapter/Plugin;

.field public static final enum apm:Lcom/alibaba/ha/adapter/Plugin;

.field public static final enum bizErrorReporter:Lcom/alibaba/ha/adapter/Plugin;

.field public static final enum crashreporter:Lcom/alibaba/ha/adapter/Plugin;

.field public static final enum networkmonitor:Lcom/alibaba/ha/adapter/Plugin;

.field public static final enum onlineMonitor:Lcom/alibaba/ha/adapter/Plugin;

.field public static final enum telescope:Lcom/alibaba/ha/adapter/Plugin;

.field public static final enum tlog:Lcom/alibaba/ha/adapter/Plugin;

.field public static final enum ut:Lcom/alibaba/ha/adapter/Plugin;

.field public static final enum watch:Lcom/alibaba/ha/adapter/Plugin;


# direct methods
.method public static constructor <clinit>()V
    .locals 12

    .line 11
    new-instance v0, Lcom/alibaba/ha/adapter/Plugin;

    const/4 v1, 0x0

    const-string v2, "bizErrorReporter"

    invoke-direct {v0, v2, v1}, Lcom/alibaba/ha/adapter/Plugin;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/alibaba/ha/adapter/Plugin;->bizErrorReporter:Lcom/alibaba/ha/adapter/Plugin;

    .line 12
    new-instance v0, Lcom/alibaba/ha/adapter/Plugin;

    const/4 v2, 0x1

    const-string v3, "crashreporter"

    invoke-direct {v0, v3, v2}, Lcom/alibaba/ha/adapter/Plugin;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/alibaba/ha/adapter/Plugin;->crashreporter:Lcom/alibaba/ha/adapter/Plugin;

    .line 13
    new-instance v0, Lcom/alibaba/ha/adapter/Plugin;

    const/4 v3, 0x2

    const-string v4, "onlineMonitor"

    invoke-direct {v0, v4, v3}, Lcom/alibaba/ha/adapter/Plugin;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/alibaba/ha/adapter/Plugin;->onlineMonitor:Lcom/alibaba/ha/adapter/Plugin;

    .line 14
    new-instance v0, Lcom/alibaba/ha/adapter/Plugin;

    const/4 v4, 0x3

    const-string v5, "apm"

    invoke-direct {v0, v5, v4}, Lcom/alibaba/ha/adapter/Plugin;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/alibaba/ha/adapter/Plugin;->apm:Lcom/alibaba/ha/adapter/Plugin;

    .line 15
    new-instance v0, Lcom/alibaba/ha/adapter/Plugin;

    const/4 v5, 0x4

    const-string v6, "telescope"

    invoke-direct {v0, v6, v5}, Lcom/alibaba/ha/adapter/Plugin;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/alibaba/ha/adapter/Plugin;->telescope:Lcom/alibaba/ha/adapter/Plugin;

    .line 16
    new-instance v0, Lcom/alibaba/ha/adapter/Plugin;

    const/4 v6, 0x5

    const-string v7, "ut"

    invoke-direct {v0, v7, v6}, Lcom/alibaba/ha/adapter/Plugin;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/alibaba/ha/adapter/Plugin;->ut:Lcom/alibaba/ha/adapter/Plugin;

    .line 17
    new-instance v0, Lcom/alibaba/ha/adapter/Plugin;

    const/4 v7, 0x6

    const-string v8, "watch"

    invoke-direct {v0, v8, v7}, Lcom/alibaba/ha/adapter/Plugin;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/alibaba/ha/adapter/Plugin;->watch:Lcom/alibaba/ha/adapter/Plugin;

    .line 18
    new-instance v0, Lcom/alibaba/ha/adapter/Plugin;

    const/4 v8, 0x7

    const-string v9, "tlog"

    invoke-direct {v0, v9, v8}, Lcom/alibaba/ha/adapter/Plugin;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/alibaba/ha/adapter/Plugin;->tlog:Lcom/alibaba/ha/adapter/Plugin;

    .line 19
    new-instance v0, Lcom/alibaba/ha/adapter/Plugin;

    const/16 v9, 0x8

    const-string v10, "networkmonitor"

    invoke-direct {v0, v10, v9}, Lcom/alibaba/ha/adapter/Plugin;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/alibaba/ha/adapter/Plugin;->networkmonitor:Lcom/alibaba/ha/adapter/Plugin;

    const/16 v10, 0x9

    new-array v10, v10, [Lcom/alibaba/ha/adapter/Plugin;

    .line 10
    sget-object v11, Lcom/alibaba/ha/adapter/Plugin;->bizErrorReporter:Lcom/alibaba/ha/adapter/Plugin;

    aput-object v11, v10, v1

    sget-object v1, Lcom/alibaba/ha/adapter/Plugin;->crashreporter:Lcom/alibaba/ha/adapter/Plugin;

    aput-object v1, v10, v2

    sget-object v1, Lcom/alibaba/ha/adapter/Plugin;->onlineMonitor:Lcom/alibaba/ha/adapter/Plugin;

    aput-object v1, v10, v3

    sget-object v1, Lcom/alibaba/ha/adapter/Plugin;->apm:Lcom/alibaba/ha/adapter/Plugin;

    aput-object v1, v10, v4

    sget-object v1, Lcom/alibaba/ha/adapter/Plugin;->telescope:Lcom/alibaba/ha/adapter/Plugin;

    aput-object v1, v10, v5

    sget-object v1, Lcom/alibaba/ha/adapter/Plugin;->ut:Lcom/alibaba/ha/adapter/Plugin;

    aput-object v1, v10, v6

    sget-object v1, Lcom/alibaba/ha/adapter/Plugin;->watch:Lcom/alibaba/ha/adapter/Plugin;

    aput-object v1, v10, v7

    sget-object v1, Lcom/alibaba/ha/adapter/Plugin;->tlog:Lcom/alibaba/ha/adapter/Plugin;

    aput-object v1, v10, v8

    aput-object v0, v10, v9

    sput-object v10, Lcom/alibaba/ha/adapter/Plugin;->$VALUES:[Lcom/alibaba/ha/adapter/Plugin;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 10
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/alibaba/ha/adapter/Plugin;
    .locals 1

    .line 10
    const-class v0, Lcom/alibaba/ha/adapter/Plugin;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/alibaba/ha/adapter/Plugin;

    return-object p0
.end method

.method public static values()[Lcom/alibaba/ha/adapter/Plugin;
    .locals 1

    .line 10
    sget-object v0, Lcom/alibaba/ha/adapter/Plugin;->$VALUES:[Lcom/alibaba/ha/adapter/Plugin;

    invoke-virtual {v0}, [Lcom/alibaba/ha/adapter/Plugin;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/alibaba/ha/adapter/Plugin;

    return-object v0
.end method
