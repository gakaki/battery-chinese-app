.class public Lcom/mtxny/ibms/bluetooth/BleUtil$ItemCommand;
.super Ljava/lang/Object;
.source "BleUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bluetooth/BleUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ItemCommand"
.end annotation


# instance fields
.field private command:Ljava/lang/String;

.field private content:Ljava/lang/String;

.field private contentDesc:Ljava/lang/String;

.field private length:Ljava/lang/String;

.field private name:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 751
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCommand()Ljava/lang/String;
    .locals 1

    .line 784
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$ItemCommand;->command:Ljava/lang/String;

    return-object v0
.end method

.method public getContent()Ljava/lang/String;
    .locals 1

    .line 800
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$ItemCommand;->content:Ljava/lang/String;

    return-object v0
.end method

.method public getContentDesc()Ljava/lang/String;
    .locals 1

    .line 772
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$ItemCommand;->contentDesc:Ljava/lang/String;

    return-object v0
.end method

.method public getLength()Ljava/lang/String;
    .locals 1

    .line 792
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$ItemCommand;->length:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 764
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$ItemCommand;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getTotalLength()I
    .locals 2

    .line 780
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$ItemCommand;->command:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v1, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$ItemCommand;->length:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$ItemCommand;->content:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public setCommand(Ljava/lang/String;)V
    .locals 0

    .line 788
    iput-object p1, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$ItemCommand;->command:Ljava/lang/String;

    return-void
.end method

.method public setContent(Ljava/lang/String;)V
    .locals 0

    .line 804
    iput-object p1, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$ItemCommand;->content:Ljava/lang/String;

    return-void
.end method

.method public setContentDesc(Ljava/lang/String;)V
    .locals 0

    .line 776
    iput-object p1, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$ItemCommand;->contentDesc:Ljava/lang/String;

    return-void
.end method

.method public setLength(Ljava/lang/String;)V
    .locals 0

    .line 796
    iput-object p1, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$ItemCommand;->length:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 768
    iput-object p1, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$ItemCommand;->name:Ljava/lang/String;

    return-void
.end method
