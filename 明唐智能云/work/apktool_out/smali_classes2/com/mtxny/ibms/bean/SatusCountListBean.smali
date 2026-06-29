.class public Lcom/mtxny/ibms/bean/SatusCountListBean;
.super Ljava/lang/Object;
.source "SatusCountListBean.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;
    }
.end annotation


# instance fields
.field private code:Ljava/lang/String;

.field private data:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;",
            ">;"
        }
    .end annotation
.end field

.field private message:Ljava/lang/String;

.field private result:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCode()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/mtxny/ibms/bean/SatusCountListBean;->code:Ljava/lang/String;

    return-object v0
.end method

.method public getData()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;",
            ">;"
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lcom/mtxny/ibms/bean/SatusCountListBean;->data:Ljava/util/List;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/mtxny/ibms/bean/SatusCountListBean;->message:Ljava/lang/String;

    return-object v0
.end method

.method public getResult()Ljava/lang/String;
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/mtxny/ibms/bean/SatusCountListBean;->result:Ljava/lang/String;

    return-object v0
.end method

.method public setCode(Ljava/lang/String;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/mtxny/ibms/bean/SatusCountListBean;->code:Ljava/lang/String;

    return-void
.end method

.method public setData(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;",
            ">;)V"
        }
    .end annotation

    .line 73
    iput-object p1, p0, Lcom/mtxny/ibms/bean/SatusCountListBean;->data:Ljava/util/List;

    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/mtxny/ibms/bean/SatusCountListBean;->message:Ljava/lang/String;

    return-void
.end method

.method public setResult(Ljava/lang/String;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/mtxny/ibms/bean/SatusCountListBean;->result:Ljava/lang/String;

    return-void
.end method
