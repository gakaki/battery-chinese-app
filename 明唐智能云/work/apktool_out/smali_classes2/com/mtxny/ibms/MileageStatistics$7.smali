.class Lcom/mtxny/ibms/MileageStatistics$7;
.super Ljava/lang/Object;
.source "MileageStatistics.java"

# interfaces
.implements Lcom/github/mikephil/charting/formatter/ValueFormatter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/MileageStatistics;->show()V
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

    .line 252
    iput-object p1, p0, Lcom/mtxny/ibms/MileageStatistics$7;->this$0:Lcom/mtxny/ibms/MileageStatistics;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getFormattedValue(FLcom/github/mikephil/charting/data/Entry;ILcom/github/mikephil/charting/utils/ViewPortHandler;)Ljava/lang/String;
    .locals 0

    .line 255
    invoke-static {p1}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
