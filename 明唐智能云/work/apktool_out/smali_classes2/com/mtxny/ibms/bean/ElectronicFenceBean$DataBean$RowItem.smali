.class public Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;
.super Ljava/lang/Object;
.source "ElectronicFenceBean.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RowItem"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem$LatLnt;
    }
.end annotation


# instance fields
.field private coordinate_set:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem$LatLnt;",
            ">;"
        }
    .end annotation
.end field

.field private id:Ljava/lang/String;

.field private isapp:I

.field private number:Ljava/lang/String;

.field private user_id:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCoordinate_set()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem$LatLnt;",
            ">;"
        }
    .end annotation

    .line 81
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;->coordinate_set:Ljava/util/List;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getIsapp()I
    .locals 1

    .line 49
    iget v0, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;->isapp:I

    return v0
.end method

.method public getNumber()Ljava/lang/String;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;->number:Ljava/lang/String;

    return-object v0
.end method

.method public getUser_id()Ljava/lang/String;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;->user_id:Ljava/lang/String;

    return-object v0
.end method

.method public setCoordinate_set(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem$LatLnt;",
            ">;)V"
        }
    .end annotation

    .line 85
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;->coordinate_set:Ljava/util/List;

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;->id:Ljava/lang/String;

    return-void
.end method

.method public setIsapp(I)V
    .locals 0

    .line 53
    iput p1, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;->isapp:I

    return-void
.end method

.method public setNumber(Ljava/lang/String;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;->number:Ljava/lang/String;

    return-void
.end method

.method public setUser_id(Ljava/lang/String;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;->user_id:Ljava/lang/String;

    return-void
.end method
