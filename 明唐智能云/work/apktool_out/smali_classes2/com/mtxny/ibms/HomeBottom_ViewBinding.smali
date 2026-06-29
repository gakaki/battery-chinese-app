.class public Lcom/mtxny/ibms/HomeBottom_ViewBinding;
.super Ljava/lang/Object;
.source "HomeBottom_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/mtxny/ibms/HomeBottom;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/HomeBottom;)V
    .locals 1

    .line 19
    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottom;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/mtxny/ibms/HomeBottom_ViewBinding;-><init>(Lcom/mtxny/ibms/HomeBottom;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/mtxny/ibms/HomeBottom;Landroid/view/View;)V
    .locals 3

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottom_ViewBinding;->target:Lcom/mtxny/ibms/HomeBottom;

    .line 26
    const-class v0, Landroid/widget/LinearLayout;

    const v1, 0x7f0901a2

    const-string v2, "field \'llBottom1\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottom;->llBottom1:Landroid/widget/LinearLayout;

    .line 27
    const-class v0, Landroid/widget/LinearLayout;

    const v1, 0x7f0901a3

    const-string v2, "field \'llBottom2\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottom;->llBottom2:Landroid/widget/LinearLayout;

    .line 28
    const-class v0, Landroid/widget/LinearLayout;

    const v1, 0x7f0901a4

    const-string v2, "field \'llBottom3\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottom;->llBottom3:Landroid/widget/LinearLayout;

    .line 29
    const-class v0, Landroid/widget/LinearLayout;

    const v1, 0x7f0901a5

    const-string v2, "field \'llBottom4\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottom;->llBottom4:Landroid/widget/LinearLayout;

    .line 30
    const-class v0, Landroid/widget/LinearLayout;

    const v1, 0x7f0901a6

    const-string v2, "field \'llBottom5\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottom;->llBottom5:Landroid/widget/LinearLayout;

    .line 31
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f090163

    const-string v2, "field \'ivBottom1\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottom;->ivBottom1:Landroid/widget/ImageView;

    .line 32
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f090164

    const-string v2, "field \'ivBottom2\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottom;->ivBottom2:Landroid/widget/ImageView;

    .line 33
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f090165

    const-string v2, "field \'ivBottom3\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottom;->ivBottom3:Landroid/widget/ImageView;

    .line 34
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f090166

    const-string v2, "field \'ivBottom4\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottom;->ivBottom4:Landroid/widget/ImageView;

    .line 35
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f090167

    const-string v2, "field \'ivBottom5\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p1, Lcom/mtxny/ibms/HomeBottom;->ivBottom5:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 41
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom_ViewBinding;->target:Lcom/mtxny/ibms/HomeBottom;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 43
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottom_ViewBinding;->target:Lcom/mtxny/ibms/HomeBottom;

    .line 45
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottom;->llBottom1:Landroid/widget/LinearLayout;

    .line 46
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottom;->llBottom2:Landroid/widget/LinearLayout;

    .line 47
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottom;->llBottom3:Landroid/widget/LinearLayout;

    .line 48
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottom;->llBottom4:Landroid/widget/LinearLayout;

    .line 49
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottom;->llBottom5:Landroid/widget/LinearLayout;

    .line 50
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottom;->ivBottom1:Landroid/widget/ImageView;

    .line 51
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottom;->ivBottom2:Landroid/widget/ImageView;

    .line 52
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottom;->ivBottom3:Landroid/widget/ImageView;

    .line 53
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottom;->ivBottom4:Landroid/widget/ImageView;

    .line 54
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottom;->ivBottom5:Landroid/widget/ImageView;

    return-void

    .line 42
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
