.class public Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;
.super Ljava/lang/Object;
.source "BlueListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bluetooth/BlueListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BlueToothWapper"
.end annotation


# instance fields
.field private bondStatus:Ljava/lang/String;

.field private device:Landroid/bluetooth/BluetoothDevice;

.field public name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V
    .locals 0

    .line 214
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 215
    iput-object p1, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->name:Ljava/lang/String;

    .line 216
    iput-object p2, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->device:Landroid/bluetooth/BluetoothDevice;

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;)Landroid/bluetooth/BluetoothDevice;
    .locals 0

    .line 190
    iget-object p0, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->device:Landroid/bluetooth/BluetoothDevice;

    return-object p0
.end method


# virtual methods
.method public getBondStatus()Ljava/lang/String;
    .locals 1

    .line 199
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->bondStatus:Ljava/lang/String;

    return-object v0
.end method

.method public getDevice()Landroid/bluetooth/BluetoothDevice;
    .locals 1

    .line 207
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->device:Landroid/bluetooth/BluetoothDevice;

    return-object v0
.end method

.method public setBondStatus(Ljava/lang/String;)V
    .locals 0

    .line 203
    iput-object p1, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->bondStatus:Ljava/lang/String;

    return-void
.end method

.method public setDevice(Landroid/bluetooth/BluetoothDevice;)V
    .locals 0

    .line 211
    iput-object p1, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->device:Landroid/bluetooth/BluetoothDevice;

    return-void
.end method
