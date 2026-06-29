.class Lcom/mtxny/ibms/HomeBottomFragment2$6;
.super Ljava/lang/Object;
.source "HomeBottomFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment2;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V
    .locals 0

    .line 385
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 388
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object v0, v0, Lcom/mtxny/ibms/HomeBottomFragment2;->text_16_2:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v0

    .line 389
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object v1, v1, Lcom/mtxny/ibms/HomeBottomFragment2;->text_16_2:Landroid/widget/RelativeLayout;

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getRight()I

    move-result v1

    .line 390
    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {v2}, Lcom/mtxny/ibms/HomeBottomFragment2;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/mtxny/ibms/util/CommonUtils;->getScreenWidth(Landroid/content/Context;)I

    move-result v2

    sub-int/2addr v2, v1

    .line 391
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v1, v0, v2}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$600(Lcom/mtxny/ibms/HomeBottomFragment2;II)V

    return-void
.end method
