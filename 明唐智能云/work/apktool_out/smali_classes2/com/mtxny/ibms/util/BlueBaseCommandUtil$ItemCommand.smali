.class public Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ItemCommand;
.super Ljava/lang/Object;
.source "BlueBaseCommandUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/util/BlueBaseCommandUtil;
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

    .line 698
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCommand()Ljava/lang/String;
    .locals 1

    .line 731
    iget-object v0, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ItemCommand;->command:Ljava/lang/String;

    return-object v0
.end method

.method public getContent()Ljava/lang/String;
    .locals 1

    .line 747
    iget-object v0, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ItemCommand;->content:Ljava/lang/String;

    return-object v0
.end method

.method public getContentDesc()Ljava/lang/String;
    .locals 1

    .line 719
    iget-object v0, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ItemCommand;->contentDesc:Ljava/lang/String;

    return-object v0
.end method

.method public getLength()Ljava/lang/String;
    .locals 1

    .line 739
    iget-object v0, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ItemCommand;->length:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 711
    iget-object v0, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ItemCommand;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getTotalLength()I
    .locals 2

    .line 727
    iget-object v0, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ItemCommand;->command:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ItemCommand;->length:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ItemCommand;->content:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public setCommand(Ljava/lang/String;)V
    .locals 0

    .line 735
    iput-object p1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ItemCommand;->command:Ljava/lang/String;

    return-void
.end method

.method public setContent(Ljava/lang/String;)V
    .locals 0

    .line 751
    iput-object p1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ItemCommand;->content:Ljava/lang/String;

    return-void
.end method

.method public setContentDesc(Ljava/lang/String;)V
    .locals 0

    .line 723
    iput-object p1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ItemCommand;->contentDesc:Ljava/lang/String;

    return-void
.end method

.method public setLength(Ljava/lang/String;)V
    .locals 0

    .line 743
    iput-object p1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ItemCommand;->length:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 715
    iput-object p1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ItemCommand;->name:Ljava/lang/String;

    return-void
.end method
