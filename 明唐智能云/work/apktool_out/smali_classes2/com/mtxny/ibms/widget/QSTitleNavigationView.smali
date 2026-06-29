.class public Lcom/mtxny/ibms/widget/QSTitleNavigationView;
.super Landroid/widget/LinearLayout;
.source "QSTitleNavigationView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/widget/QSTitleNavigationView$OnTitleClickListener;
    }
.end annotation


# static fields
.field public static final TYPE_BACK:I = 0x1

.field public static final TYPE_RIGHT:I = 0x2


# instance fields
.field btnTitleRight:Landroid/widget/Button;

.field fl_title_right:Landroid/widget/FrameLayout;

.field private ivBack:Landroid/widget/ImageView;

.field iv_title_right:Landroid/widget/ImageView;

.field private mActivity:Landroid/app/Activity;

.field private mOnTitleClickListener:Lcom/mtxny/ibms/widget/QSTitleNavigationView$OnTitleClickListener;

.field private rlTitle:Landroid/widget/RelativeLayout;

.field private tvTitleCenter:Landroid/widget/TextView;

.field private tvTitleLeft:Landroid/widget/TextView;

.field private tvTitleRight:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 42
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 47
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 53
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->init(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/widget/QSTitleNavigationView;)Landroid/app/Activity;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->mActivity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$100(Lcom/mtxny/ibms/widget/QSTitleNavigationView;)Lcom/mtxny/ibms/widget/QSTitleNavigationView$OnTitleClickListener;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->mOnTitleClickListener:Lcom/mtxny/ibms/widget/QSTitleNavigationView$OnTitleClickListener;

    return-object p0
.end method

