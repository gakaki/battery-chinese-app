.class public Lcom/mtxny/ibms/bean/TrajectoryBean;
.super Ljava/lang/Object;
.source "TrajectoryBean.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;,
        Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;
    }
.end annotation


# instance fields
.field private code:Ljava/lang/String;

.field private data:Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;

.field private message:Ljava/lang/String;

.field private result:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCode()Ljava/lang/String;
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/mtxny/ibms/bean/TrajectoryBean;->code:Ljava/lang/String;

    return-object v0
.end method

.method public getData()Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/mtxny/ibms/bean/TrajectoryBean;->data:Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/mtxny/ibms/bean/TrajectoryBean;->message:Ljava/lang/String;

    return-object v0
.end method

.method public getResult()Ljava/lang/String;
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/mtxny/ibms/bean/TrajectoryBean;->result:Ljava/lang/String;

    return-object v0
.end method

.method public setCode(Ljava/lang/String;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/mtxny/ibms/bean/TrajectoryBean;->code:Ljava/lang/String;

    return-void
.end method

.method public setData(Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/mtxny/ibms/bean/TrajectoryBean;->data:Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;

    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/mtxny/ibms/bean/TrajectoryBean;->message:Ljava/lang/String;

    return-void
.end method

.method public setResult(Ljava/lang/String;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/mtxny/ibms/bean/TrajectoryBean;->result:Ljava/lang/String;

    return-void
.end method
