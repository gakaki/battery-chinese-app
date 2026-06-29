.class public Lcom/mtxny/ibms/bluetooth/SocketThread;
.super Ljava/lang/Thread;
.source "SocketThread.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/bluetooth/SocketThread$CallObj;
    }
.end annotation


# static fields
.field private static volatile curChatClient:Lcom/mtxny/ibms/bluetooth/ChatClient;

.field private static hasException:Z

.field public static uuid:Ljava/util/UUID;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "00001101-0000-1000-8000-00805F9B34FB"

    .line 20
    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lcom/mtxny/ibms/bluetooth/SocketThread;->uuid:Ljava/util/UUID;

    const/4 v0, 0x0

    .line 27
    sput-boolean v0, Lcom/mtxny/ibms/bluetooth/SocketThread;->hasException:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 79
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method

.method private static closeChat()V
    .locals 1

    .line 68
    sget-object v0, Lcom/mtxny/ibms/bluetooth/SocketThread;->curChatClient:Lcom/mtxny/ibms/bluetooth/ChatClient;

    if-eqz v0, :cond_0

    .line 69
    sget-object v0, Lcom/mtxny/ibms/bluetooth/SocketThread;->curChatClient:Lcom/mtxny/ibms/bluetooth/ChatClient;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bluetooth/ChatClient;->close()V

    :cond_0
    return-void
.end method

.method public static getClient(Landroid/bluetooth/BluetoothDevice;Lcom/mtxny/ibms/bluetooth/SocketThread$CallObj;)V
    .locals 2

    const/4 v0, 0x0

    .line 30
    sput-boolean v0, Lcom/mtxny/ibms/bluetooth/SocketThread;->hasException:Z

    .line 33
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mtxny/ibms/bluetooth/-$$Lambda$SocketThread$8MqUfG6ZL1uhPhNcUpNHEvhAHFc;

    invoke-direct {v1, p0, p1}, Lcom/mtxny/ibms/bluetooth/-$$Lambda$SocketThread$8MqUfG6ZL1uhPhNcUpNHEvhAHFc;-><init>(Landroid/bluetooth/BluetoothDevice;Lcom/mtxny/ibms/bluetooth/SocketThread$CallObj;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 60
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method static synthetic lambda$getClient$0(Lcom/mtxny/ibms/bluetooth/SocketThread$CallObj;)V
    .locals 1

    .line 51
    sget-boolean v0, Lcom/mtxny/ibms/bluetooth/SocketThread;->hasException:Z

    if-nez v0, :cond_0

    .line 52
    sget-object v0, Lcom/mtxny/ibms/bluetooth/SocketThread;->curChatClient:Lcom/mtxny/ibms/bluetooth/ChatClient;

    invoke-interface {p0, v0}, Lcom/mtxny/ibms/bluetooth/SocketThread$CallObj;->call(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 54
    invoke-interface {p0, v0}, Lcom/mtxny/ibms/bluetooth/SocketThread$CallObj;->call(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method static synthetic lambda$getClient$1(Landroid/bluetooth/BluetoothDevice;Lcom/mtxny/ibms/bluetooth/SocketThread$CallObj;)V
    .locals 3

    .line 36
    :try_start_0
    invoke-static {}, Lcom/mtxny/ibms/bluetooth/SocketThread;->closeChat()V

    .line 38
    sget-object v0, Lcom/mtxny/ibms/bluetooth/SocketThread;->uuid:Ljava/util/UUID;

    invoke-virtual {p0, v0}, Landroid/bluetooth/BluetoothDevice;->createInsecureRfcommSocketToServiceRecord(Ljava/util/UUID;)Landroid/bluetooth/BluetoothSocket;

    move-result-object v0

    .line 40
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothSocket;->connect()V

    .line 41
    new-instance v1, Lcom/mtxny/ibms/bluetooth/ChatClient;

    invoke-direct {v1, v0, p0}, Lcom/mtxny/ibms/bluetooth/ChatClient;-><init>(Landroid/bluetooth/BluetoothSocket;Landroid/bluetooth/BluetoothDevice;)V

    sput-object v1, Lcom/mtxny/ibms/bluetooth/SocketThread;->curChatClient:Lcom/mtxny/ibms/bluetooth/ChatClient;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    .line 50
    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/mtxny/ibms/bluetooth/-$$Lambda$SocketThread$dOMzENF-K-CYUnwu_dFIbDLN3Xo;

    invoke-direct {v0, p1}, Lcom/mtxny/ibms/bluetooth/-$$Lambda$SocketThread$dOMzENF-K-CYUnwu_dFIbDLN3Xo;-><init>(Lcom/mtxny/ibms/bluetooth/SocketThread$CallObj;)V

    :goto_0
    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_2

    :catch_0
    move-exception p0

    .line 44
    :try_start_1
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    const/4 v0, 0x1

    .line 45
    sput-boolean v0, Lcom/mtxny/ibms/bluetooth/SocketThread;->hasException:Z

    const-string v0, "SocketThread"

    .line 46
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getClient: ====="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/mtxny/ibms/util/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_0

    .line 50
    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/mtxny/ibms/bluetooth/-$$Lambda$SocketThread$dOMzENF-K-CYUnwu_dFIbDLN3Xo;

    invoke-direct {v0, p1}, Lcom/mtxny/ibms/bluetooth/-$$Lambda$SocketThread$dOMzENF-K-CYUnwu_dFIbDLN3Xo;-><init>(Lcom/mtxny/ibms/bluetooth/SocketThread$CallObj;)V

    goto :goto_0

    :cond_0
    :goto_1
    return-void

    :goto_2
    if-eqz p1, :cond_1

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/mtxny/ibms/bluetooth/-$$Lambda$SocketThread$dOMzENF-K-CYUnwu_dFIbDLN3Xo;

    invoke-direct {v1, p1}, Lcom/mtxny/ibms/bluetooth/-$$Lambda$SocketThread$dOMzENF-K-CYUnwu_dFIbDLN3Xo;-><init>(Lcom/mtxny/ibms/bluetooth/SocketThread$CallObj;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 58
    :cond_1
    throw p0
.end method


# virtual methods
.method public run()V
    .locals 0

    return-void
.end method
