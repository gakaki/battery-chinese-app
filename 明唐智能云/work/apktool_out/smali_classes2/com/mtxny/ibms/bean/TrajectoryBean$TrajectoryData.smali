.class public Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;
.super Ljava/lang/Object;
.source "TrajectoryBean.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bean/TrajectoryBean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "TrajectoryData"
.end annotation


# instance fields
.field private data:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;",
            ">;"
        }
    .end annotation
.end field

.field private end_time:Ljava/lang/String;

.field private start_time:Ljava/lang/String;

.field private sumTrade:Ljava/lang/String;

.field private sumTrade1:Ljava/lang/String;

.field final synthetic this$0:Lcom/mtxny/ibms/bean/TrajectoryBean;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/bean/TrajectoryBean;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;->this$0:Lcom/mtxny/ibms/bean/TrajectoryBean;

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
            "Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;",
            ">;"
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;->data:Ljava/util/List;

    return-object v0
.end method

.method public getEnd_time()Ljava/lang/String;
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;->end_time:Ljava/lang/String;

    return-object v0
.end method

.method public getStart_time()Ljava/lang/String;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;->start_time:Ljava/lang/String;

    return-object v0
.end method

.method public getSumTrade()Ljava/lang/String;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;->sumTrade:Ljava/lang/String;

    return-object v0
.end method

.method public getSumTrade1()Ljava/lang/String;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;->sumTrade1:Ljava/lang/String;

    return-object v0
.end method

.method public setData(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;",
            ">;)V"
        }
    .end annotation

    .line 77
    iput-object p1, p0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;->data:Ljava/util/List;

    return-void
.end method
