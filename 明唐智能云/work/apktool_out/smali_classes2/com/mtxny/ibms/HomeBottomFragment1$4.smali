.class Lcom/mtxny/ibms/HomeBottomFragment1$4;
.super Ljava/lang/Object;
.source "HomeBottomFragment1.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment1;->onActivityCreated(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment1;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment1;)V
    .locals 0

    .line 420
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$4;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 423
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 424
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$4;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$200(Lcom/mtxny/ibms/HomeBottomFragment1;)J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/16 v4, 0xbb8

    cmp-long p1, v2, v4

    if-lez p1, :cond_0

    .line 425
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$4;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {p1, v0, v1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$202(Lcom/mtxny/ibms/HomeBottomFragment1;J)J

    .line 427
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$4;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$300(Lcom/mtxny/ibms/HomeBottomFragment1;)V

    :cond_0
    return-void
.end method
