.class public Lcom/mtxny/ibms/HomeBottomFragment2_ViewBinding;
.super Ljava/lang/Object;
.source "HomeBottomFragment2_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/mtxny/ibms/HomeBottomFragment2;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment2;Landroid/view/View;)V
    .locals 3

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2_ViewBinding;->target:Lcom/mtxny/ibms/HomeBottomFragment2;

    .line 28
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f0902c4

    const-string v2, "field \'tvLeftTitle\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->tvLeftTitle:Landroid/widget/TextView;

    .line 29
    const-class v0, Landroidx/recyclerview/widget/RecyclerView;

    const v1, 0x7f090309

    const-string v2, "field \'titleRV\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->titleRV:Landroidx/recyclerview/widget/RecyclerView;

    .line 30
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f090107

    const-string v2, "field \'etSearch\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->etSearch:Landroid/widget/EditText;

    .line 31
    const-class v0, Landroid/view/ViewGroup;

    const v1, 0x7f09023a

    const-string v2, "field \'rootTreeView\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->rootTreeView:Landroid/view/ViewGroup;

    .line 32
    const-class v0, Lcom/mtxny/ibms/widget/DispatchLinearLayout;

    const v1, 0x7f0901c5

    const-string v2, "field \'mainRoot\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/widget/DispatchLinearLayout;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->mainRoot:Lcom/mtxny/ibms/widget/DispatchLinearLayout;

    .line 33
    const-class v0, Lcom/google/android/material/navigation/NavigationView;

    const v1, 0x7f0901db

    const-string v2, "field \'nav_view\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/navigation/NavigationView;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->nav_view:Lcom/google/android/material/navigation/NavigationView;

    .line 34
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f09010b

    const-string v2, "field \'et_nav_search\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->et_nav_search:Landroid/widget/EditText;

    .line 35
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f09017e

    const-string v2, "field \'iv_nav_del\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->iv_nav_del:Landroid/widget/ImageView;

    .line 36
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f090180

    const-string v2, "field \'iv_nav_search\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->iv_nav_search:Landroid/widget/ImageView;

    .line 37
    const-class v0, Landroid/widget/Button;

    const v1, 0x7f0900b8

    const-string v2, "field \'btn_fab\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->btn_fab:Landroid/widget/Button;

    .line 38
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f09016d

    const-string v2, "field \'ivListMore\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->ivListMore:Landroid/widget/ImageView;

    .line 39
    const-class v0, Landroid/widget/RelativeLayout;

    const v1, 0x7f0902c5

    const-string v2, "field \'text_16_2\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->text_16_2:Landroid/widget/RelativeLayout;

    .line 40
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f09017f

    const-string v2, "field \'iv_nav_refresh\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->iv_nav_refresh:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 46
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2_ViewBinding;->target:Lcom/mtxny/ibms/HomeBottomFragment2;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 48
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2_ViewBinding;->target:Lcom/mtxny/ibms/HomeBottomFragment2;

    .line 50
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottomFragment2;->tvLeftTitle:Landroid/widget/TextView;

    .line 51
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottomFragment2;->titleRV:Landroidx/recyclerview/widget/RecyclerView;

    .line 52
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottomFragment2;->etSearch:Landroid/widget/EditText;

    .line 53
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottomFragment2;->rootTreeView:Landroid/view/ViewGroup;

    .line 54
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottomFragment2;->mainRoot:Lcom/mtxny/ibms/widget/DispatchLinearLayout;

    .line 55
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottomFragment2;->nav_view:Lcom/google/android/material/navigation/NavigationView;

    .line 56
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottomFragment2;->et_nav_search:Landroid/widget/EditText;

    .line 57
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottomFragment2;->iv_nav_del:Landroid/widget/ImageView;

    .line 58
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottomFragment2;->iv_nav_search:Landroid/widget/ImageView;

    .line 59
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottomFragment2;->btn_fab:Landroid/widget/Button;

    .line 60
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottomFragment2;->ivListMore:Landroid/widget/ImageView;

    .line 61
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottomFragment2;->text_16_2:Landroid/widget/RelativeLayout;

    .line 62
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottomFragment2;->iv_nav_refresh:Landroid/widget/ImageView;

    return-void

    .line 47
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
