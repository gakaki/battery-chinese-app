.class public Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;
.super Ljava/lang/Object;
.source "HomeBottomFragment1_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/mtxny/ibms/HomeBottomFragment1;

.field private view7f0901ac:Landroid/view/View;

.field private view7f0901ae:Landroid/view/View;

.field private view7f0901af:Landroid/view/View;

.field private view7f0901b0:Landroid/view/View;

.field private view7f0901b1:Landroid/view/View;

.field private view7f0901b3:Landroid/view/View;

.field private view7f0901b6:Landroid/view/View;

.field private view7f0901b7:Landroid/view/View;

.field private view7f0901b8:Landroid/view/View;

.field private view7f0901ba:Landroid/view/View;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment1;Landroid/view/View;)V
    .locals 3

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->target:Lcom/mtxny/ibms/HomeBottomFragment1;

    .line 44
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090328

    const-string v2, "field \'tvDeviceNo\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottomFragment1;->tvDeviceNo:Landroid/widget/TextView;

    .line 45
    const-class v0, Landroid/widget/LinearLayout;

    const v1, 0x7f0901ab

    const-string v2, "field \'ll_banner\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottomFragment1;->ll_banner:Landroid/widget/LinearLayout;

    .line 46
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090339

    const-string v2, "field \'tv_banner\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_banner:Landroid/widget/TextView;

    .line 47
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f090172

    const-string v2, "field \'iv_banner_close\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottomFragment1;->iv_banner_close:Landroid/widget/ImageView;

    const-string v0, "method \'onViewClick\'"

    const v1, 0x7f0901ac

    .line 48
    invoke-static {p2, v1, v0}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 49
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901ac:Landroid/view/View;

    .line 50
    new-instance v2, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding$1;

    invoke-direct {v2, p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding$1;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;Lcom/mtxny/ibms/HomeBottomFragment1;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0901b3

    .line 56
    invoke-static {p2, v1, v0}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 57
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901b3:Landroid/view/View;

    .line 58
    new-instance v2, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding$2;

    invoke-direct {v2, p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding$2;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;Lcom/mtxny/ibms/HomeBottomFragment1;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0901b6

    .line 64
    invoke-static {p2, v1, v0}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 65
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901b6:Landroid/view/View;

    .line 66
    new-instance v2, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding$3;

    invoke-direct {v2, p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding$3;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;Lcom/mtxny/ibms/HomeBottomFragment1;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0901ba

    .line 72
    invoke-static {p2, v1, v0}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 73
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901ba:Landroid/view/View;

    .line 74
    new-instance v2, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding$4;

    invoke-direct {v2, p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding$4;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;Lcom/mtxny/ibms/HomeBottomFragment1;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0901b1

    .line 80
    invoke-static {p2, v1, v0}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 81
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901b1:Landroid/view/View;

    .line 82
    new-instance v2, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding$5;

    invoke-direct {v2, p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding$5;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;Lcom/mtxny/ibms/HomeBottomFragment1;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0901b7

    .line 88
    invoke-static {p2, v1, v0}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 89
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901b7:Landroid/view/View;

    .line 90
    new-instance v2, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding$6;

    invoke-direct {v2, p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding$6;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;Lcom/mtxny/ibms/HomeBottomFragment1;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0901b8

    .line 96
    invoke-static {p2, v1, v0}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 97
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901b8:Landroid/view/View;

    .line 98
    new-instance v2, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding$7;

    invoke-direct {v2, p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding$7;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;Lcom/mtxny/ibms/HomeBottomFragment1;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0901b0

    .line 104
    invoke-static {p2, v1, v0}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 105
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901b0:Landroid/view/View;

    .line 106
    new-instance v2, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding$8;

    invoke-direct {v2, p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding$8;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;Lcom/mtxny/ibms/HomeBottomFragment1;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0901ae

    .line 112
    invoke-static {p2, v1, v0}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 113
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901ae:Landroid/view/View;

    .line 114
    new-instance v2, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding$9;

    invoke-direct {v2, p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding$9;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;Lcom/mtxny/ibms/HomeBottomFragment1;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0901af

    .line 120
    invoke-static {p2, v1, v0}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object p2

    .line 121
    iput-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901af:Landroid/view/View;

    .line 122
    new-instance v0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding$10;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding$10;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;Lcom/mtxny/ibms/HomeBottomFragment1;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 133
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->target:Lcom/mtxny/ibms/HomeBottomFragment1;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 135
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->target:Lcom/mtxny/ibms/HomeBottomFragment1;

    .line 137
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottomFragment1;->tvDeviceNo:Landroid/widget/TextView;

    .line 138
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottomFragment1;->ll_banner:Landroid/widget/LinearLayout;

    .line 139
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_banner:Landroid/widget/TextView;

    .line 140
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottomFragment1;->iv_banner_close:Landroid/widget/ImageView;

    .line 142
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901ac:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 143
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901ac:Landroid/view/View;

    .line 144
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901b3:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 145
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901b3:Landroid/view/View;

    .line 146
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901b6:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 147
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901b6:Landroid/view/View;

    .line 148
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901ba:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 149
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901ba:Landroid/view/View;

    .line 150
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901b1:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 151
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901b1:Landroid/view/View;

    .line 152
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901b7:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 153
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901b7:Landroid/view/View;

    .line 154
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901b8:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 155
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901b8:Landroid/view/View;

    .line 156
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901b0:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 157
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901b0:Landroid/view/View;

    .line 158
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901ae:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 159
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901ae:Landroid/view/View;

    .line 160
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901af:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 161
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1_ViewBinding;->view7f0901af:Landroid/view/View;

    return-void

    .line 134
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
