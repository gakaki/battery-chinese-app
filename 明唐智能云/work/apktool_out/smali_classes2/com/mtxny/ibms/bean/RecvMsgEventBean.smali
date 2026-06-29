.class public Lcom/mtxny/ibms/bean/RecvMsgEventBean;
.super Ljava/lang/Object;
.source "RecvMsgEventBean.java"


# instance fields
.field public arg1:I

.field public arg2:I

.field public obj:Ljava/lang/Object;

.field public what:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 5
    iput v0, p0, Lcom/mtxny/ibms/bean/RecvMsgEventBean;->arg1:I

    .line 6
    iput v0, p0, Lcom/mtxny/ibms/bean/RecvMsgEventBean;->arg2:I

    const/4 v0, 0x0

    .line 7
    iput-object v0, p0, Lcom/mtxny/ibms/bean/RecvMsgEventBean;->obj:Ljava/lang/Object;

    .line 11
    iput p1, p0, Lcom/mtxny/ibms/bean/RecvMsgEventBean;->what:I

    return-void
.end method

.method public constructor <init>(III)V
    .locals 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 5
    iput v0, p0, Lcom/mtxny/ibms/bean/RecvMsgEventBean;->arg1:I

    .line 6
    iput v0, p0, Lcom/mtxny/ibms/bean/RecvMsgEventBean;->arg2:I

    const/4 v0, 0x0

    .line 7
    iput-object v0, p0, Lcom/mtxny/ibms/bean/RecvMsgEventBean;->obj:Ljava/lang/Object;

    .line 15
    iput p1, p0, Lcom/mtxny/ibms/bean/RecvMsgEventBean;->what:I

    .line 16
    iput p2, p0, Lcom/mtxny/ibms/bean/RecvMsgEventBean;->arg1:I

    .line 17
    iput p3, p0, Lcom/mtxny/ibms/bean/RecvMsgEventBean;->arg2:I

    return-void
.end method

.method public constructor <init>(IIILjava/lang/Object;)V
    .locals 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 5
    iput v0, p0, Lcom/mtxny/ibms/bean/RecvMsgEventBean;->arg1:I

    .line 6
    iput v0, p0, Lcom/mtxny/ibms/bean/RecvMsgEventBean;->arg2:I

    const/4 v0, 0x0

    .line 7
    iput-object v0, p0, Lcom/mtxny/ibms/bean/RecvMsgEventBean;->obj:Ljava/lang/Object;

    .line 21
    iput p1, p0, Lcom/mtxny/ibms/bean/RecvMsgEventBean;->what:I

    .line 22
    iput p2, p0, Lcom/mtxny/ibms/bean/RecvMsgEventBean;->arg1:I

    .line 23
    iput p3, p0, Lcom/mtxny/ibms/bean/RecvMsgEventBean;->arg2:I

    .line 24
    iput-object p4, p0, Lcom/mtxny/ibms/bean/RecvMsgEventBean;->obj:Ljava/lang/Object;

    return-void
.end method
