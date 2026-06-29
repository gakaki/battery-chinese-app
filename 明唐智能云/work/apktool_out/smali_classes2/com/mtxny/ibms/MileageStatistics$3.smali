.class Lcom/mtxny/ibms/MileageStatistics$3;
.super Ljava/lang/Object;
.source "MileageStatistics.java"

# interfaces
.implements Lcom/mtxny/ibms/datepicker/CustomDatePicker$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/MileageStatistics;->initTimerPicker()V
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

    .line 141
    iput-object p1, p0, Lcom/mtxny/ibms/MileageStatistics$3;->this$0:Lcom/mtxny/ibms/MileageStatistics;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimeSelected(J)V
    .locals 2

    .line 144
    iget-object v0, p0, Lcom/mtxny/ibms/MileageStatistics$3;->this$0:Lcom/mtxny/ibms/MileageStatistics;

    const v1, 0x7f0901b9

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/MileageStatistics;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-static {v0, v1}, Lcom/mtxny/ibms/MileageStatistics;->access$002(Lcom/mtxny/ibms/MileageStatistics;Landroid/widget/TextView;)Landroid/widget/TextView;

    .line 145
    iget-object v0, p0, Lcom/mtxny/ibms/MileageStatistics$3;->this$0:Lcom/mtxny/ibms/MileageStatistics;

    invoke-static {v0}, Lcom/mtxny/ibms/MileageStatistics;->access$000(Lcom/mtxny/ibms/MileageStatistics;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p1, p2, v1}, Lcom/mtxny/ibms/datepicker/DateFormatUtils;->long2Str(JZ)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
