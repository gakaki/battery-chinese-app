.class public Lcom/mtxny/ibms/jt808/bean/Header808Bean$BodyAttrBean;
.super Ljava/lang/Object;
.source "Header808Bean.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/jt808/bean/Header808Bean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BodyAttrBean"
.end annotation


# instance fields
.field private bodyLength:I

.field private encrypt:Z

.field private split:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBodyLength()I
    .locals 1

    .line 77
    iget v0, p0, Lcom/mtxny/ibms/jt808/bean/Header808Bean$BodyAttrBean;->bodyLength:I

    return v0
.end method

.method public isEncrypt()Z
    .locals 1

    .line 69
    iget-boolean v0, p0, Lcom/mtxny/ibms/jt808/bean/Header808Bean$BodyAttrBean;->encrypt:Z

    return v0
.end method

.method public isSplit()Z
    .locals 1

    .line 61
    iget-boolean v0, p0, Lcom/mtxny/ibms/jt808/bean/Header808Bean$BodyAttrBean;->split:Z

    return v0
.end method

.method public setBodyLength(I)V
    .locals 0

    .line 81
    iput p1, p0, Lcom/mtxny/ibms/jt808/bean/Header808Bean$BodyAttrBean;->bodyLength:I

    return-void
.end method

.method public setEncrypt(Z)V
    .locals 0

    .line 73
    iput-boolean p1, p0, Lcom/mtxny/ibms/jt808/bean/Header808Bean$BodyAttrBean;->encrypt:Z

    return-void
.end method

.method public setSplit(Z)V
    .locals 0

    .line 65
    iput-boolean p1, p0, Lcom/mtxny/ibms/jt808/bean/Header808Bean$BodyAttrBean;->split:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BodyAttrBean{split="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/mtxny/ibms/jt808/bean/Header808Bean$BodyAttrBean;->split:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", encrypt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/mtxny/ibms/jt808/bean/Header808Bean$BodyAttrBean;->encrypt:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", bodyLength="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mtxny/ibms/jt808/bean/Header808Bean$BodyAttrBean;->bodyLength:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
