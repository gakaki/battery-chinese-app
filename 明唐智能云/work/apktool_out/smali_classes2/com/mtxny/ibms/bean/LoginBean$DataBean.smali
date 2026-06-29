.class public Lcom/mtxny/ibms/bean/LoginBean$DataBean;
.super Ljava/lang/Object;
.source "LoginBean.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bean/LoginBean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DataBean"
.end annotation


# instance fields
.field private company_id:I

.field private login_identity:I

.field private phone:Ljava/lang/String;

.field private sid:Ljava/lang/String;

.field private userkey:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCompany_id()I
    .locals 1

    .line 45
    iget v0, p0, Lcom/mtxny/ibms/bean/LoginBean$DataBean;->company_id:I

    return v0
.end method

.method public getLogin_identity()I
    .locals 1

    .line 37
    iget v0, p0, Lcom/mtxny/ibms/bean/LoginBean$DataBean;->login_identity:I

    return v0
.end method

.method public getPhone()Ljava/lang/String;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/mtxny/ibms/bean/LoginBean$DataBean;->phone:Ljava/lang/String;

    return-object v0
.end method

.method public getSid()Ljava/lang/String;
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/mtxny/ibms/bean/LoginBean$DataBean;->sid:Ljava/lang/String;

    return-object v0
.end method

.method public getUserkey()Ljava/lang/String;
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/mtxny/ibms/bean/LoginBean$DataBean;->userkey:Ljava/lang/String;

    return-object v0
.end method

.method public setLogin_identity(I)V
    .locals 0

    .line 41
    iput p1, p0, Lcom/mtxny/ibms/bean/LoginBean$DataBean;->login_identity:I

    return-void
.end method

.method public setPhone(Ljava/lang/String;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/mtxny/ibms/bean/LoginBean$DataBean;->phone:Ljava/lang/String;

    return-void
.end method

.method public setSid(Ljava/lang/String;)V
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mtxny/ibms/bean/LoginBean$DataBean;->sid:Ljava/lang/String;

    return-void
.end method

.method public setUserkey(Ljava/lang/String;)V
    .locals 0

    .line 33
    iput-object p1, p0, Lcom/mtxny/ibms/bean/LoginBean$DataBean;->userkey:Ljava/lang/String;

    return-void
.end method
