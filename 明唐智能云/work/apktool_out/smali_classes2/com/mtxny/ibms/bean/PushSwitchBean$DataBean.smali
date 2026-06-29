.class public Lcom/mtxny/ibms/bean/PushSwitchBean$DataBean;
.super Ljava/lang/Object;
.source "PushSwitchBean.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bean/PushSwitchBean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DataBean"
.end annotation


# instance fields
.field private push_switch:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getPush_switch()I
    .locals 1

    .line 18
    iget v0, p0, Lcom/mtxny/ibms/bean/PushSwitchBean$DataBean;->push_switch:I

    return v0
.end method

.method public setPush_switch(I)V
    .locals 0

    .line 22
    iput p1, p0, Lcom/mtxny/ibms/bean/PushSwitchBean$DataBean;->push_switch:I

    return-void
.end method
