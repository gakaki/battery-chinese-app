.class public final synthetic Lcom/mtxny/ibms/bluetooth/-$$Lambda$SocketThread$8MqUfG6ZL1uhPhNcUpNHEvhAHFc;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Landroid/bluetooth/BluetoothDevice;

.field private final synthetic f$1:Lcom/mtxny/ibms/bluetooth/SocketThread$CallObj;


# direct methods
.method public synthetic constructor <init>(Landroid/bluetooth/BluetoothDevice;Lcom/mtxny/ibms/bluetooth/SocketThread$CallObj;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mtxny/ibms/bluetooth/-$$Lambda$SocketThread$8MqUfG6ZL1uhPhNcUpNHEvhAHFc;->f$0:Landroid/bluetooth/BluetoothDevice;

    iput-object p2, p0, Lcom/mtxny/ibms/bluetooth/-$$Lambda$SocketThread$8MqUfG6ZL1uhPhNcUpNHEvhAHFc;->f$1:Lcom/mtxny/ibms/bluetooth/SocketThread$CallObj;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/-$$Lambda$SocketThread$8MqUfG6ZL1uhPhNcUpNHEvhAHFc;->f$0:Landroid/bluetooth/BluetoothDevice;

    iget-object v1, p0, Lcom/mtxny/ibms/bluetooth/-$$Lambda$SocketThread$8MqUfG6ZL1uhPhNcUpNHEvhAHFc;->f$1:Lcom/mtxny/ibms/bluetooth/SocketThread$CallObj;

    invoke-static {v0, v1}, Lcom/mtxny/ibms/bluetooth/SocketThread;->lambda$getClient$1(Landroid/bluetooth/BluetoothDevice;Lcom/mtxny/ibms/bluetooth/SocketThread$CallObj;)V

    return-void
.end method
