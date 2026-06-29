.class public Lcom/mtxny/ibms/bean/DeviceInfoEvent;
.super Ljava/lang/Object;
.source "DeviceInfoEvent.java"


# static fields
.field public static final TYPE_NORMAL:I = 0x1

.field public static final TYPE_SEARCH_LIST:I = 0x2


# instance fields
.field private data:Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;

.field private type:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 12
    iput v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoEvent;->type:I

    return-void
.end method


# virtual methods
.method public getData()Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;
    .locals 1

    .line 15
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoEvent;->data:Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;

    return-object v0
.end method

.method public getType()I
    .locals 1

    .line 27
    iget v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoEvent;->type:I

    return v0
.end method

.method public setData(Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;)V
    .locals 0

    .line 19
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoEvent;->data:Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;

    return-void
.end method

.method public setType(I)V
    .locals 0

    .line 23
    iput p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoEvent;->type:I

    return-void
.end method
