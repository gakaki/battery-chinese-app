.class public Lcom/mtxny/ibms/jt808/bean/Generate808andSeqBean;
.super Ljava/lang/Object;
.source "Generate808andSeqBean.java"


# instance fields
.field private bytes:[B

.field private seqNo:I

.field private timestamp:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(I[B)V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    iput p1, p0, Lcom/mtxny/ibms/jt808/bean/Generate808andSeqBean;->seqNo:I

    .line 8
    iput-object p2, p0, Lcom/mtxny/ibms/jt808/bean/Generate808andSeqBean;->bytes:[B

    return-void
.end method

.method public constructor <init>(I[BJ)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput p1, p0, Lcom/mtxny/ibms/jt808/bean/Generate808andSeqBean;->seqNo:I

    .line 13
    iput-object p2, p0, Lcom/mtxny/ibms/jt808/bean/Generate808andSeqBean;->bytes:[B

    .line 14
    iput-wide p3, p0, Lcom/mtxny/ibms/jt808/bean/Generate808andSeqBean;->timestamp:J

    return-void
.end method


# virtual methods
.method public getBytes()[B
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/mtxny/ibms/jt808/bean/Generate808andSeqBean;->bytes:[B

    return-object v0
.end method

.method public getSeqNo()I
    .locals 1

    .line 30
    iget v0, p0, Lcom/mtxny/ibms/jt808/bean/Generate808andSeqBean;->seqNo:I

    return v0
.end method

.method public getTimestamp()J
    .locals 2

    .line 22
    iget-wide v0, p0, Lcom/mtxny/ibms/jt808/bean/Generate808andSeqBean;->timestamp:J

    return-wide v0
.end method

.method public setBytes([B)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/mtxny/ibms/jt808/bean/Generate808andSeqBean;->bytes:[B

    return-void
.end method

.method public setSeqNo(I)V
    .locals 0

    .line 34
    iput p1, p0, Lcom/mtxny/ibms/jt808/bean/Generate808andSeqBean;->seqNo:I

    return-void
.end method

.method public setTimestamp(J)V
    .locals 0

    .line 26
    iput-wide p1, p0, Lcom/mtxny/ibms/jt808/bean/Generate808andSeqBean;->timestamp:J

    return-void
.end method
