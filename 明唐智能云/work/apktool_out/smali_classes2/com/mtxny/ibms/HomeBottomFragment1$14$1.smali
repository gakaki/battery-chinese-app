.class Lcom/mtxny/ibms/HomeBottomFragment1$14$1;
.super Ljava/lang/Object;
.source "HomeBottomFragment1.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment1$14;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mtxny/ibms/HomeBottomFragment1$14;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment1$14;)V
    .locals 0

    .line 1571
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$14$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$14;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1574
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1$14$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$14;

    iget-object v0, v0, Lcom/mtxny/ibms/HomeBottomFragment1$14;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object v0, v0, Lcom/mtxny/ibms/HomeBottomFragment1;->ll_banner:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1575
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1$14$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$14;

    iget-object v0, v0, Lcom/mtxny/ibms/HomeBottomFragment1$14;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object v0, v0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_banner:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$14$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$14;

    iget-object v1, v1, Lcom/mtxny/ibms/HomeBottomFragment1$14;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object v1, v1, Lcom/mtxny/ibms/HomeBottomFragment1;->bannerText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
