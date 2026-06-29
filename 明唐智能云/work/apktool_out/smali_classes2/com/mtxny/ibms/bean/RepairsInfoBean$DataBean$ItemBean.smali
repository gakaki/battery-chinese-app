.class public Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;
.super Ljava/lang/Object;
.source "RepairsInfoBean.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ItemBean"
.end annotation


# instance fields
.field private device_imei:Ljava/lang/String;

.field private device_no:Ljava/lang/String;

.field private device_title:Ljava/lang/String;

.field private device_type:I

.field private device_type_title:Ljava/lang/String;

.field private id:Ljava/lang/String;

.field private repair_remark:Ljava/lang/String;

.field private report_content:Ljava/lang/String;

.field private report_user:Ljava/lang/String;

.field private report_user_type:Ljava/lang/String;

.field private status_title:Ljava/lang/String;

.field private status_value:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDevice_imei()Ljava/lang/String;
    .locals 1

    .line 121
    iget-object v0, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;->device_imei:Ljava/lang/String;

    return-object v0
.end method

.method public getDevice_no()Ljava/lang/String;
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;->device_no:Ljava/lang/String;

    return-object v0
.end method

.method public getDevice_title()Ljava/lang/String;
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;->device_title:Ljava/lang/String;

    return-object v0
.end method

.method public getDevice_type()I
    .locals 1

    .line 113
    iget v0, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;->device_type:I

    return v0
.end method

.method public getDevice_type_title()Ljava/lang/String;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;->device_type_title:Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getRepair_remark()Ljava/lang/String;
    .locals 1

    .line 169
    iget-object v0, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;->repair_remark:Ljava/lang/String;

    return-object v0
.end method

.method public getReport_content()Ljava/lang/String;
    .locals 1

    .line 161
    iget-object v0, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;->report_content:Ljava/lang/String;

    return-object v0
.end method

.method public getReport_user()Ljava/lang/String;
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;->report_user:Ljava/lang/String;

    return-object v0
.end method

.method public getReport_user_type()Ljava/lang/String;
    .locals 1

    .line 145
    iget-object v0, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;->report_user_type:Ljava/lang/String;

    return-object v0
.end method

.method public getStatus_title()Ljava/lang/String;
    .locals 1

    .line 129
    iget-object v0, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;->status_title:Ljava/lang/String;

    return-object v0
.end method

.method public getStatus_value()I
    .locals 1

    .line 137
    iget v0, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;->status_value:I

    return v0
.end method

.method public setDevice_imei(Ljava/lang/String;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;->device_imei:Ljava/lang/String;

    return-void
.end method

.method public setDevice_no(Ljava/lang/String;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;->device_no:Ljava/lang/String;

    return-void
.end method

.method public setDevice_title(Ljava/lang/String;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;->device_title:Ljava/lang/String;

    return-void
.end method

.method public setDevice_type(I)V
    .locals 0

    .line 117
    iput p1, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;->device_type:I

    return-void
.end method

.method public setDevice_type_title(Ljava/lang/String;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;->device_type_title:Ljava/lang/String;

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;->id:Ljava/lang/String;

    return-void
.end method

.method public setRepair_remark(Ljava/lang/String;)V
    .locals 0

    .line 173
    iput-object p1, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;->repair_remark:Ljava/lang/String;

    return-void
.end method

.method public setReport_content(Ljava/lang/String;)V
    .locals 0

    .line 165
    iput-object p1, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;->report_content:Ljava/lang/String;

    return-void
.end method

.method public setReport_user(Ljava/lang/String;)V
    .locals 0

    .line 157
    iput-object p1, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;->report_user:Ljava/lang/String;

    return-void
.end method

.method public setReport_user_type(Ljava/lang/String;)V
    .locals 0

    .line 149
    iput-object p1, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;->report_user_type:Ljava/lang/String;

    return-void
.end method

.method public setStatus_title(Ljava/lang/String;)V
    .locals 0

    .line 133
    iput-object p1, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;->status_title:Ljava/lang/String;

    return-void
.end method

.method public setStatus_value(I)V
    .locals 0

    .line 141
    iput p1, p0, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;->status_value:I

    return-void
.end method
