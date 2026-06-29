.class public Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;
.super Ljava/lang/Object;
.source "LeftMenuBean.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bean/LeftMenuBean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DataBean"
.end annotation


# instance fields
.field private array:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;",
            ">;"
        }
    .end annotation
.end field

.field private id:Ljava/lang/String;

.field private name:Ljava/lang/String;

.field private num:Ljava/lang/String;

.field private type:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getArray()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;",
            ">;"
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->array:Ljava/util/List;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getNum()Ljava/lang/String;
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->num:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->type:Ljava/lang/String;

    return-object v0
.end method

.method public setArray(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;",
            ">;)V"
        }
    .end annotation

    .line 60
    iput-object p1, p0, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->array:Ljava/util/List;

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->id:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->name:Ljava/lang/String;

    return-void
.end method

.method public setNum(Ljava/lang/String;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->num:Ljava/lang/String;

    return-void
.end method

.method public setType(Ljava/lang/String;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->type:Ljava/lang/String;

    return-void
.end method