.method private init(Landroid/content/Context;)V
    .locals 1

    .line 58
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0c00a3

    invoke-virtual {p1, v0, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    const p1, 0x7f090171

    .line 59
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->ivBack:Landroid/widget/ImageView;

    const p1, 0x7f090357

    .line 60
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->tvTitleLeft:Landroid/widget/TextView;

    const p1, 0x7f090356

    .line 61
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->tvTitleCenter:Landroid/widget/TextView;

    const p1, 0x7f090358

    .line 62
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->tvTitleRight:Landroid/widget/TextView;

    const p1, 0x7f090239

    .line 63
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->rlTitle:Landroid/widget/RelativeLayout;

    const p1, 0x7f0900b9

    .line 64
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->btnTitleRight:Landroid/widget/Button;

    const p1, 0x7f090116

    .line 65
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->fl_title_right:Landroid/widget/FrameLayout;

    const p1, 0x7f090183

    .line 66
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->iv_title_right:Landroid/widget/ImageView;

    .line 68
    iget-object p1, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->tvTitleRight:Landroid/widget/TextView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 70
    iget-object p1, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->ivBack:Landroid/widget/ImageView;

    new-instance v0, Lcom/mtxny/ibms/widget/QSTitleNavigationView$1;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/widget/QSTitleNavigationView$1;-><init>(Lcom/mtxny/ibms/widget/QSTitleNavigationView;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09022a

    .line 83
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/mtxny/ibms/widget/QSTitleNavigationView$2;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/widget/QSTitleNavigationView$2;-><init>(Lcom/mtxny/ibms/widget/QSTitleNavigationView;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 97
    iget-object p1, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->tvTitleRight:Landroid/widget/TextView;

    new-instance v0, Lcom/mtxny/ibms/widget/QSTitleNavigationView$3;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/widget/QSTitleNavigationView$3;-><init>(Lcom/mtxny/ibms/widget/QSTitleNavigationView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    iget-object p1, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->btnTitleRight:Landroid/widget/Button;

    new-instance v0, Lcom/mtxny/ibms/widget/QSTitleNavigationView$4;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/widget/QSTitleNavigationView$4;-><init>(Lcom/mtxny/ibms/widget/QSTitleNavigationView;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 113
    iget-object p1, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->fl_title_right:Landroid/widget/FrameLayout;

    new-instance v0, Lcom/mtxny/ibms/widget/QSTitleNavigationView$5;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/widget/QSTitleNavigationView$5;-><init>(Lcom/mtxny/ibms/widget/QSTitleNavigationView;)V

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 121
    iget-object p1, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->iv_title_right:Landroid/widget/ImageView;

    new-instance v0, Lcom/mtxny/ibms/widget/QSTitleNavigationView$6;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/widget/QSTitleNavigationView$6;-><init>(Lcom/mtxny/ibms/widget/QSTitleNavigationView;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public getInstance()Lcom/mtxny/ibms/widget/QSTitleNavigationView;
    .locals 0

    return-object p0
.end method

.method public setAutoFinish(Landroid/app/Activity;)Lcom/mtxny/ibms/widget/QSTitleNavigationView;
    .locals 0

    .line 136
    iput-object p1, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->mActivity:Landroid/app/Activity;

    return-object p0
.end method

.method public setBackBackgroud(I)Lcom/mtxny/ibms/widget/QSTitleNavigationView;
    .locals 1

    const/16 v0, -0x64

    if-ne p1, v0, :cond_0

    .line 222
    iget-object p1, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->rlTitle:Landroid/widget/RelativeLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 224
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->rlTitle:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout;->setBackgroundResource(I)V

    :goto_0
    return-object p0
.end method

.method public setBackBackgroud(Landroid/graphics/drawable/Drawable;)Lcom/mtxny/ibms/widget/QSTitleNavigationView;
    .locals 1

    .line 230
    iget-object v0, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->rlTitle:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object p0
.end method

.method public setBackImageView(I)Lcom/mtxny/ibms/widget/QSTitleNavigationView;
    .locals 1

    .line 204
    iget-object v0, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->ivBack:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-object p0
.end method

.method public setBackImageViewSize(II)Lcom/mtxny/ibms/widget/QSTitleNavigationView;
    .locals 1

    .line 209
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, p1, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 p1, 0x11

    .line 210
    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 211
    iget-object p1, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->ivBack:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object p0
.end method

.method public setBackVisibility(I)Lcom/mtxny/ibms/widget/QSTitleNavigationView;
    .locals 1

    .line 216
    iget-object v0, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->ivBack:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-object p0
.end method

.method public setOnTitleClickListener(Lcom/mtxny/ibms/widget/QSTitleNavigationView$OnTitleClickListener;)V
    .locals 0

    .line 275
    iput-object p1, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->mOnTitleClickListener:Lcom/mtxny/ibms/widget/QSTitleNavigationView$OnTitleClickListener;

    return-void
.end method

.method public setTextColor(I)Lcom/mtxny/ibms/widget/QSTitleNavigationView;
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->tvTitleLeft:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 142
    iget-object v0, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->tvTitleCenter:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 143
    iget-object v0, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->tvTitleRight:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-object p0
.end method

.method public setTitleCenterFakeBoldText()Lcom/mtxny/ibms/widget/QSTitleNavigationView;
    .locals 2

    .line 198
    iget-object v0, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->tvTitleCenter:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    const/4 v1, 0x1

    .line 199
    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    return-object p0
.end method

.method public setTitleCenterText(Ljava/lang/String;)Lcom/mtxny/ibms/widget/QSTitleNavigationView;
    .locals 1

    .line 240
    iget-object v0, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->tvTitleCenter:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public setTitleCenterTextColor(I)Lcom/mtxny/ibms/widget/QSTitleNavigationView;
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->tvTitleCenter:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-object p0
.end method

.method public setTitleCenterTextSize(I)Lcom/mtxny/ibms/widget/QSTitleNavigationView;
    .locals 1

    .line 193
    iget-object v0, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->tvTitleCenter:Landroid/widget/TextView;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    return-object p0
.end method

.method public setTitleLeftText(Ljava/lang/String;)Lcom/mtxny/ibms/widget/QSTitleNavigationView;
    .locals 1

    .line 235
    iget-object v0, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->tvTitleLeft:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public setTitleLeftTextColor(I)Lcom/mtxny/ibms/widget/QSTitleNavigationView;
    .locals 1

    .line 148
    iget-object v0, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->tvTitleLeft:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-object p0
.end method

.method public setTitleNaviHeight(I)Lcom/mtxny/ibms/widget/QSTitleNavigationView;
    .locals 2

    .line 267
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/mtxny/ibms/util/CommonUtils;->dp2px(ILandroid/content/Context;)I

    move-result p1

    const/4 v1, -0x1

    invoke-direct {v0, v1, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 268
    iget-object p1, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->rlTitle:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object p0
.end method

.method public setTitleRightButtonBg(I)Lcom/mtxny/ibms/widget/QSTitleNavigationView;
    .locals 1

    .line 178
    iget-object v0, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->btnTitleRight:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackgroundResource(I)V

    return-object p0
.end method

.method public setTitleRightButtonColor(I)Lcom/mtxny/ibms/widget/QSTitleNavigationView;
    .locals 1

    .line 173
    iget-object v0, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->btnTitleRight:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    return-object p0
.end method

.method public setTitleRightButtonSize(I)Lcom/mtxny/ibms/widget/QSTitleNavigationView;
    .locals 1

    .line 168
    iget-object v0, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->btnTitleRight:Landroid/widget/Button;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextSize(F)V

    return-object p0
.end method

.method public setTitleRightButtonText(Ljava/lang/String;)Lcom/mtxny/ibms/widget/QSTitleNavigationView;
    .locals 1

    .line 163
    iget-object v0, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->btnTitleRight:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public setTitleRightButtonVisibility(I)Lcom/mtxny/ibms/widget/QSTitleNavigationView;
    .locals 1

    .line 183
    iget-object v0, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->btnTitleRight:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setVisibility(I)V

    return-object p0
.end method

.method public setTitleRightImage(I)Lcom/mtxny/ibms/widget/QSTitleNavigationView;
    .locals 1

    .line 261
    iget-object v0, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->iv_title_right:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 262
    iget-object p1, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->fl_title_right:Landroid/widget/FrameLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-object p0
.end method

.method public setTitleRightImageVisible()Lcom/mtxny/ibms/widget/QSTitleNavigationView;
    .locals 2

    .line 256
    iget-object v0, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->fl_title_right:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-object p0
.end method

.method public setTitleRightText(Ljava/lang/String;)Lcom/mtxny/ibms/widget/QSTitleNavigationView;
    .locals 1

    .line 245
    iget-object v0, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->tvTitleRight:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 246
    iget-object p1, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->tvTitleRight:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-object p0
.end method

.method public setTitleRightTextColor(I)Lcom/mtxny/ibms/widget/QSTitleNavigationView;
    .locals 1

    .line 158
    iget-object v0, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->tvTitleRight:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-object p0
.end method

.method public setTitleRightTextSize(I)Lcom/mtxny/ibms/widget/QSTitleNavigationView;
    .locals 1

    .line 188
    iget-object v0, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->tvTitleRight:Landroid/widget/TextView;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    return-object p0
.end method

.method public setTitleRightTextVisible(I)Lcom/mtxny/ibms/widget/QSTitleNavigationView;
    .locals 1

    .line 251
    iget-object v0, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->tvTitleRight:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-object p0
.end method
