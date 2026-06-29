.class public Lcom/mtxny/ibms/jt808/bean/Header808Bean;
.super Ljava/lang/Object;
.source "Header808Bean.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/jt808/bean/Header808Bean$BodyAttrBean;
    }
.end annotation


# instance fields
.field private bodyAttr:Lcom/mtxny/ibms/jt808/bean/Header808Bean$BodyAttrBean;

.field private mobile:Ljava/lang/String;

.field private msgID:I

.field private seqNO:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBodyAttr()Lcom/mtxny/ibms/jt808/bean/Header808Bean$BodyAttrBean;
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/mtxny/ibms/jt808/bean/Header808Bean;->bodyAttr:Lcom/mtxny/ibms/jt808/bean/Header808Bean$BodyAttrBean;

    return-object v0
.end method

.method public getMobile()Ljava/lang/String;
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/mtxny/ibms/jt808/bean/Header808Bean;->mobile:Ljava/lang/String;

    return-object v0
.end method

.method public getMsgID()I
    .locals 1

    .line 26
    iget v0, p0, Lcom/mtxny/ibms/jt808/bean/Header808Bean;->msgID:I

    return v0
.end method

.method public getSeqNO()I
    .locals 1

    .line 42
    iget v0, p0, Lcom/mtxny/ibms/jt808/bean/Header808Bean;->seqNO:I

    return v0
.end method

.method public setBodyAttr(Lcom/mtxny/ibms/jt808/bean/Header808Bean$BodyAttrBean;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/mtxny/ibms/jt808/bean/Header808Bean;->bodyAttr:Lcom/mtxny/ibms/jt808/bean/Header808Bean$BodyAttrBean;

    return-void
.end method

.method public setMobile(Ljava/lang/String;)V
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/mtxny/ibms/jt808/bean/Header808Bean;->mobile:Ljava/lang/String;

    return-void
.end method

.method public setMsgID(I)V
    .locals 0

    .line 30
    iput p1, p0, Lcom/mtxny/ibms/jt808/bean/Header808Bean;->msgID:I

    return-void
.end method

.method public setSeqNO(I)V
    .locals 0

    .line 46
    iput p1, p0, Lcom/mtxny/ibms/jt808/bean/Header808Bean;->seqNO:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 96
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Header808Bean{mobile=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/jt808/bean/Header808Bean;->mobile:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", msgID="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mtxny/ibms/jt808/bean/Header808Bean;->msgID:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", bodyAttr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/jt808/bean/Header808Bean;->bodyAttr:Lcom/mtxny/ibms/jt808/bean/Header808Bean$BodyAttrBean;

    .line 99
    invoke-virtual {v1}, Lcom/mtxny/ibms/jt808/bean/Header808Bean$BodyAttrBean;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", seqNO="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mtxny/ibms/jt808/bean/Header808Bean;->seqNO:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
