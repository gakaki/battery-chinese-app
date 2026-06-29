.class public Lcom/mtxny/ibms/util/TextViewUtil;
.super Ljava/lang/Object;
.source "TextViewUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static setEditTextHint(Ljava/lang/String;ILandroid/widget/EditText;)V
    .locals 3

    .line 33
    new-instance v0, Landroid/text/SpannableString;

    invoke-direct {v0, p0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 35
    new-instance p0, Landroid/text/style/AbsoluteSizeSpan;

    const/4 v1, 0x1

    invoke-direct {p0, p1, v1}, Landroid/text/style/AbsoluteSizeSpan;-><init>(IZ)V

    .line 37
    invoke-virtual {v0}, Landroid/text/SpannableString;->length()I

    move-result p1

    const/4 v1, 0x0

    const/16 v2, 0x21

    invoke-virtual {v0, p0, v1, p1, v2}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 39
    new-instance p0, Landroid/text/SpannedString;

    invoke-direct {p0, v0}, Landroid/text/SpannedString;-><init>(Ljava/lang/CharSequence;)V

    invoke-virtual {p2, p0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public static setLimitTwoDecimalPlaces(Landroid/widget/EditText;)V
    .locals 1

    .line 86
    new-instance v0, Lcom/mtxny/ibms/util/TextViewUtil$1;

    invoke-direct {v0}, Lcom/mtxny/ibms/util/TextViewUtil$1;-><init>()V

    invoke-virtual {p0, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-void
.end method

.method public static setTypeface(Ljava/lang/Object;Ljava/lang/String;I)V
    .locals 0

    .line 51
    invoke-static {p1, p2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    .line 52
    instance-of p2, p0, Landroid/widget/EditText;

    if-eqz p2, :cond_0

    .line 53
    check-cast p0, Landroid/widget/EditText;

    .line 54
    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_0

    .line 55
    :cond_0
    instance-of p2, p0, Landroid/widget/TextView;

    if-eqz p2, :cond_1

    .line 56
    check-cast p0, Landroid/widget/TextView;

    .line 57
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static setTypefaceAndSize(Ljava/lang/Object;Ljava/lang/String;II)V
    .locals 0

    .line 69
    invoke-static {p1, p2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    .line 70
    instance-of p2, p0, Landroid/widget/EditText;

    if-eqz p2, :cond_0

    .line 71
    check-cast p0, Landroid/widget/EditText;

    .line 72
    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    int-to-float p1, p3

    .line 73
    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setTextSize(F)V

    goto :goto_0

    .line 74
    :cond_0
    instance-of p2, p0, Landroid/widget/TextView;

    if-eqz p2, :cond_1

    .line 75
    check-cast p0, Landroid/widget/TextView;

    .line 76
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    int-to-float p1, p3

    .line 77
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    :cond_1
    :goto_0
    return-void
.end method
