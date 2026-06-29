.class Lcom/mtxny/ibms/HomeBottomFragment2$8;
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

    .line 409
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$8;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 412
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$8;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->etSearch:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, " "

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/mtxny/ibms/HomeBottomFragment2;->searchText:Ljava/lang/String;

    .line 415
    sget-object p1, Lcom/mtxny/ibms/HomeBottomFragment2;->searchText:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/mtxny/ibms/HomeBottomFragment2;->searchText:Ljava/lang/String;

    .line 416
    sget-object p1, Lcom/mtxny/ibms/HomeBottomFragment2;->searchText:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_2

    .line 417
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$8;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$700(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/ArrayList;

    move-result-object p1

    sget-object v0, Lcom/mtxny/ibms/HomeBottomFragment2;->searchText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 418
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$8;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$700(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/ArrayList;

    move-result-object p1

    sget-object v2, Lcom/mtxny/ibms/HomeBottomFragment2;->searchText:Ljava/lang/String;

    invoke-virtual {p1, v0, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 419
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$8;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$700(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/16 v0, 0xa

    if-le p1, v0, :cond_1

    .line 420
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$8;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$700(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/ArrayList;

    move-result-object p1

    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$8;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$700(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_0

    .line 423
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$8;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$700(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/ArrayList;

    move-result-object p1

    sget-object v2, Lcom/mtxny/ibms/HomeBottomFragment2;->searchText:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 424
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$8;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$700(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/ArrayList;

    move-result-object p1

    sget-object v2, Lcom/mtxny/ibms/HomeBottomFragment2;->searchText:Ljava/lang/String;

    invoke-virtual {p1, v0, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 426
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$8;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$700(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "\\[|\\]"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "str_search_list"

    invoke-static {v0, p1}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitString(Ljava/lang/String;Ljava/lang/String;)V

    .line 428
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$8;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v2, Lcom/mtxny/ibms/ListSearchActivity;

    invoke-direct {p1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 429
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 430
    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$8;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v2}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$800(Lcom/mtxny/ibms/HomeBottomFragment2;)I

    move-result v2

    const-string v3, "statu"

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 431
    sget-object v2, Lcom/mtxny/ibms/HomeBottomFragment2;->searchText:Ljava/lang/String;

    const-string v3, "search_string"

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 432
    invoke-virtual {p1, v0}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 433
    sput-object v1, Lcom/mtxny/ibms/HomeBottomFragment2;->searchText:Ljava/lang/String;

    .line 434
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$8;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object v0, v0, Lcom/mtxny/ibms/HomeBottomFragment2;->etSearch:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 435
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$8;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    .line 437
    :cond_2
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$8;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    const v0, 0x7f0f02d5

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    :goto_1
    return-void
.end method
