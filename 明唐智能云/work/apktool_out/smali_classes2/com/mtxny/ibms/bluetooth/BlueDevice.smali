.class public Lcom/mtxny/ibms/bluetooth/BlueDevice;
.super Ljava/lang/Object;
.source "BlueDevice.java"


# instance fields
.field public address:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public state:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    iput-object p1, p0, Lcom/mtxny/ibms/bluetooth/BlueDevice;->name:Ljava/lang/String;

    .line 10
    iput-object p2, p0, Lcom/mtxny/ibms/bluetooth/BlueDevice;->address:Ljava/lang/String;

    .line 11
    iput p3, p0, Lcom/mtxny/ibms/bluetooth/BlueDevice;->state:I

    return-void
.end method
