.class public Lcom/mtxny/ibms/bluetooth/ChatClient;
.super Ljava/lang/Object;
.source "ChatClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/bluetooth/ChatClient$GetMase;
    }
.end annotation


# instance fields
.field private volatile buffer:Ljava/lang/StringBuffer;

.field private final device:Landroid/bluetooth/BluetoothDevice;

.field private is:Ljava/io/InputStream;

.field private volatile isConnected:Z

.field private mListener:Lcom/mtxny/ibms/bluetooth/ChatClient$GetMase;

.field private sendMsg:Ljava/lang/String;

.field private socket:Landroid/bluetooth/BluetoothSocket;

.field private volatile start:Z

.field private step:I

.field private stepBefore:I

.field private stream:Ljava/io/OutputStream;


# direct methods
.method public constructor <init>(Landroid/bluetooth/BluetoothSocket;Landroid/bluetooth/BluetoothDevice;)V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 88
    iput v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->stepBefore:I

    const/4 v0, 0x0

    .line 89
    iput-object v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->buffer:Ljava/lang/StringBuffer;

    .line 23
    iput-object p1, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->socket:Landroid/bluetooth/BluetoothSocket;

    const/4 p1, 0x1

    .line 24
    iput-boolean p1, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->isConnected:Z

    .line 25
    iput-object p2, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->device:Landroid/bluetooth/BluetoothDevice;

    .line 27
    new-instance p1, Ljava/lang/Thread;

    invoke-direct {p1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 28
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lcom/mtxny/ibms/bluetooth/-$$Lambda$ChatClient$4AKavnP7eF4jq_CIwZftW-vwkU0;

    invoke-direct {p2, p0}, Lcom/mtxny/ibms/bluetooth/-$$Lambda$ChatClient$4AKavnP7eF4jq_CIwZftW-vwkU0;-><init>(Lcom/mtxny/ibms/bluetooth/ChatClient;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 45
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/bluetooth/ChatClient;)Ljava/io/OutputStream;
    .locals 0

    .line 16
    iget-object p0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->stream:Ljava/io/OutputStream;

    return-object p0
.end method

.method static synthetic access$002(Lcom/mtxny/ibms/bluetooth/ChatClient;Ljava/io/OutputStream;)Ljava/io/OutputStream;
    .locals 0

    .line 16
    iput-object p1, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->stream:Ljava/io/OutputStream;

    return-object p1
.end method

.method static synthetic access$100(Lcom/mtxny/ibms/bluetooth/ChatClient;)Landroid/bluetooth/BluetoothSocket;
    .locals 0

    .line 16
    iget-object p0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->socket:Landroid/bluetooth/BluetoothSocket;

    return-object p0
.end method

.method static synthetic access$200(Lcom/mtxny/ibms/bluetooth/ChatClient;)Ljava/lang/String;
    .locals 0

    .line 16
    iget-object p0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->sendMsg:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$202(Lcom/mtxny/ibms/bluetooth/ChatClient;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 16
    iput-object p1, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->sendMsg:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$302(Lcom/mtxny/ibms/bluetooth/ChatClient;Z)Z
    .locals 0

    .line 16
    iput-boolean p1, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->start:Z

    return p1
.end method

.method private reset()V
    .locals 3

    .line 92
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->mListener:Lcom/mtxny/ibms/bluetooth/ChatClient$GetMase;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->buffer:Ljava/lang/StringBuffer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 93
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->mListener:Lcom/mtxny/ibms/bluetooth/ChatClient$GetMase;

    iget-object v1, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->sendMsg:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/mtxny/ibms/bluetooth/ChatClient$GetMase;->getMase(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    .line 98
    iput-boolean v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->start:Z

    .line 99
    iput v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->step:I

    .line 100
    iput v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->stepBefore:I

    const/4 v0, 0x0

    .line 101
    iput-object v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->buffer:Ljava/lang/StringBuffer;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    const/4 v0, 0x0

    .line 131
    iput-boolean v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->isConnected:Z

    .line 133
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->socket:Landroid/bluetooth/BluetoothSocket;

    if-eqz v0, :cond_0

    .line 135
    :try_start_0
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothSocket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 137
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 141
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->stream:Ljava/io/OutputStream;

    if-eqz v0, :cond_1

    .line 143
    :try_start_1
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 145
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 149
    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->is:Ljava/io/InputStream;

    if-eqz v0, :cond_2

    .line 151
    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    .line 153
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_2
    :goto_2
    const/4 v0, 0x0

    .line 156
    iput-object v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->socket:Landroid/bluetooth/BluetoothSocket;

    .line 157
    iput-object v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->stream:Ljava/io/OutputStream;

    .line 158
    iput-object v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->is:Ljava/io/InputStream;

    return-void
.end method

.method public getDevice()Landroid/bluetooth/BluetoothDevice;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->device:Landroid/bluetooth/BluetoothDevice;

    return-object v0
.end method

.method public isConnected()Z
    .locals 1

    .line 82
    iget-boolean v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->isConnected:Z

    return v0
.end method

.method public synthetic lambda$new$0$ChatClient()V
    .locals 2

    .line 29
    :cond_0
    :goto_0
    iget-boolean v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->isConnected:Z

    if-eqz v0, :cond_2

    .line 30
    iget-boolean v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->start:Z

    if-eqz v0, :cond_0

    .line 32
    iget v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->stepBefore:I

    if-eqz v0, :cond_1

    iget v1, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->step:I

    if-ne v0, v1, :cond_1

    .line 34
    invoke-direct {p0}, Lcom/mtxny/ibms/bluetooth/ChatClient;->reset()V

    goto :goto_0

    .line 37
    :cond_1
    iget v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->step:I

    iput v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->stepBefore:I

    const-wide/16 v0, 0xf

    .line 39
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 41
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public run()V
    .locals 3

    .line 166
    :try_start_0
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->socket:Landroid/bluetooth/BluetoothSocket;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->is:Ljava/io/InputStream;

    .line 168
    :goto_0
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->is:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    .line 169
    iget v1, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->step:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->step:I

    .line 171
    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    .line 172
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v1, v2, :cond_0

    .line 173
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "0"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 175
    :cond_0
    iget-object v1, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->buffer:Ljava/lang/StringBuffer;

    if-nez v1, :cond_1

    .line 176
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v1, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->buffer:Ljava/lang/StringBuffer;

    .line 178
    :cond_1
    iget-object v1, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 184
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 188
    invoke-virtual {p0}, Lcom/mtxny/ibms/bluetooth/ChatClient;->close()V

    :cond_2
    return-void
.end method

.method public send(Ljava/lang/String;)V
    .locals 1

    .line 58
    new-instance v0, Lcom/mtxny/ibms/bluetooth/ChatClient$1;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/bluetooth/ChatClient$1;-><init>(Lcom/mtxny/ibms/bluetooth/ChatClient;Ljava/lang/String;)V

    .line 77
    invoke-virtual {v0}, Lcom/mtxny/ibms/bluetooth/ChatClient$1;->start()V

    return-void
.end method

.method public setListener(Lcom/mtxny/ibms/bluetooth/ChatClient$GetMase;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lcom/mtxny/ibms/bluetooth/ChatClient;->mListener:Lcom/mtxny/ibms/bluetooth/ChatClient$GetMase;

    return-void
.end method
