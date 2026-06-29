.class public Lcom/mtxny/ibms/bean/MileageBean$MileageData;
.super Ljava/lang/Object;
.source "MileageBean.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bean/MileageBean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MileageData"
.end annotation


# instance fields
.field private data:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/MileageBean$MileageDataData;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/mtxny/ibms/bean/MileageBean;

.field private total:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/bean/MileageBean;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/mtxny/ibms/bean/MileageBean$MileageData;->this$0:Lcom/mtxny/ibms/bean/MileageBean;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getData()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/MileageBean$MileageDataData;",
            ">;"
        }
    .end annotation

    .line 61
    iget-object v0, p0, Lcom/mtxny/ibms/bean/MileageBean$MileageData;->data:Ljava/util/List;

    return-object v0
.end method

.method public getTotal()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/mtxny/ibms/bean/MileageBean$MileageData;->total:Ljava/lang/String;

    return-object v0
.end method

.method public setData(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/MileageBean$MileageDataData;",
            ">;)V"
        }
    .end annotation

    .line 65
    iput-object p1, p0, Lcom/mtxny/ibms/bean/MileageBean$MileageData;->data:Ljava/util/List;

    return-void
.end method

.method public setTotal(Ljava/lang/String;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/mtxny/ibms/bean/MileageBean$MileageData;->total:Ljava/lang/String;

    return-void
.end method
