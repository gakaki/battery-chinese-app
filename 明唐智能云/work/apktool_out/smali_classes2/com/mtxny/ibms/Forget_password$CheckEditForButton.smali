.class public Lcom/mtxny/ibms/Forget_password$CheckEditForButton;
.super Ljava/lang/Object;
.source "Forget_password.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/Forget_password;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "CheckEditForButton"
.end annotation


# instance fields
.field private mEditTexts:[Landroid/widget/EditText;

.field private mListener:Lcom/mtxny/ibms/Forget_password$EditTextChangeListener;

.field private mTextView:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/mtxny/ibms/Forget_password;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/Forget_password;Landroid/widget/TextView;)V
    .locals 0

    .line 484
    iput-object p1, p0, Lcom/mtxny/ibms/Forget_password$CheckEditForButton;->this$0:Lcom/mtxny/ibms/Forget_password;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 485
    iput-object p2, p0, Lcom/mtxny/ibms/Forget_password$CheckEditForButton;->mTextView:Landroid/widget/TextView;

    return-void
.end method

.method private allEditIsEmpty()Z
    .locals 5

    .line 497
    iget-object v0, p0, Lcom/mtxny/ibms/Forget_password$CheckEditForButton;->mEditTexts:[Landroid/widget/EditText;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 498
    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method


# virtual methods
.method public varargs addEditText([Landroid/widget/EditText;)V
    .locals 3

    .line 489
    iput-object p1, p0, Lcom/mtxny/ibms/Forget_password$CheckEditForButton;->mEditTexts:[Landroid/widget/EditText;

    .line 490
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 491
    invoke-virtual {v2, p0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 524
    invoke-direct {p0}, Lcom/mtxny/ibms/Forget_password$CheckEditForButton;->allEditIsEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 527
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$CheckEditForButton;->mListener:Lcom/mtxny/ibms/Forget_password$EditTextChangeListener;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lcom/mtxny/ibms/Forget_password$EditTextChangeListener;->allHasContent(Z)V

    .line 528
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$CheckEditForButton;->mTextView:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    goto :goto_0

    .line 532
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$CheckEditForButton;->mListener:Lcom/mtxny/ibms/Forget_password$EditTextChangeListener;

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Lcom/mtxny/ibms/Forget_password$EditTextChangeListener;->allHasContent(Z)V

    .line 533
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$CheckEditForButton;->mTextView:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    :goto_0
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public setListener(Lcom/mtxny/ibms/Forget_password$EditTextChangeListener;)V
    .locals 0

    .line 481
    iput-object p1, p0, Lcom/mtxny/ibms/Forget_password$CheckEditForButton;->mListener:Lcom/mtxny/ibms/Forget_password$EditTextChangeListener;

    return-void
.end method
