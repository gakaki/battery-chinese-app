.class public Lcom/mtxny/ibms/bean/LeftMenuBean;
.super Ljava/lang/Object;
.source "LeftMenuBean.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;
    }
.end annotation


# instance fields
.field private code:Ljava/lang/String;

.field private data:Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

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

    .line 73
    iget-object v0, p0, Lcom/mtxny/ibms/bean/LeftMenuBean;->code:Ljava/lang/String;

    return-object v0
.end method

.method public getData()Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/mtxny/ibms/bean/LeftMenuBean;->data:Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/mtxny/ibms/bean/LeftMenuBean;->message:Ljava/lang/String;

    return-object v0
.end method

.method public getResult()Ljava/lang/String;
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/mtxny/ibms/bean/LeftMenuBean;->result:Ljava/lang/String;

    return-object v0
.end method

.method public setCode(Ljava/lang/String;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/mtxny/ibms/bean/LeftMenuBean;->code:Ljava/lang/String;

    return-void
.end method

.method public setData(Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/mtxny/ibms/bean/LeftMenuBean;->data:Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/mtxny/ibms/bean/LeftMenuBean;->message:Ljava/lang/String;

    return-void
.end method

.method public setResult(Ljava/lang/String;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcom/mtxny/ibms/bean/LeftMenuBean;->result:Ljava/lang/String;

    return-void
.end method
