.class Lcom/mtxny/ibms/HomeBottomFragment1$9$1$1;
.super Ljava/lang/Object;
.source "HomeBottomFragment1.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->onResponse(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/mtxny/ibms/HomeBottomFragment1$9$1;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment1$9$1;)V
    .locals 0

    .line 1389
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1$1;->this$2:Lcom/mtxny/ibms/HomeBottomFragment1$9$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1392
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1$1;->this$2:Lcom/mtxny/ibms/HomeBottomFragment1$9$1;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1$9;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$1200(Lcom/mtxny/ibms/HomeBottomFragment1;)Lcom/mtxny/ibms/widget/IosDialog;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1393
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1$1;->this$2:Lcom/mtxny/ibms/HomeBottomFragment1$9$1;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1$9;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$1200(Lcom/mtxny/ibms/HomeBottomFragment1;)Lcom/mtxny/ibms/widget/IosDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/widget/IosDialog;->dismiss()V

    .line 1394
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1$1;->this$2:Lcom/mtxny/ibms/HomeBottomFragment1$9$1;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1$9;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$1202(Lcom/mtxny/ibms/HomeBottomFragment1;Lcom/mtxny/ibms/widget/IosDialog;)Lcom/mtxny/ibms/widget/IosDialog;

    :cond_0
    return-void
.end method
