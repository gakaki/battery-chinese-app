.class public Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;
.super Ljava/lang/Object;
.source "BlueBaseCommandUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/util/BlueBaseCommandUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ParamSettingItemSet"
.end annotation


# instance fields
.field private batteryNumberSetting:Ljava/lang/String;

.field private batteryTemperatureProtectionValue:Ljava/lang/String;

.field private batteryTemperatureRecoveryValue:Ljava/lang/String;

.field private cargingRecoveryVoltage:Ljava/lang/String;

.field private chargingSwitch:Ljava/lang/String;

.field private chargingprotectionVoltage:Ljava/lang/String;

.field private dischargeRecoveryVoltage:Ljava/lang/String;

.field private dischargeSwitch:Ljava/lang/String;

.field private dischargeprotectionVoltage:Ljava/lang/String;

.field private lowTemperatureProtectionValue:Ljava/lang/String;

.field private lowTemperatureRecoveryValue:Ljava/lang/String;

.field private residualCapacityAlarmValue:Ljava/lang/String;

.field private temperatureProtectionValueOfProtectionPlate:Ljava/lang/String;

.field private temperatureRecoveryValueOfProtectionPlate:Ljava/lang/String;

.field final synthetic this$0:Lcom/mtxny/ibms/util/BlueBaseCommandUtil;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/util/BlueBaseCommandUtil;)V
    .locals 0

    .line 414
    iput-object p1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->this$0:Lcom/mtxny/ibms/util/BlueBaseCommandUtil;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private nullToEmpty(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    return-object p1
.end method


# virtual methods
.method public getBatteryNumberSetting()Ljava/lang/String;
    .locals 1

    .line 512
    iget-object v0, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->batteryNumberSetting:Ljava/lang/String;

    return-object v0
.end method

.method public getBatteryTemperatureProtectionValue()Ljava/lang/String;
    .locals 1

    .line 472
    iget-object v0, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->batteryTemperatureProtectionValue:Ljava/lang/String;

    return-object v0
.end method

.method public getBatteryTemperatureRecoveryValue()Ljava/lang/String;
    .locals 1

    .line 480
    iget-object v0, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->batteryTemperatureRecoveryValue:Ljava/lang/String;

    return-object v0
.end method

.method public getCargingRecoveryVoltage()Ljava/lang/String;
    .locals 1

    .line 448
    iget-object v0, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->cargingRecoveryVoltage:Ljava/lang/String;

    return-object v0
.end method

.method public getChargingSwitch()Ljava/lang/String;
    .locals 1

    .line 488
    iget-object v0, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->chargingSwitch:Ljava/lang/String;

    return-object v0
.end method

.method public getChargingprotectionVoltage()Ljava/lang/String;
    .locals 1

    .line 432
    iget-object v0, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->chargingprotectionVoltage:Ljava/lang/String;

    return-object v0
.end method

.method public getDischargeRecoveryVoltage()Ljava/lang/String;
    .locals 1

    .line 456
    iget-object v0, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->dischargeRecoveryVoltage:Ljava/lang/String;

    return-object v0
.end method

.method public getDischargeSwitch()Ljava/lang/String;
    .locals 1

    .line 496
    iget-object v0, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->dischargeSwitch:Ljava/lang/String;

    return-object v0
.end method

.method public getDischargeprotectionVoltage()Ljava/lang/String;
    .locals 1

    .line 440
    iget-object v0, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->dischargeprotectionVoltage:Ljava/lang/String;

    return-object v0
.end method

.method public getLowTemperatureProtectionValue()Ljava/lang/String;
    .locals 1

    .line 528
    iget-object v0, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->lowTemperatureProtectionValue:Ljava/lang/String;

    return-object v0
.end method

.method public getLowTemperatureRecoveryValue()Ljava/lang/String;
    .locals 1

    .line 536
    iget-object v0, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->lowTemperatureRecoveryValue:Ljava/lang/String;

    return-object v0
.end method

.method public getResidualCapacityAlarmValue()Ljava/lang/String;
    .locals 1

    .line 504
    iget-object v0, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->residualCapacityAlarmValue:Ljava/lang/String;

    return-object v0
.end method

.method public getTemperatureProtectionValueOfProtectionPlate()Ljava/lang/String;
    .locals 1

    .line 464
    iget-object v0, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->temperatureProtectionValueOfProtectionPlate:Ljava/lang/String;

    return-object v0
.end method

.method public getTemperatureRecoveryValueOfProtectionPlate()Ljava/lang/String;
    .locals 1

    .line 520
    iget-object v0, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->temperatureRecoveryValueOfProtectionPlate:Ljava/lang/String;

    return-object v0
.end method

.method public setBatteryNumberSetting(Ljava/lang/String;)V
    .locals 0

    .line 516
    iput-object p1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->batteryNumberSetting:Ljava/lang/String;

    return-void
.end method

.method public setBatteryTemperatureProtectionValue(Ljava/lang/String;)V
    .locals 0

    .line 476
    iput-object p1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->batteryTemperatureProtectionValue:Ljava/lang/String;

    return-void
.end method

.method public setBatteryTemperatureRecoveryValue(Ljava/lang/String;)V
    .locals 0

    .line 484
    iput-object p1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->batteryTemperatureRecoveryValue:Ljava/lang/String;

    return-void
.end method

.method public setCargingRecoveryVoltage(Ljava/lang/String;)V
    .locals 0

    .line 452
    iput-object p1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->cargingRecoveryVoltage:Ljava/lang/String;

    return-void
.end method

.method public setChargingSwitch(Ljava/lang/String;)V
    .locals 0

    .line 492
    iput-object p1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->chargingSwitch:Ljava/lang/String;

    return-void
.end method

.method public setChargingprotectionVoltage(Ljava/lang/String;)V
    .locals 0

    .line 436
    iput-object p1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->chargingprotectionVoltage:Ljava/lang/String;

    return-void
.end method

.method public setDischargeRecoveryVoltage(Ljava/lang/String;)V
    .locals 0

    .line 460
    iput-object p1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->dischargeRecoveryVoltage:Ljava/lang/String;

    return-void
.end method

.method public setDischargeSwitch(Ljava/lang/String;)V
    .locals 0

    .line 500
    iput-object p1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->dischargeSwitch:Ljava/lang/String;

    return-void
.end method

.method public setDischargeprotectionVoltage(Ljava/lang/String;)V
    .locals 0

    .line 444
    iput-object p1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->dischargeprotectionVoltage:Ljava/lang/String;

    return-void
.end method

.method public setLowTemperatureProtectionValue(Ljava/lang/String;)V
    .locals 0

    .line 532
    iput-object p1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->lowTemperatureProtectionValue:Ljava/lang/String;

    return-void
.end method

.method public setLowTemperatureRecoveryValue(Ljava/lang/String;)V
    .locals 0

    .line 540
    iput-object p1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->lowTemperatureRecoveryValue:Ljava/lang/String;

    return-void
.end method

.method public setResidualCapacityAlarmValue(Ljava/lang/String;)V
    .locals 0

    .line 508
    iput-object p1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->residualCapacityAlarmValue:Ljava/lang/String;

    return-void
.end method

.method public setTemperatureProtectionValueOfProtectionPlate(Ljava/lang/String;)V
    .locals 0

    .line 468
    iput-object p1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->temperatureProtectionValueOfProtectionPlate:Ljava/lang/String;

    return-void
.end method

.method public setTemperatureRecoveryValueOfProtectionPlate(Ljava/lang/String;)V
    .locals 0

    .line 524
    iput-object p1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->temperatureRecoveryValueOfProtectionPlate:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 545
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->chargingprotectionVoltage:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->nullToEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->dischargeprotectionVoltage:Ljava/lang/String;

    .line 546
    invoke-direct {p0, v1}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->nullToEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->cargingRecoveryVoltage:Ljava/lang/String;

    .line 547
    invoke-direct {p0, v1}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->nullToEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->dischargeRecoveryVoltage:Ljava/lang/String;

    .line 548
    invoke-direct {p0, v1}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->nullToEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->temperatureProtectionValueOfProtectionPlate:Ljava/lang/String;

    .line 549
    invoke-direct {p0, v1}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->nullToEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->batteryTemperatureProtectionValue:Ljava/lang/String;

    .line 550
    invoke-direct {p0, v1}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->nullToEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->batteryTemperatureRecoveryValue:Ljava/lang/String;

    .line 551
    invoke-direct {p0, v1}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->nullToEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->chargingSwitch:Ljava/lang/String;

    .line 552
    invoke-direct {p0, v1}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->nullToEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->dischargeSwitch:Ljava/lang/String;

    .line 553
    invoke-direct {p0, v1}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->nullToEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->residualCapacityAlarmValue:Ljava/lang/String;

    .line 554
    invoke-direct {p0, v1}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->nullToEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->batteryNumberSetting:Ljava/lang/String;

    .line 555
    invoke-direct {p0, v1}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->nullToEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->temperatureRecoveryValueOfProtectionPlate:Ljava/lang/String;

    .line 556
    invoke-direct {p0, v1}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->nullToEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->lowTemperatureProtectionValue:Ljava/lang/String;

    .line 557
    invoke-direct {p0, v1}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->nullToEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->lowTemperatureRecoveryValue:Ljava/lang/String;

    .line 558
    invoke-direct {p0, v1}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ParamSettingItemSet;->nullToEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
