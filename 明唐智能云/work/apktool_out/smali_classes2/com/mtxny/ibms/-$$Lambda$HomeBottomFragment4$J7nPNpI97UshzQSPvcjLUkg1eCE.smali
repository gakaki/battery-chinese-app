.class public final synthetic Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment4$J7nPNpI97UshzQSPvcjLUkg1eCE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/mtxny/ibms/bluetooth/SocketThread$CallObj;


# instance fields
.field private final synthetic f$0:Lcom/mtxny/ibms/HomeBottomFragment4;

.field private final synthetic f$1:Landroid/bluetooth/BluetoothDevice;


# direct methods
.method public synthetic constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment4;Landroid/bluetooth/BluetoothDevice;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment4$J7nPNpI97UshzQSPvcjLUkg1eCE;->f$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    iput-object p2, p0, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment4$J7nPNpI97UshzQSPvcjLUkg1eCE;->f$1:Landroid/bluetooth/BluetoothDevice;

    return-void
.end method


# virtual methods
.method public final call(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment4$J7nPNpI97UshzQSPvcjLUkg1eCE;->f$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    iget-object v1, p0, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment4$J7nPNpI97UshzQSPvcjLUkg1eCE;->f$1:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v0, v1, p1}, Lcom/mtxny/ibms/HomeBottomFragment4;->lambda$connect$4$HomeBottomFragment4(Landroid/bluetooth/BluetoothDevice;Ljava/lang/Object;)V

    return-void
.end method
