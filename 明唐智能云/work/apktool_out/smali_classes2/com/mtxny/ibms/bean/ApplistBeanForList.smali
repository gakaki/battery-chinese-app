.class public Lcom/mtxny/ibms/bean/ApplistBeanForList;
.super Ljava/lang/Object;
.source "ApplistBeanForList.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;,
        Lcom/mtxny/ibms/bean/ApplistBeanForList$ApplistData;
    }
.end annotation


# instance fields
.field private code:Ljava/lang/String;

.field private data:Lcom/mtxny/ibms/bean/ApplistBeanForList$ApplistData;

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

    .line 22
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ApplistBeanForList;->code:Ljava/lang/String;

    return-object v0
.end method

.method public getData()Lcom/mtxny/ibms/bean/ApplistBeanForList$ApplistData;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ApplistBeanForList;->data:Lcom/mtxny/ibms/bean/ApplistBeanForList$ApplistData;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 14
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ApplistBeanForList;->message:Ljava/lang/String;

    return-object v0
.end method

.method public getResult()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ApplistBeanForList;->result:Ljava/lang/String;

    return-object v0
.end method

.method public setCode(Ljava/lang/String;)V
    .locals 0

    .line 26
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ApplistBeanForList;->code:Ljava/lang/String;

    return-void
.end method

.method public setData(Lcom/mtxny/ibms/bean/ApplistBeanForList$ApplistData;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ApplistBeanForList;->data:Lcom/mtxny/ibms/bean/ApplistBeanForList$ApplistData;

    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .locals 0

    .line 18
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ApplistBeanForList;->message:Ljava/lang/String;

    return-void
.end method

.method public setResult(Ljava/lang/String;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ApplistBeanForList;->result:Ljava/lang/String;

    return-void
.end method
