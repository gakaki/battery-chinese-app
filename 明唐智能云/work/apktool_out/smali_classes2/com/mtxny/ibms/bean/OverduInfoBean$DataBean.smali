.class public Lcom/mtxny/ibms/bean/OverduInfoBean$DataBean;
.super Ljava/lang/Object;
.source "OverduInfoBean.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bean/OverduInfoBean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DataBean"
.end annotation


# instance fields
.field private over:Ljava/lang/String;

.field private popFlag:Ljava/lang/String;

.field private total:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getOver()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/mtxny/ibms/bean/OverduInfoBean$DataBean;->over:Ljava/lang/String;

    return-object v0
.end method

.method public getPopFlag()Ljava/lang/String;
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/mtxny/ibms/bean/OverduInfoBean$DataBean;->popFlag:Ljava/lang/String;

    return-object v0
.end method

.method public getTotal()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/mtxny/ibms/bean/OverduInfoBean$DataBean;->total:Ljava/lang/String;

    return-object v0
.end method
