.class Lcom/mtxny/ibms/HomeBottomFragment2$7;
.super Ljava/lang/Object;
.source "HomeBottomFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 397
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$7;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 400
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$7;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/mtxny/ibms/zxingnew/ScanActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 401
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "type"

    const-string v2, "list"

    .line 402
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 403
    invoke-virtual {p1, v0}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 404
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$7;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
