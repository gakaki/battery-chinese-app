.class public Lcom/zyao89/view/zloading/ZLoadingDialog;
.super Ljava/lang/Object;
.source "ZLoadingDialog.java"


# instance fields
.field private mCancelable:Z

.field private mCanceledOnTouchOutside:Z

.field private final mContext:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private mHintText:Ljava/lang/String;

.field private mHintTextColor:I

.field private mHintTextSize:F

.field private mLoadingBuilderColor:I

.field private mLoadingBuilderType:Lcom/zyao89/view/zloading/Z_TYPE;

.field private final mThemeResId:I

.field private mZLoadingDialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 33
    sget v0, Lcom/zyao89/view/zloading/R$style;->alert_dialog:I

    invoke-direct {p0, p1, v0}, Lcom/zyao89/view/zloading/ZLoadingDialog;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, -0x40800000    # -1.0f

    .line 25
    iput v0, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mHintTextSize:F

    const/4 v0, -0x1

    .line 26
    iput v0, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mHintTextColor:I

    const/4 v0, 0x1

    .line 27
    iput-boolean v0, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mCancelable:Z

    .line 28
    iput-boolean v0, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mCanceledOnTouchOutside:Z

    .line 38
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mContext:Ljava/lang/ref/WeakReference;

    .line 39
    iput p2, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mThemeResId:I

    return-void
.end method

.method private createContentView()Landroid/view/View;
    .locals 3

    .line 94
    invoke-direct {p0}, Lcom/zyao89/view/zloading/ZLoadingDialog;->isContextNotExist()Z

    move-result v0

    if-nez v0, :cond_0

    .line 98
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mContext:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    sget v1, Lcom/zyao89/view/zloading/R$layout;->z_loading_dialog:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    return-object v0

    .line 96
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Context is null..."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private isContextNotExist()Z
    .locals 1

    .line 170
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mContext:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public cancel()V
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mZLoadingDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 154
    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    :cond_0
    const/4 v0, 0x0

    .line 156
    iput-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mZLoadingDialog:Landroid/app/Dialog;

    return-void
.end method

.method public create()Landroid/app/Dialog;
    .locals 8

    .line 103
    invoke-direct {p0}, Lcom/zyao89/view/zloading/ZLoadingDialog;->isContextNotExist()Z

    move-result v0

    if-nez v0, :cond_5

    .line 107
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mZLoadingDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 109
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/ZLoadingDialog;->cancel()V

    .line 111
    :cond_0
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mContext:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    iget v2, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mThemeResId:I

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mZLoadingDialog:Landroid/app/Dialog;

    .line 112
    invoke-direct {p0}, Lcom/zyao89/view/zloading/ZLoadingDialog;->createContentView()Landroid/view/View;

    move-result-object v0

    .line 113
    sget v1, Lcom/zyao89/view/zloading/R$id;->z_loading_view:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ZLoadingView;

    .line 114
    sget v2, Lcom/zyao89/view/zloading/R$id;->z_text_view:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/zyao89/view/zloading/ZLoadingTextView;

    .line 115
    sget v3, Lcom/zyao89/view/zloading/R$id;->z_custom_text_view:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 116
    iget v4, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mHintTextSize:F

    const/4 v5, 0x0

    const/4 v6, -0x1

    const/4 v7, 0x0

    cmpl-float v4, v4, v5

    if-lez v4, :cond_2

    iget-object v4, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mHintText:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 118
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 119
    iget-object v2, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mHintText:Ljava/lang/String;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 120
    iget v2, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mHintTextSize:F

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 121
    iget v2, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mHintTextColor:I

    if-ne v2, v6, :cond_1

    iget v2, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mLoadingBuilderColor:I

    :cond_1
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 123
    :cond_2
    iget-object v3, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mHintText:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 125
    invoke-virtual {v2, v7}, Lcom/zyao89/view/zloading/ZLoadingTextView;->setVisibility(I)V

    .line 126
    iget-object v3, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mHintText:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/zyao89/view/zloading/ZLoadingTextView;->setText(Ljava/lang/String;)V

    .line 127
    iget v3, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mHintTextColor:I

    if-ne v3, v6, :cond_3

    iget v3, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mLoadingBuilderColor:I

    :cond_3
    invoke-virtual {v2, v3}, Lcom/zyao89/view/zloading/ZLoadingTextView;->setColorFilter(I)V

    .line 129
    :cond_4
    :goto_0
    iget-object v2, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mLoadingBuilderType:Lcom/zyao89/view/zloading/Z_TYPE;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ZLoadingView;->setLoadingBuilder(Lcom/zyao89/view/zloading/Z_TYPE;)V

    .line 130
    iget v2, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mLoadingBuilderColor:I

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ZLoadingView;->setColorFilter(I)V

    .line 131
    iget-object v1, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mZLoadingDialog:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 132
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mZLoadingDialog:Landroid/app/Dialog;

    iget-boolean v1, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mCancelable:Z

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 133
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mZLoadingDialog:Landroid/app/Dialog;

    iget-boolean v1, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mCanceledOnTouchOutside:Z

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 134
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mZLoadingDialog:Landroid/app/Dialog;

    return-object v0

    .line 105
    :cond_5
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Context is null..."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public dismiss()V
    .locals 1

    .line 161
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mZLoadingDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 163
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    const/4 v0, 0x0

    .line 165
    iput-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mZLoadingDialog:Landroid/app/Dialog;

    return-void
.end method

.method public setCancelable(Z)Lcom/zyao89/view/zloading/ZLoadingDialog;
    .locals 0

    .line 80
    iput-boolean p1, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mCancelable:Z

    return-object p0
.end method

.method public setCanceledOnTouchOutside(Z)Lcom/zyao89/view/zloading/ZLoadingDialog;
    .locals 0

    .line 86
    iput-boolean p1, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mCanceledOnTouchOutside:Z

    return-object p0
.end method

.method public setHintText(Ljava/lang/String;)Lcom/zyao89/view/zloading/ZLoadingDialog;
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mHintText:Ljava/lang/String;

    return-object p0
.end method

.method public setHintTextColor(I)Lcom/zyao89/view/zloading/ZLoadingDialog;
    .locals 0

    .line 74
    iput p1, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mHintTextColor:I

    return-object p0
.end method

.method public setHintTextSize(F)Lcom/zyao89/view/zloading/ZLoadingDialog;
    .locals 0

    .line 68
    iput p1, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mHintTextSize:F

    return-object p0
.end method

.method public setLoadingBuilder(Lcom/zyao89/view/zloading/Z_TYPE;)Lcom/zyao89/view/zloading/ZLoadingDialog;
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mLoadingBuilderType:Lcom/zyao89/view/zloading/Z_TYPE;

    return-object p0
.end method

.method public setLoadingColor(I)Lcom/zyao89/view/zloading/ZLoadingDialog;
    .locals 0

    .line 50
    iput p1, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mLoadingBuilderColor:I

    return-object p0
.end method

.method public show()V
    .locals 1

    .line 139
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingDialog;->mZLoadingDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 141
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    goto :goto_0

    .line 145
    :cond_0
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/ZLoadingDialog;->create()Landroid/app/Dialog;

    move-result-object v0

    .line 146
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :goto_0
    return-void
.end method
