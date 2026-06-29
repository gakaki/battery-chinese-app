.class public Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;
.super Ljava/lang/Object;
.source "ApplistBeanForList.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bean/ApplistBeanForList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "RowsData"
.end annotation


# instance fields
.field isCheck:Z

.field private manufacturer_id:Ljava/lang/String;

.field private name:Ljava/lang/String;

.field private number:Ljava/lang/String;

.field private operator_id:Ljava/lang/String;

.field private status:Ljava/lang/String;

.field private status_title:Ljava/lang/String;

.field private store_id:Ljava/lang/String;

.field final synthetic this$0:Lcom/mtxny/ibms/bean/ApplistBeanForList;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/bean/ApplistBeanForList;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->this$0:Lcom/mtxny/ibms/bean/ApplistBeanForList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getManufacturer_id()Ljava/lang/String;
    .locals 1

    .line 169
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->manufacturer_id:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 117
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getNumber()Ljava/lang/String;
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->number:Ljava/lang/String;

    return-object v0
.end method

.method public getOperator_id()Ljava/lang/String;
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->operator_id:Ljava/lang/String;

    return-object v0
.end method

.method public getStatus()Ljava/lang/String;
    .locals 1

    .line 143
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->status:Ljava/lang/String;

    return-object v0
.end method

.method public getStatus_title()Ljava/lang/String;
    .locals 1

    .line 156
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->status_title:Ljava/lang/String;

    return-object v0
.end method

.method public getStore_id()Ljava/lang/String;
    .locals 1

    .line 173
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->store_id:Ljava/lang/String;

    return-object v0
.end method

.method public isCheck()Z
    .locals 1

    .line 93
    iget-boolean v0, p0, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->isCheck:Z

    return v0
.end method

.method public setCheck(Z)V
    .locals 0

    .line 97
    iput-boolean p1, p0, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->isCheck:Z

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 121
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->name:Ljava/lang/String;

    return-void
.end method

.method public setNumber(Ljava/lang/String;)V
    .locals 0

    .line 113
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->number:Ljava/lang/String;

    return-void
.end method

.method public setStatus(Ljava/lang/String;)V
    .locals 0

    .line 147
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->status:Ljava/lang/String;

    return-void
.end method

.method public setStatus_title(Ljava/lang/String;)V
    .locals 0

    .line 160
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->status_title:Ljava/lang/String;

    return-void
.end method
