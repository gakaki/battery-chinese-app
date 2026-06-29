.class public Lcom/mtxny/ibms/jt808/bean/JTT808Bean;
.super Ljava/lang/Object;
.source "JTT808Bean.java"


# instance fields
.field private authenticationCode:[B

.field private msgBodyAttributes:I

.field private msgFlowNumber:I

.field private msgId:I

.field private phoneNumber:Ljava/lang/String;

.field private replyFlowNumber:I

.field private replyResult:I

.field private returnMsgId:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAuthenticationCode()[B
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->authenticationCode:[B

    return-object v0
.end method

.method public getMsgBodyAttributes()I
    .locals 1

    .line 42
    iget v0, p0, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->msgBodyAttributes:I

    return v0
.end method

.method public getMsgFlowNumber()I
    .locals 1

    .line 58
    iget v0, p0, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->msgFlowNumber:I

    return v0
.end method

.method public getMsgId()I
    .locals 1

    .line 34
    iget v0, p0, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->msgId:I

    return v0
.end method

.method public getPhoneNumber()Ljava/lang/String;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->phoneNumber:Ljava/lang/String;

    return-object v0
.end method

.method public getReplyFlowNumber()I
    .locals 1

    .line 66
    iget v0, p0, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->replyFlowNumber:I

    return v0
.end method

.method public getReplyResult()I
    .locals 1

    .line 74
    iget v0, p0, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->replyResult:I

    return v0
.end method

.method public getReturnMsgId()I
    .locals 1

    .line 90
    iget v0, p0, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->returnMsgId:I

    return v0
.end method

.method public setAuthenticationCode([B)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->authenticationCode:[B

    return-void
.end method

.method public setMsgBodyAttributes([B)V
    .locals 0

    .line 46
    invoke-static {p1}, Lcom/mtxny/ibms/util/ByteUtil;->bytes2Int([B)I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->msgBodyAttributes:I

    return-void
.end method

.method public setMsgFlowNumber([B)V
    .locals 0

    .line 62
    invoke-static {p1}, Lcom/mtxny/ibms/util/ByteUtil;->bytes2Int([B)I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->msgFlowNumber:I

    return-void
.end method

.method public setMsgId([B)V
    .locals 0

    .line 38
    invoke-static {p1}, Lcom/mtxny/ibms/util/ByteUtil;->bytes2Int([B)I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->msgId:I

    return-void
.end method

.method public setPhoneNumber([B)V
    .locals 0

    .line 54
    invoke-static {p1}, Lcom/mtxny/ibms/util/HexUtil;->ByteToString([B)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->phoneNumber:Ljava/lang/String;

    return-void
.end method

.method public setReplyFlowNumber([B)V
    .locals 0

    .line 70
    invoke-static {p1}, Lcom/mtxny/ibms/util/ByteUtil;->bytes2Int([B)I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->replyFlowNumber:I

    return-void
.end method

.method public setReplyResult(B)V
    .locals 0

    .line 78
    invoke-static {p1}, Lcom/mtxny/ibms/util/ByteUtil;->byte2Int(B)I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->replyResult:I

    return-void
.end method

.method public setReturnMsgId([B)V
    .locals 0

    .line 94
    invoke-static {p1}, Lcom/mtxny/ibms/util/ByteUtil;->fourBytes2Int([B)I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->returnMsgId:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 99
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JTT808Bean{msgId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->msgId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", msgBodyAttributes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->msgBodyAttributes:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", phoneNumber=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->phoneNumber:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", msgFlowNumber="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->msgFlowNumber:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", replyFlowNumber="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->replyFlowNumber:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", replyResult="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->replyResult:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", returnMsgId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->returnMsgId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", authenticationCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->authenticationCode:[B

    .line 107
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
