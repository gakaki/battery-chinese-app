.class public Lcom/mtxny/ibms/bean/VersionBean$DataBean;
.super Ljava/lang/Object;
.source "VersionBean.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bean/VersionBean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DataBean"
.end annotation


# instance fields
.field private android:Ljava/lang/String;

.field private id:Ljava/lang/String;

.field private ios:Ljava/lang/String;

.field private isdel:Ljava/lang/String;

.field private note:Ljava/lang/String;

.field private version:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAndroid()Ljava/lang/String;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/mtxny/ibms/bean/VersionBean$DataBean;->android:Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/mtxny/ibms/bean/VersionBean$DataBean;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getIos()Ljava/lang/String;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/mtxny/ibms/bean/VersionBean$DataBean;->ios:Ljava/lang/String;

    return-object v0
.end method

.method public getIsdel()Ljava/lang/String;
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/mtxny/ibms/bean/VersionBean$DataBean;->isdel:Ljava/lang/String;

    return-object v0
.end method

.method public getNote()Ljava/lang/String;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/mtxny/ibms/bean/VersionBean$DataBean;->note:Ljava/lang/String;

    return-object v0
.end method

.method public getVersion()Ljava/lang/String;
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/mtxny/ibms/bean/VersionBean$DataBean;->version:Ljava/lang/String;

    return-object v0
.end method

.method public setAndroid(Ljava/lang/String;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/mtxny/ibms/bean/VersionBean$DataBean;->android:Ljava/lang/String;

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/mtxny/ibms/bean/VersionBean$DataBean;->id:Ljava/lang/String;

    return-void
.end method

.method public setIos(Ljava/lang/String;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/mtxny/ibms/bean/VersionBean$DataBean;->ios:Ljava/lang/String;

    return-void
.end method

.method public setIsdel(Ljava/lang/String;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/mtxny/ibms/bean/VersionBean$DataBean;->isdel:Ljava/lang/String;

    return-void
.end method

.method public setNote(Ljava/lang/String;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/mtxny/ibms/bean/VersionBean$DataBean;->note:Ljava/lang/String;

    return-void
.end method

.method public setVersion(Ljava/lang/String;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/mtxny/ibms/bean/VersionBean$DataBean;->version:Ljava/lang/String;

    return-void
.end method
