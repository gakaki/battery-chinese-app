.class Lcom/mtxny/ibms/HomeBottomFragment2$1;
.super Landroidx/drawerlayout/widget/DrawerLayout$SimpleDrawerListener;
.source "HomeBottomFragment2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment2;->onActivityCreated(Landroid/os/Bundle;)V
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

    .line 210
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$1;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-direct {p0}, Landroidx/drawerlayout/widget/DrawerLayout$SimpleDrawerListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDrawerClosed(Landroid/view/View;)V
    .locals 1

    .line 213
    invoke-super {p0, p1}, Landroidx/drawerlayout/widget/DrawerLayout$SimpleDrawerListener;->onDrawerClosed(Landroid/view/View;)V

    const-string p1, ""

    .line 217
    sput-object p1, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchText:Ljava/lang/String;

    .line 218
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$1;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object v0, v0, Lcom/mtxny/ibms/HomeBottomFragment2;->et_nav_search:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 219
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$1;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$000(Lcom/mtxny/ibms/HomeBottomFragment2;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$100(Lcom/mtxny/ibms/HomeBottomFragment2;I)V

    .line 220
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$1;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$000(Lcom/mtxny/ibms/HomeBottomFragment2;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$200(Lcom/mtxny/ibms/HomeBottomFragment2;I)V

    .line 221
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$1;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$300(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 222
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$1;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$002(Lcom/mtxny/ibms/HomeBottomFragment2;I)I

    return-void
.end method
