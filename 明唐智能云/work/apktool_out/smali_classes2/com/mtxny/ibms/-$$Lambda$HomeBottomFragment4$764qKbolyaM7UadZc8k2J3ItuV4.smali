.class public final synthetic Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment4$764qKbolyaM7UadZc8k2J3ItuV4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/mtxny/ibms/HomeBottomFragment4;

.field private final synthetic f$1:Landroid/bluetooth/BluetoothDevice;


# direct methods
.method public synthetic constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment4;Landroid/bluetooth/BluetoothDevice;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment4$764qKbolyaM7UadZc8k2J3ItuV4;->f$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    iput-object p2, p0, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment4$764qKbolyaM7UadZc8k2J3ItuV4;->f$1:Landroid/bluetooth/BluetoothDevice;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment4$764qKbolyaM7UadZc8k2J3ItuV4;->f$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    iget-object v1, p0, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment4$764qKbolyaM7UadZc8k2J3ItuV4;->f$1:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/HomeBottomFragment4;->lambda$connect$3$HomeBottomFragment4(Landroid/bluetooth/BluetoothDevice;)V

    return-void
.end method
