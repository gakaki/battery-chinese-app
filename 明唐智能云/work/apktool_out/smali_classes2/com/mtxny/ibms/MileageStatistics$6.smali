.class Lcom/mtxny/ibms/MileageStatistics$6;
.super Ljava/lang/Object;
.source "MileageStatistics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/MileageStatistics;->initEntriesAndLabelData(Lcom/mtxny/ibms/bean/MileageBean;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/MileageStatistics;

.field final synthetic val$mileageBean:Lcom/mtxny/ibms/bean/MileageBean;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/MileageStatistics;Lcom/mtxny/ibms/bean/MileageBean;)V
    .locals 0

    .line 237
    iput-object p1, p0, Lcom/mtxny/ibms/MileageStatistics$6;->this$0:Lcom/mtxny/ibms/MileageStatistics;

    iput-object p2, p0, Lcom/mtxny/ibms/MileageStatistics$6;->val$mileageBean:Lcom/mtxny/ibms/bean/MileageBean;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 240
    iget-object v0, p0, Lcom/mtxny/ibms/MileageStatistics$6;->this$0:Lcom/mtxny/ibms/MileageStatistics;

    iget-object v0, v0, Lcom/mtxny/ibms/MileageStatistics;->totalTextView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mtxny/ibms/MileageStatistics$6;->val$mileageBean:Lcom/mtxny/ibms/bean/MileageBean;

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/MileageBean;->getData()Lcom/mtxny/ibms/bean/MileageBean$MileageData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/MileageBean$MileageData;->getTotal()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
