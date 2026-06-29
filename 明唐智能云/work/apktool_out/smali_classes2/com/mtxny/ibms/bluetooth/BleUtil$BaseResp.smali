.class public Lcom/mtxny/ibms/bluetooth/BleUtil$BaseResp;
.super Ljava/lang/Object;
.source "BleUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bluetooth/BleUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BaseResp"
.end annotation


# instance fields
.field private commandId:Ljava/lang/String;

.field private commandNameId:Ljava/lang/String;

.field commands:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bluetooth/BleUtil$ItemCommand;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 721
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCommandId()Ljava/lang/String;
    .locals 1

    .line 735
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$BaseResp;->commandId:Ljava/lang/String;

    return-object v0
.end method

.method public getCommandNameId()Ljava/lang/String;
    .locals 1

    .line 747
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$BaseResp;->commandNameId:Ljava/lang/String;

    return-object v0
.end method

.method public getCommands()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bluetooth/BleUtil$ItemCommand;",
            ">;"
        }
    .end annotation

    .line 727
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$BaseResp;->commands:Ljava/util/List;

    return-object v0
.end method

.method public setCommandId(Ljava/lang/String;)V
    .locals 0

    .line 739
    iput-object p1, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$BaseResp;->commandId:Ljava/lang/String;

    return-void
.end method

.method public setCommandNameId(Ljava/lang/String;)V
    .locals 0

    .line 743
    iput-object p1, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$BaseResp;->commandNameId:Ljava/lang/String;

    return-void
.end method

.method public setCommands(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bluetooth/BleUtil$ItemCommand;",
            ">;)V"
        }
    .end annotation

    .line 731
    iput-object p1, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$BaseResp;->commands:Ljava/util/List;

    return-void
.end method
