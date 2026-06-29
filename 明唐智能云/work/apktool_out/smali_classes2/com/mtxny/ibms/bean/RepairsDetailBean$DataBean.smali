.class public Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;
.super Ljava/lang/Object;
.source "RepairsDetailBean.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bean/RepairsDetailBean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DataBean"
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

.field private report_content_imgs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private report_user:Ljava/lang/String;

.field private report_user_type:Ljava/lang/String;

.field private status_title:Ljava/lang/String;

.field private status_value:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDevice_imei()Ljava/lang/String;
    .locals 1

    .line 110
    iget-object v0, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->device_imei:Ljava/lang/String;

    return-object v0
.end method

.method public getDevice_no()Ljava/lang/String;
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->device_no:Ljava/lang/String;

    return-object v0
.end method

.method public getDevice_title()Ljava/lang/String;
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->device_title:Ljava/lang/String;

    return-object v0
.end method

.method public getDevice_type()I
    .locals 1

    .line 102
    iget v0, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->device_type:I

    return v0
.end method

.method public getDevice_type_title()Ljava/lang/String;
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->device_type_title:Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getRepair_remark()Ljava/lang/String;
    .locals 1

    .line 158
    iget-object v0, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->repair_remark:Ljava/lang/String;

    return-object v0
.end method

.method public getReport_content()Ljava/lang/String;
    .locals 1

    .line 150
    iget-object v0, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->report_content:Ljava/lang/String;

    return-object v0
.end method

.method public getReport_content_imgs()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 62
    iget-object v0, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->report_content_imgs:Ljava/util/List;

    return-object v0
.end method

.method public getReport_user()Ljava/lang/String;
    .locals 1

    .line 142
    iget-object v0, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->report_user:Ljava/lang/String;

    return-object v0
.end method

.method public getReport_user_type()Ljava/lang/String;
    .locals 1

    .line 134
    iget-object v0, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->report_user_type:Ljava/lang/String;

    return-object v0
.end method

.method public getStatus_title()Ljava/lang/String;
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->status_title:Ljava/lang/String;

    return-object v0
.end method

.method public getStatus_value()I
    .locals 1

    .line 126
    iget v0, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->status_value:I

    return v0
.end method

.method public setDevice_imei(Ljava/lang/String;)V
    .locals 0

    .line 114
    iput-object p1, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->device_imei:Ljava/lang/String;

    return-void
.end method

.method public setDevice_no(Ljava/lang/String;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->device_no:Ljava/lang/String;

    return-void
.end method

.method public setDevice_title(Ljava/lang/String;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->device_title:Ljava/lang/String;

    return-void
.end method

.method public setDevice_type(I)V
    .locals 0

    .line 106
    iput p1, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->device_type:I

    return-void
.end method

.method public setDevice_type_title(Ljava/lang/String;)V
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->device_type_title:Ljava/lang/String;

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->id:Ljava/lang/String;

    return-void
.end method

.method public setRepair_remark(Ljava/lang/String;)V
    .locals 0

    .line 162
    iput-object p1, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->repair_remark:Ljava/lang/String;

    return-void
.end method

.method public setReport_content(Ljava/lang/String;)V
    .locals 0

    .line 154
    iput-object p1, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->report_content:Ljava/lang/String;

    return-void
.end method

.method public setReport_content_imgs(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 66
    iput-object p1, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->report_content_imgs:Ljava/util/List;

    return-void
.end method

.method public setReport_user(Ljava/lang/String;)V
    .locals 0

    .line 146
    iput-object p1, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->report_user:Ljava/lang/String;

    return-void
.end method

.method public setReport_user_type(Ljava/lang/String;)V
    .locals 0

    .line 138
    iput-object p1, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->report_user_type:Ljava/lang/String;

    return-void
.end method

.method public setStatus_title(Ljava/lang/String;)V
    .locals 0

    .line 122
    iput-object p1, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->status_title:Ljava/lang/String;

    return-void
.end method

.method public setStatus_value(I)V
    .locals 0

    .line 130
    iput p1, p0, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->status_value:I

    return-void
.end method
