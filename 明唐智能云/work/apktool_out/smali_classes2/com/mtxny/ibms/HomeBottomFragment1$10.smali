.class Lcom/mtxny/ibms/HomeBottomFragment1$10;
.super Landroid/os/Handler;
.source "HomeBottomFragment1.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/HomeBottomFragment1;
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

    .line 1451
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$10;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 0

    .line 1454
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 1455
    iget p1, p1, Landroid/os/Message;->what:I

    if-eqz p1, :cond_0

    goto :goto_0

    .line 1457
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$10;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$300(Lcom/mtxny/ibms/HomeBottomFragment1;)V

    :goto_0
    return-void
.end method
