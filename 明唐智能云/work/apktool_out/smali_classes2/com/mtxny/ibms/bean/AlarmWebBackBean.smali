.class public Lcom/mtxny/ibms/bean/AlarmWebBackBean;
.super Ljava/lang/Object;
.source "AlarmWebBackBean.java"


# instance fields
.field private isBack:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isBack()Z
    .locals 1

    .line 10
    iget-boolean v0, p0, Lcom/mtxny/ibms/bean/AlarmWebBackBean;->isBack:Z

    return v0
.end method

.method public setBack(Z)V
    .locals 0

    .line 14
    iput-boolean p1, p0, Lcom/mtxny/ibms/bean/AlarmWebBackBean;->isBack:Z

    return-void
.end method
