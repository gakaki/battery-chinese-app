.class Lcom/mtxny/ibms/MileageStatistics$2;
.super Ljava/lang/Object;
.source "MileageStatistics.java"

# interfaces
.implements Lcom/mtxny/ibms/datepicker/CustomDatePicker$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/MileageStatistics;->initDatePicker()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/MileageStatistics;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/MileageStatistics;)V
    .locals 0

    .line 113
    iput-object p1, p0, Lcom/mtxny/ibms/MileageStatistics$2;->this$0:Lcom/mtxny/ibms/MileageStatistics;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimeSelected(J)V
    .locals 3

    .line 116
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 117
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 118
    iget-object v1, p0, Lcom/mtxny/ibms/MileageStatistics$2;->this$0:Lcom/mtxny/ibms/MileageStatistics;

    const v2, 0x7f0901b9

    invoke-virtual {v1, v2}, Lcom/mtxny/ibms/MileageStatistics;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-static {v1, v2}, Lcom/mtxny/ibms/MileageStatistics;->access$002(Lcom/mtxny/ibms/MileageStatistics;Landroid/widget/TextView;)Landroid/widget/TextView;

    .line 119
    iget-object v1, p0, Lcom/mtxny/ibms/MileageStatistics$2;->this$0:Lcom/mtxny/ibms/MileageStatistics;

    invoke-static {v1}, Lcom/mtxny/ibms/MileageStatistics;->access$000(Lcom/mtxny/ibms/MileageStatistics;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 120
    iget-object v0, p0, Lcom/mtxny/ibms/MileageStatistics$2;->this$0:Lcom/mtxny/ibms/MileageStatistics;

    invoke-static {v0, p1, p2}, Lcom/mtxny/ibms/MileageStatistics;->access$102(Lcom/mtxny/ibms/MileageStatistics;J)J

    .line 121
    iget-object p1, p0, Lcom/mtxny/ibms/MileageStatistics$2;->this$0:Lcom/mtxny/ibms/MileageStatistics;

    invoke-static {p1}, Lcom/mtxny/ibms/MileageStatistics;->access$200(Lcom/mtxny/ibms/MileageStatistics;)V

    return-void
.end method
