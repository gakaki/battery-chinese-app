.class public Lcom/mtxny/ibms/bean/PushSwitchBean;
.super Ljava/lang/Object;
.source "PushSwitchBean.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/bean/PushSwitchBean$DataBean;
    }
.end annotation


# instance fields
.field private code:Ljava/lang/String;

.field private data:Lcom/mtxny/ibms/bean/PushSwitchBean$DataBean;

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

    .line 35
    iget-object v0, p0, Lcom/mtxny/ibms/bean/PushSwitchBean;->code:Ljava/lang/String;

    return-object v0
.end method

.method public getData()Lcom/mtxny/ibms/bean/PushSwitchBean$DataBean;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/mtxny/ibms/bean/PushSwitchBean;->data:Lcom/mtxny/ibms/bean/PushSwitchBean$DataBean;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/mtxny/ibms/bean/PushSwitchBean;->message:Ljava/lang/String;

    return-object v0
.end method

.method public getResult()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/mtxny/ibms/bean/PushSwitchBean;->result:Ljava/lang/String;

    return-object v0
.end method

.method public setCode(Ljava/lang/String;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/mtxny/ibms/bean/PushSwitchBean;->code:Ljava/lang/String;

    return-void
.end method

.method public setData(Lcom/mtxny/ibms/bean/PushSwitchBean$DataBean;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/mtxny/ibms/bean/PushSwitchBean;->data:Lcom/mtxny/ibms/bean/PushSwitchBean$DataBean;

    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/mtxny/ibms/bean/PushSwitchBean;->message:Ljava/lang/String;

    return-void
.end method

.method public setResult(Ljava/lang/String;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/mtxny/ibms/bean/PushSwitchBean;->result:Ljava/lang/String;

    return-void
.end method
