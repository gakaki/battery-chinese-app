.class public Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean;
.super Ljava/lang/Object;
.source "RepairsInfoBean.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bean/RepairsInfoBean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DataBean"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;
    }
.end annotation


# instance fields
.field private rows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;",
            ">;"
        }
    .end annotation
.end field

.field private total:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getRows()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;",
            ">;"
        }
    .end annotation

    .line 59
    iget-object v0, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean;->rows:Ljava/util/List;

    return-object v0
.end method

.method public getTotal()I
    .locals 1

    .line 51
    iget v0, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean;->total:I

    return v0
.end method

.method public setRows(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;",
            ">;)V"
        }
    .end annotation

    .line 63
    iput-object p1, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean;->rows:Ljava/util/List;

    return-void
.end method

.method public setTotal(I)V
    .locals 0

    .line 55
    iput p1, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean;->total:I

    return-void
.end method
