.class public Lcom/mtxny/ibms/bean/ListCountBean$DataBean;
.super Ljava/lang/Object;
.source "ListCountBean.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bean/ListCountBean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DataBean"
.end annotation


# instance fields
.field private all:Ljava/lang/String;

.field private expire:Ljava/lang/String;

.field private initail:Ljava/lang/String;

.field private offline:Ljava/lang/String;

.field private online:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAll()Ljava/lang/String;
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ListCountBean$DataBean;->all:Ljava/lang/String;

    return-object v0
.end method

.method public getExpire()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ListCountBean$DataBean;->expire:Ljava/lang/String;

    return-object v0
.end method

.method public getInitail()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ListCountBean$DataBean;->initail:Ljava/lang/String;

    return-object v0
.end method

.method public getOffline()Ljava/lang/String;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ListCountBean$DataBean;->offline:Ljava/lang/String;

    return-object v0
.end method

.method public getOnline()Ljava/lang/String;
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ListCountBean$DataBean;->online:Ljava/lang/String;

    return-object v0
.end method

.method public setAll(Ljava/lang/String;)V
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ListCountBean$DataBean;->all:Ljava/lang/String;

    return-void
.end method

.method public setExpire(Ljava/lang/String;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ListCountBean$DataBean;->expire:Ljava/lang/String;

    return-void
.end method

.method public setInitail(Ljava/lang/String;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ListCountBean$DataBean;->initail:Ljava/lang/String;

    return-void
.end method

.method public setOffline(Ljava/lang/String;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ListCountBean$DataBean;->offline:Ljava/lang/String;

    return-void
.end method

.method public setOnline(Ljava/lang/String;)V
    .locals 0

    .line 33
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ListCountBean$DataBean;->online:Ljava/lang/String;

    return-void
.end method
