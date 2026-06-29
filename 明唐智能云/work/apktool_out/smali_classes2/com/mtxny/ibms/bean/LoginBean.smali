.class public Lcom/mtxny/ibms/bean/LoginBean;
.super Ljava/lang/Object;
.source "LoginBean.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/bean/LoginBean$DataBean;
    }
.end annotation


# instance fields
.field private code:Ljava/lang/String;

.field private data:Lcom/mtxny/ibms/bean/LoginBean$DataBean;

.field private message:Ljava/lang/String;

.field private result:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCode()Ljava/lang/String;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/mtxny/ibms/bean/LoginBean;->code:Ljava/lang/String;

    return-object v0
.end method

.method public getData()Lcom/mtxny/ibms/bean/LoginBean$DataBean;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/mtxny/ibms/bean/LoginBean;->data:Lcom/mtxny/ibms/bean/LoginBean$DataBean;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/mtxny/ibms/bean/LoginBean;->message:Ljava/lang/String;

    return-object v0
.end method

.method public getResult()Ljava/lang/String;
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/mtxny/ibms/bean/LoginBean;->result:Ljava/lang/String;

    return-object v0
.end method

.method public setCode(Ljava/lang/String;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/mtxny/ibms/bean/LoginBean;->code:Ljava/lang/String;

    return-void
.end method

.method public setData(Lcom/mtxny/ibms/bean/LoginBean$DataBean;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/mtxny/ibms/bean/LoginBean;->data:Lcom/mtxny/ibms/bean/LoginBean$DataBean;

    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lcom/mtxny/ibms/bean/LoginBean;->message:Ljava/lang/String;

    return-void
.end method

.method public setResult(Ljava/lang/String;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/mtxny/ibms/bean/LoginBean;->result:Ljava/lang/String;

    return-void
.end method
