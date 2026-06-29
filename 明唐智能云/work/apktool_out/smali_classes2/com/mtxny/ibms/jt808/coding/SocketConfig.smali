.class public Lcom/mtxny/ibms/jt808/coding/SocketConfig;
.super Ljava/lang/Object;
.source "SocketConfig.java"


# static fields
.field public static IP:Ljava/lang/String; = ""

.field public static IP2:Ljava/lang/String; = "8.129.7.227"

.field public static JT808AuthCode:Ljava/lang/String; = ""

.field public static JT808HEADER_ENCRYPT:Ljava/lang/String; = "000"

.field public static JT808HEADER_RESERVE:Ljava/lang/String; = "00"

.field public static PORT:Ljava/lang/String; = ""

.field public static PORT2:Ljava/lang/String; = "5268"

.field private static SocketHeadLength:I = 0x10

.field private static SocketMsgCount:I = 0xb000

.field public static mManufacturerId:Ljava/lang/String; = "CCCBB"

.field private static mOrderId:Ljava/lang/String; = "1234567"

.field private static mPhone:Ljava/lang/String; = "613880887362"

.field private static mTerminalId:Ljava/lang/String; = "AAAAAAA"

.field public static mTerminalModel:Ljava/lang/String; = "ANDROID0000000000000"

.field public static mVin:Ljava/lang/String; = "LSFAM630000000008"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ClearSocketMsgCount()V
    .locals 1

    const/4 v0, 0x0

    .line 46
    sput v0, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->SocketMsgCount:I

    return-void
.end method

.method public static getIP()Ljava/lang/String;
    .locals 1

    .line 82
    sget-object v0, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->IP:Ljava/lang/String;

    return-object v0
.end method

.method public static getJT808AuthCode()Ljava/lang/String;
    .locals 1

    .line 74
    sget-object v0, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->JT808AuthCode:Ljava/lang/String;

    return-object v0
.end method

.method public static getPORT()Ljava/lang/String;
    .locals 1

    .line 90
    sget-object v0, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->PORT:Ljava/lang/String;

    return-object v0
.end method

.method public static getSocketHeadLength()I
    .locals 1

    .line 36
    sget v0, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->SocketHeadLength:I

    return v0
.end method

.method public static getSocketMsgCount()I
    .locals 2

    .line 42
    sget v0, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->SocketMsgCount:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->SocketMsgCount:I

    const v1, 0xbfff

    if-le v0, v1, :cond_0

    const v0, 0xb001

    :cond_0
    return v0
.end method

.method public static getmOrderId()Ljava/lang/String;
    .locals 1

    .line 66
    sget-object v0, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->mOrderId:Ljava/lang/String;

    return-object v0
.end method

.method public static getmPhone()Ljava/lang/String;
    .locals 1

    .line 50
    sget-object v0, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->mPhone:Ljava/lang/String;

    return-object v0
.end method

.method public static getmTerminalId()Ljava/lang/String;
    .locals 1

    .line 58
    sget-object v0, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->mTerminalId:Ljava/lang/String;

    return-object v0
.end method

.method public static setIP(Ljava/lang/String;)V
    .locals 0

    .line 86
    sput-object p0, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->IP:Ljava/lang/String;

    return-void
.end method

.method public static setJT808AuthCode(Ljava/lang/String;)V
    .locals 0

    .line 78
    sput-object p0, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->JT808AuthCode:Ljava/lang/String;

    return-void
.end method

.method public static setPORT(Ljava/lang/String;)V
    .locals 0

    .line 94
    sput-object p0, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->PORT:Ljava/lang/String;

    return-void
.end method

.method public static setmOrderId(Ljava/lang/String;)V
    .locals 0

    .line 70
    sput-object p0, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->mOrderId:Ljava/lang/String;

    return-void
.end method

.method public static setmPhone(Ljava/lang/String;)V
    .locals 0

    .line 54
    sput-object p0, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->mPhone:Ljava/lang/String;

    return-void
.end method

.method public static setmTerminalId(Ljava/lang/String;)V
    .locals 0

    .line 62
    sput-object p0, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->mTerminalId:Ljava/lang/String;

    return-void
.end method
