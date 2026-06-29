.class public Lcom/mtxny/ibms/bean/OverduInfoBean;
.super Ljava/lang/Object;
.source "OverduInfoBean.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/bean/OverduInfoBean$DataBean;
    }
.end annotation


# instance fields
.field private code:Ljava/lang/String;

.field private data:Lcom/mtxny/ibms/bean/OverduInfoBean$DataBean;

.field private message:Ljava/lang/String;

.field private result:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCode()Ljava/lang/String;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/mtxny/ibms/bean/OverduInfoBean;->code:Ljava/lang/String;

    return-object v0
.end method

.method public getData()Lcom/mtxny/ibms/bean/OverduInfoBean$DataBean;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/mtxny/ibms/bean/OverduInfoBean;->data:Lcom/mtxny/ibms/bean/OverduInfoBean$DataBean;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/mtxny/ibms/bean/OverduInfoBean;->message:Ljava/lang/String;

    return-object v0
.end method

.method public getResult()Ljava/lang/String;
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/mtxny/ibms/bean/OverduInfoBean;->result:Ljava/lang/String;

    return-object v0
.end method
