.class public Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean$LatLng;
.super Ljava/lang/Object;
.source "FenceDetailBean.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LatLng"
.end annotation


# instance fields
.field private lat:Ljava/lang/String;

.field private lng:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean$LatLng;->lat:Ljava/lang/String;

    .line 26
    iput-object p2, p0, Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean$LatLng;->lng:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getLat()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean$LatLng;->lat:Ljava/lang/String;

    return-object v0
.end method

.method public getLng()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean$LatLng;->lng:Ljava/lang/String;

    return-object v0
.end method

.method public setLat(Ljava/lang/String;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean$LatLng;->lat:Ljava/lang/String;

    return-void
.end method

.method public setLng(Ljava/lang/String;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean$LatLng;->lng:Ljava/lang/String;

    return-void
.end method
