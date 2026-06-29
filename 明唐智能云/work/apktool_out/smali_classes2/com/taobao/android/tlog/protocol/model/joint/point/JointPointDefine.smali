.class public final enum Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;
.super Ljava/lang/Enum;
.source "JointPointDefine.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

.field public static final enum BACKGROUND:Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

.field public static final enum CUSTOM_JOINT_POINT:Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

.field public static final enum FOREGROUND:Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

.field public static final enum LIFECYCLE:Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

.field public static final enum NOTIFICATION:Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

.field public static final enum STARTUP:Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

.field public static final enum TIMER:Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;


# instance fields
.field private jointPointClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Lcom/taobao/android/tlog/protocol/model/joint/point/JointPoint;",
            ">;"
        }
    .end annotation
.end field

.field private jointPointType:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 12
    new-instance v0, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

    const-class v1, Lcom/taobao/android/tlog/protocol/model/joint/point/LifecycleJointPoint;

    const/4 v2, 0x0

    const-string v3, "LIFECYCLE"

    const-string v4, "lifecycle"

    invoke-direct {v0, v3, v2, v4, v1}, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Class;)V

    sput-object v0, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;->LIFECYCLE:Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

    .line 13
    new-instance v0, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

    const-class v1, Lcom/taobao/android/tlog/protocol/model/joint/point/NotificationJointPoint;

    const/4 v3, 0x1

    const-string v4, "NOTIFICATION"

    const-string v5, "notification"

    invoke-direct {v0, v4, v3, v5, v1}, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Class;)V

    sput-object v0, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;->NOTIFICATION:Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

    .line 14
    new-instance v0, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

    const-class v1, Lcom/taobao/android/tlog/protocol/model/joint/point/StartupJointPoint;

    const/4 v4, 0x2

    const-string v5, "STARTUP"

    const-string v6, "startup"

    invoke-direct {v0, v5, v4, v6, v1}, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Class;)V

    sput-object v0, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;->STARTUP:Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

    .line 15
    new-instance v0, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

    const-class v1, Lcom/taobao/android/tlog/protocol/model/joint/point/TimerJointPoint;

    const/4 v5, 0x3

    const-string v6, "TIMER"

    const-string v7, "timer"

    invoke-direct {v0, v6, v5, v7, v1}, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Class;)V

    sput-object v0, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;->TIMER:Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

    .line 16
    new-instance v0, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

    const-class v1, Lcom/taobao/android/tlog/protocol/model/joint/point/EventJointPoint;

    const/4 v6, 0x4

    const-string v7, "CUSTOM_JOINT_POINT"

    const-string v8, "event"

    invoke-direct {v0, v7, v6, v8, v1}, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Class;)V

    sput-object v0, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;->CUSTOM_JOINT_POINT:Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

    .line 17
    new-instance v0, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

    const-class v1, Lcom/taobao/android/tlog/protocol/model/joint/point/BackgroundJointPoint;

    const/4 v7, 0x5

    const-string v8, "BACKGROUND"

    const-string v9, "background"

    invoke-direct {v0, v8, v7, v9, v1}, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Class;)V

    sput-object v0, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;->BACKGROUND:Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

    .line 18
    new-instance v0, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

    const-class v1, Lcom/taobao/android/tlog/protocol/model/joint/point/ForegroundJointPoint;

    const/4 v8, 0x6

    const-string v9, "FOREGROUND"

    const-string v10, "foreground"

    invoke-direct {v0, v9, v8, v10, v1}, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Class;)V

    sput-object v0, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;->FOREGROUND:Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

    const/4 v1, 0x7

    new-array v1, v1, [Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

    .line 10
    sget-object v9, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;->LIFECYCLE:Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

    aput-object v9, v1, v2

    sget-object v2, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;->NOTIFICATION:Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

    aput-object v2, v1, v3

    sget-object v2, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;->STARTUP:Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

    aput-object v2, v1, v4

    sget-object v2, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;->TIMER:Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

    aput-object v2, v1, v5

    sget-object v2, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;->CUSTOM_JOINT_POINT:Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

    aput-object v2, v1, v6

    sget-object v2, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;->BACKGROUND:Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

    aput-object v2, v1, v7

    aput-object v0, v1, v8

    sput-object v1, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;->$VALUES:[Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+",
            "Lcom/taobao/android/tlog/protocol/model/joint/point/JointPoint;",
            ">;)V"
        }
    .end annotation

    .line 23
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 24
    iput-object p3, p0, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;->jointPointType:Ljava/lang/String;

    .line 25
    iput-object p4, p0, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;->jointPointClass:Ljava/lang/Class;

    return-void
.end method

.method public static fromName(Ljava/lang/String;)Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;
    .locals 5

    .line 38
    invoke-static {}, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;->values()[Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 39
    iget-object v4, v3, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;->jointPointType:Ljava/lang/String;

    invoke-virtual {v4, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;
    .locals 1

    .line 10
    const-class v0, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

    return-object p0
.end method

.method public static values()[Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;
    .locals 1

    .line 10
    sget-object v0, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;->$VALUES:[Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

    invoke-virtual {v0}, [Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;

    return-object v0
.end method


# virtual methods
.method public getJointPointClass()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Lcom/taobao/android/tlog/protocol/model/joint/point/JointPoint;",
            ">;"
        }
    .end annotation

    .line 34
    iget-object v0, p0, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;->jointPointClass:Ljava/lang/Class;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPointDefine;->jointPointType:Ljava/lang/String;

    return-object v0
.end method
