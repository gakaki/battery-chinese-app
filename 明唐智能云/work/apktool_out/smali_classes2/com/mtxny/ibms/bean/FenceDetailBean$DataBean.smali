.class public Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean;
.super Ljava/lang/Object;
.source "FenceDetailBean.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bean/FenceDetailBean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DataBean"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean$LatLng;
    }
.end annotation


# instance fields
.field private address:Ljava/lang/Object;

.field private coordinate_set:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean$LatLng;",
            ">;"
        }
    .end annotation
.end field

.field private number:Ljava/lang/String;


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

    .line 55
    iget-object v0, p0, Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean;->address:Ljava/lang/Object;

    return-object v0
.end method

.method public getCoordinate_set()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean$LatLng;",
            ">;"
        }
    .end annotation

    .line 63
    iget-object v0, p0, Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean;->coordinate_set:Ljava/util/List;

    return-object v0
.end method

.method public getNumber()Ljava/lang/String;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean;->number:Ljava/lang/String;

    return-object v0
.end method

.method public setAddress(Ljava/lang/Object;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean;->address:Ljava/lang/Object;

    return-void
.end method

.method public setCoordinate_set(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean$LatLng;",
            ">;)V"
        }
    .end annotation

    .line 67
    iput-object p1, p0, Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean;->coordinate_set:Ljava/util/List;

    return-void
.end method

.method public setNumber(Ljava/lang/String;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean;->number:Ljava/lang/String;

    return-void
.end method
