.class Lcom/alibaba/sdk/android/push/utils/ThirdPushLogger$Holder;
.super Ljava/lang/Object;
.source "ThirdPushLogger.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/alibaba/sdk/android/push/utils/ThirdPushLogger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Holder"
.end annotation


# static fields
.field private static final instance:Lcom/alibaba/sdk/android/logger/BaseSdkLogApi;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 14
    new-instance v0, Lcom/alibaba/sdk/android/logger/BaseSdkLogApi;

    const-string v1, "ThirdPush"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/alibaba/sdk/android/logger/BaseSdkLogApi;-><init>(Ljava/lang/String;Z)V

    sput-object v0, Lcom/alibaba/sdk/android/push/utils/ThirdPushLogger$Holder;->instance:Lcom/alibaba/sdk/android/logger/BaseSdkLogApi;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lcom/alibaba/sdk/android/logger/BaseSdkLogApi;
    .locals 1

    .line 13
    sget-object v0, Lcom/alibaba/sdk/android/push/utils/ThirdPushLogger$Holder;->instance:Lcom/alibaba/sdk/android/logger/BaseSdkLogApi;

    return-object v0
.end method
