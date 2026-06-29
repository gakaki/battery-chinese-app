.class public Lcom/mtxny/ibms/bean/RepairsDetailBean;
.super Ljava/lang/Object;
.source "RepairsDetailBean.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;
    }
.end annotation


# instance fields
.field private code:Ljava/lang/String;

.field private data:Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;

.field private message:Ljava/lang/String;

.field private result:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCode()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean;->code:Ljava/lang/String;

    return-object v0
.end method

.method public getData()Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean;->data:Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 15
    iget-object v0, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean;->message:Ljava/lang/String;

    return-object v0
.end method

.method public getResult()Ljava/lang/String;
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean;->result:Ljava/lang/String;

    return-object v0
.end method

.method public setCode(Ljava/lang/String;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean;->code:Ljava/lang/String;

    return-void
.end method

.method public setData(Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean;->data:Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;

    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .locals 0

    .line 19
    iput-object p1, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean;->message:Ljava/lang/String;

    return-void
.end method

.method public setResult(Ljava/lang/String;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean;->result:Ljava/lang/String;

    return-void
.end method
