.class public Lcom/mtxny/ibms/bean/MileageBean$MileageDataData;
.super Ljava/lang/Object;
.source "MileageBean.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bean/MileageBean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MileageDataData"
.end annotation


# instance fields
.field private day:Ljava/lang/String;

.field private endMileage:Ljava/lang/String;

.field private startMileage:Ljava/lang/String;

.field final synthetic this$0:Lcom/mtxny/ibms/bean/MileageBean;

.field private todayMileage:F


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/bean/MileageBean;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/mtxny/ibms/bean/MileageBean$MileageDataData;->this$0:Lcom/mtxny/ibms/bean/MileageBean;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDay()Ljava/lang/String;
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/mtxny/ibms/bean/MileageBean$MileageDataData;->day:Ljava/lang/String;

    return-object v0
.end method

.method public getEndMileage()Ljava/lang/String;
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/mtxny/ibms/bean/MileageBean$MileageDataData;->endMileage:Ljava/lang/String;

    return-object v0
.end method

.method public getStartMileage()Ljava/lang/String;
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/mtxny/ibms/bean/MileageBean$MileageDataData;->startMileage:Ljava/lang/String;

    return-object v0
.end method

.method public getTodayMileage()F
    .locals 1

    .line 76
    iget v0, p0, Lcom/mtxny/ibms/bean/MileageBean$MileageDataData;->todayMileage:F

    return v0
.end method

.method public setDay(Ljava/lang/String;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/mtxny/ibms/bean/MileageBean$MileageDataData;->day:Ljava/lang/String;

    return-void
.end method

.method public setEndMileage(Ljava/lang/String;)V
    .locals 0

    .line 88
    iput-object p1, p0, Lcom/mtxny/ibms/bean/MileageBean$MileageDataData;->endMileage:Ljava/lang/String;

    return-void
.end method

.method public setStartMileage(Ljava/lang/String;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lcom/mtxny/ibms/bean/MileageBean$MileageDataData;->startMileage:Ljava/lang/String;

    return-void
.end method

.method public setTodayMileage(F)V
    .locals 0

    .line 80
    iput p1, p0, Lcom/mtxny/ibms/bean/MileageBean$MileageDataData;->todayMileage:F

    return-void
.end method
