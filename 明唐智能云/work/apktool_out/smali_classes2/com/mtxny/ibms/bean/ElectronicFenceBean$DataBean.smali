.class public Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean;
.super Ljava/lang/Object;
.source "ElectronicFenceBean.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bean/ElectronicFenceBean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DataBean"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;
    }
.end annotation


# instance fields
.field private address:Ljava/lang/Object;

.field private now_user_id:Ljava/lang/String;

.field private rows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAddress()Ljava/lang/Object;
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean;->address:Ljava/lang/Object;

    return-object v0
.end method

.method public getNow_user_id()Ljava/lang/String;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean;->now_user_id:Ljava/lang/String;

    return-object v0
.end method

.method public getRows()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;",
            ">;"
        }
    .end annotation

    .line 106
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean;->rows:Ljava/util/List;

    return-object v0
.end method

.method public setAddress(Ljava/lang/Object;)V
    .locals 0

    .line 102
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean;->address:Ljava/lang/Object;

    return-void
.end method

.method public setNow_user_id(Ljava/lang/String;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean;->now_user_id:Ljava/lang/String;

    return-void
.end method

.method public setRows(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;",
            ">;)V"
        }
    .end annotation

    .line 110
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean;->rows:Ljava/util/List;

    return-void
.end method
