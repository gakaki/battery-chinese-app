.class public Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem$LatLnt;
.super Ljava/lang/Object;
.source "ElectronicFenceBean.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LatLnt"
.end annotation


# instance fields
.field private lat:Ljava/lang/String;

.field private lng:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getLat()Ljava/lang/String;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem$LatLnt;->lat:Ljava/lang/String;

    return-object v0
.end method

.method public getLng()Ljava/lang/String;
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem$LatLnt;->lng:Ljava/lang/String;

    return-object v0
.end method

.method public setLat(Ljava/lang/String;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem$LatLnt;->lat:Ljava/lang/String;

    return-void
.end method

.method public setLng(Ljava/lang/String;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem$LatLnt;->lng:Ljava/lang/String;

    return-void
.end method
