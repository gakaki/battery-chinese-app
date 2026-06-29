.class public Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;
.super Ljava/lang/Object;
.source "SatusCountListBean.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bean/SatusCountListBean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DataBean"
.end annotation


# instance fields
.field private count:Ljava/lang/String;

.field private title:Ljava/lang/String;

.field private value:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()Ljava/lang/String;
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;->count:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()Ljava/lang/String;
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;->value:Ljava/lang/String;

    return-object v0
.end method

.method public setCount(Ljava/lang/String;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;->count:Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;->title:Ljava/lang/String;

    return-void
.end method

.method public setValue(Ljava/lang/String;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;->value:Ljava/lang/String;

    return-void
.end method
