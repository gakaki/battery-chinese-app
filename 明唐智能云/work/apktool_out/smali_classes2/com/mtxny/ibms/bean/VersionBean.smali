.class public Lcom/mtxny/ibms/bean/VersionBean;
.super Ljava/lang/Object;
.source "VersionBean.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/bean/VersionBean$DataBean;
    }
.end annotation


# instance fields
.field private code:Ljava/lang/String;

.field private data:Lcom/mtxny/ibms/bean/VersionBean$DataBean;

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

    .line 80
    iget-object v0, p0, Lcom/mtxny/ibms/bean/VersionBean;->code:Ljava/lang/String;

    return-object v0
.end method

.method public getData()Lcom/mtxny/ibms/bean/VersionBean$DataBean;
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/mtxny/ibms/bean/VersionBean;->data:Lcom/mtxny/ibms/bean/VersionBean$DataBean;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/mtxny/ibms/bean/VersionBean;->message:Ljava/lang/String;

    return-object v0
.end method

.method public getResult()Ljava/lang/String;
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/mtxny/ibms/bean/VersionBean;->result:Ljava/lang/String;

    return-object v0
.end method

.method public setCode(Ljava/lang/String;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/mtxny/ibms/bean/VersionBean;->code:Ljava/lang/String;

    return-void
.end method

.method public setData(Lcom/mtxny/ibms/bean/VersionBean$DataBean;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lcom/mtxny/ibms/bean/VersionBean;->data:Lcom/mtxny/ibms/bean/VersionBean$DataBean;

    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/mtxny/ibms/bean/VersionBean;->message:Ljava/lang/String;

    return-void
.end method

.method public setResult(Ljava/lang/String;)V
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/mtxny/ibms/bean/VersionBean;->result:Ljava/lang/String;

    return-void
.end method
