.class Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineStatistics$InstanceCreater;
.super Ljava/lang/Object;
.source "OnlineStatistics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineStatistics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "InstanceCreater"
.end annotation


# static fields
.field private static instance:Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineStatistics;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 20
    new-instance v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineStatistics;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineStatistics;-><init>(Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineStatistics$1;)V

    sput-object v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineStatistics$InstanceCreater;->instance:Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineStatistics;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100()Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineStatistics;
    .locals 1

    .line 19
    sget-object v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineStatistics$InstanceCreater;->instance:Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineStatistics;

    return-object v0
.end method
