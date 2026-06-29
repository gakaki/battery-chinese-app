.class public Lcom/mtxny/ibms/bean/ScanResultBean;
.super Ljava/lang/Object;
.source "ScanResultBean.java"


# static fields
.field public static final TYPE_ALARM:I = 0x1

.field public static final TYPE_LIST:I = 0x2

.field public static final TYPE_LOGIN:I = 0x4

.field public static final TYPE_SEARCH_LIST:I = 0x3


# instance fields
.field private result:Ljava/lang/String;

.field private type:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getResult()Ljava/lang/String;
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ScanResultBean;->result:Ljava/lang/String;

    return-object v0
.end method

.method public getType()I
    .locals 1

    .line 19
    iget v0, p0, Lcom/mtxny/ibms/bean/ScanResultBean;->type:I

    return v0
.end method

.method public setResult(Ljava/lang/String;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ScanResultBean;->result:Ljava/lang/String;

    return-void
.end method

.method public setType(I)V
    .locals 0

    .line 23
    iput p1, p0, Lcom/mtxny/ibms/bean/ScanResultBean;->type:I

    return-void
.end method
