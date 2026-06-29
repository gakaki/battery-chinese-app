.class public Lcom/mtxny/ibms/Trajectory_ViewBinding;
.super Ljava/lang/Object;
.source "Trajectory_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/mtxny/ibms/Trajectory;

.field private view7f0900bc:Landroid/view/View;

.field private view7f0900bd:Landroid/view/View;

.field private view7f0900be:Landroid/view/View;

.field private view7f0900bf:Landroid/view/View;

.field private view7f09013e:Landroid/view/View;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/Trajectory;)V
    .locals 1

    .line 31
    invoke-virtual {p1}, Lcom/mtxny/ibms/Trajectory;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/mtxny/ibms/Trajectory_ViewBinding;-><init>(Lcom/mtxny/ibms/Trajectory;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/mtxny/ibms/Trajectory;Landroid/view/View;)V
    .locals 4

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/mtxny/ibms/Trajectory_ViewBinding;->target:Lcom/mtxny/ibms/Trajectory;

    const v0, 0x7f09013e

    const-string v1, "field \'iv_play\' and method \'onPlayClick\'"

    .line 39
    invoke-static {p2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 40
    const-class v2, Landroid/widget/ImageView;

    const-string v3, "field \'iv_play\'"

    invoke-static {v1, v0, v3, v2}, Lbutterknife/internal/Utils;->castView(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/mtxny/ibms/Trajectory;->iv_play:Landroid/widget/ImageView;

    .line 41
    iput-object v1, p0, Lcom/mtxny/ibms/Trajectory_ViewBinding;->view7f09013e:Landroid/view/View;

    .line 42
    new-instance v0, Lcom/mtxny/ibms/Trajectory_ViewBinding$1;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/Trajectory_ViewBinding$1;-><init>(Lcom/mtxny/ibms/Trajectory_ViewBinding;Lcom/mtxny/ibms/Trajectory;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 48
    const-class v0, Landroid/widget/SeekBar;

    const v1, 0x7f090255

    const-string v2, "field \'seekBar\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p1, Lcom/mtxny/ibms/Trajectory;->seekBar:Landroid/widget/SeekBar;

    .line 49
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090338

    const-string v2, "field \'tv_actual_tips\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/mtxny/ibms/Trajectory;->tv_actual_tips:Landroid/widget/TextView;

    const v0, 0x7f0900be

    const-string v1, "field \'button_prev\' and method \'onClick\'"

    .line 50
    invoke-static {p2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 51
    const-class v2, Landroid/widget/TextView;

    const-string v3, "field \'button_prev\'"

    invoke-static {v1, v0, v3, v2}, Lbutterknife/internal/Utils;->castView(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/mtxny/ibms/Trajectory;->button_prev:Landroid/widget/TextView;

    .line 52
    iput-object v1, p0, Lcom/mtxny/ibms/Trajectory_ViewBinding;->view7f0900be:Landroid/view/View;

    .line 53
    new-instance v0, Lcom/mtxny/ibms/Trajectory_ViewBinding$2;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/Trajectory_ViewBinding$2;-><init>(Lcom/mtxny/ibms/Trajectory_ViewBinding;Lcom/mtxny/ibms/Trajectory;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0900bd

    const-string v1, "field \'button_next\' and method \'onClick\'"

    .line 59
    invoke-static {p2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 60
    const-class v2, Landroid/widget/TextView;

    const-string v3, "field \'button_next\'"

    invoke-static {v1, v0, v3, v2}, Lbutterknife/internal/Utils;->castView(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/mtxny/ibms/Trajectory;->button_next:Landroid/widget/TextView;

    .line 61
    iput-object v1, p0, Lcom/mtxny/ibms/Trajectory_ViewBinding;->view7f0900bd:Landroid/view/View;

    .line 62
    new-instance v0, Lcom/mtxny/ibms/Trajectory_ViewBinding$3;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/Trajectory_ViewBinding$3;-><init>(Lcom/mtxny/ibms/Trajectory_ViewBinding;Lcom/mtxny/ibms/Trajectory;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0900bf

    const-string v1, "field \'button_three\' and method \'onClick\'"

    .line 68
    invoke-static {p2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 69
    const-class v2, Landroid/widget/TextView;

    const-string v3, "field \'button_three\'"

    invoke-static {v1, v0, v3, v2}, Lbutterknife/internal/Utils;->castView(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/mtxny/ibms/Trajectory;->button_three:Landroid/widget/TextView;

    .line 70
    iput-object v1, p0, Lcom/mtxny/ibms/Trajectory_ViewBinding;->view7f0900bf:Landroid/view/View;

    .line 71
    new-instance v0, Lcom/mtxny/ibms/Trajectory_ViewBinding$4;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/Trajectory_ViewBinding$4;-><init>(Lcom/mtxny/ibms/Trajectory_ViewBinding;Lcom/mtxny/ibms/Trajectory;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0900bc

    const-string v1, "field \'button_custom\' and method \'onClick\'"

    .line 77
    invoke-static {p2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 78
    const-class v2, Landroid/widget/TextView;

    const-string v3, "field \'button_custom\'"

    invoke-static {v1, v0, v3, v2}, Lbutterknife/internal/Utils;->castView(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/mtxny/ibms/Trajectory;->button_custom:Landroid/widget/TextView;

    .line 79
    iput-object v1, p0, Lcom/mtxny/ibms/Trajectory_ViewBinding;->view7f0900bc:Landroid/view/View;

    .line 80
    new-instance v0, Lcom/mtxny/ibms/Trajectory_ViewBinding$5;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/Trajectory_ViewBinding$5;-><init>(Lcom/mtxny/ibms/Trajectory_ViewBinding;Lcom/mtxny/ibms/Trajectory;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 86
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090359

    const-string v2, "field \'tv_total_lic\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/mtxny/ibms/Trajectory;->tv_total_lic:Landroid/widget/TextView;

    .line 87
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090340

    const-string v2, "field \'tv_date_range\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p1, Lcom/mtxny/ibms/Trajectory;->tv_date_range:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 93
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory_ViewBinding;->target:Lcom/mtxny/ibms/Trajectory;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 95
    iput-object v1, p0, Lcom/mtxny/ibms/Trajectory_ViewBinding;->target:Lcom/mtxny/ibms/Trajectory;

    .line 97
    iput-object v1, v0, Lcom/mtxny/ibms/Trajectory;->iv_play:Landroid/widget/ImageView;

    .line 98
    iput-object v1, v0, Lcom/mtxny/ibms/Trajectory;->seekBar:Landroid/widget/SeekBar;

    .line 99
    iput-object v1, v0, Lcom/mtxny/ibms/Trajectory;->tv_actual_tips:Landroid/widget/TextView;

    .line 100
    iput-object v1, v0, Lcom/mtxny/ibms/Trajectory;->button_prev:Landroid/widget/TextView;

    .line 101
    iput-object v1, v0, Lcom/mtxny/ibms/Trajectory;->button_next:Landroid/widget/TextView;

    .line 102
    iput-object v1, v0, Lcom/mtxny/ibms/Trajectory;->button_three:Landroid/widget/TextView;

    .line 103
    iput-object v1, v0, Lcom/mtxny/ibms/Trajectory;->button_custom:Landroid/widget/TextView;

    .line 104
    iput-object v1, v0, Lcom/mtxny/ibms/Trajectory;->tv_total_lic:Landroid/widget/TextView;

    .line 105
    iput-object v1, v0, Lcom/mtxny/ibms/Trajectory;->tv_date_range:Landroid/widget/TextView;

    .line 107
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory_ViewBinding;->view7f09013e:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 108
    iput-object v1, p0, Lcom/mtxny/ibms/Trajectory_ViewBinding;->view7f09013e:Landroid/view/View;

    .line 109
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory_ViewBinding;->view7f0900be:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 110
    iput-object v1, p0, Lcom/mtxny/ibms/Trajectory_ViewBinding;->view7f0900be:Landroid/view/View;

    .line 111
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory_ViewBinding;->view7f0900bd:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 112
    iput-object v1, p0, Lcom/mtxny/ibms/Trajectory_ViewBinding;->view7f0900bd:Landroid/view/View;

    .line 113
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory_ViewBinding;->view7f0900bf:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 114
    iput-object v1, p0, Lcom/mtxny/ibms/Trajectory_ViewBinding;->view7f0900bf:Landroid/view/View;

    .line 115
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory_ViewBinding;->view7f0900bc:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 116
    iput-object v1, p0, Lcom/mtxny/ibms/Trajectory_ViewBinding;->view7f0900bc:Landroid/view/View;

    return-void

    .line 94
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
