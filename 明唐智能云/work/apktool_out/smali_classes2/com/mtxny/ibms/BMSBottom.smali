.class public Lcom/mtxny/ibms/BMSBottom;
.super Landroidx/fragment/app/FragmentActivity;
.source "BMSBottom.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;,
        Lcom/mtxny/ibms/BMSBottom$MyOnClickListener;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "MainActivity"


# instance fields
.field private bmpW:I

.field public context:Landroid/content/Context;

.field private currIndex:I

.field private cursor:Landroid/widget/ImageView;

.field private fragmentArrayList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/fragment/app/Fragment;",
            ">;"
        }
    .end annotation
.end field

.field private fragmentManager:Landroidx/fragment/app/FragmentManager;

.field private mViewPager:Landroidx/viewpager/widget/ViewPager;

.field private offset:I

.field private position_one:I

.field private position_two:I

.field private textView1:Landroid/widget/TextView;

.field private textView2:Landroid/widget/TextView;

.field private textView3:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    const/4 v0, 0x0

    .line 46
    iput v0, p0, Lcom/mtxny/ibms/BMSBottom;->offset:I

    .line 55
    iput v0, p0, Lcom/mtxny/ibms/BMSBottom;->currIndex:I

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/BMSBottom;)Landroidx/viewpager/widget/ViewPager;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/mtxny/ibms/BMSBottom;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    return-object p0
.end method

.method static synthetic access$100(Lcom/mtxny/ibms/BMSBottom;)I
    .locals 0

    .line 29
    iget p0, p0, Lcom/mtxny/ibms/BMSBottom;->currIndex:I

    return p0
.end method

.method static synthetic access$1000(Lcom/mtxny/ibms/BMSBottom;)Landroid/widget/TextView;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/mtxny/ibms/BMSBottom;->textView3:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$102(Lcom/mtxny/ibms/BMSBottom;I)I
    .locals 0

    .line 29
    iput p1, p0, Lcom/mtxny/ibms/BMSBottom;->currIndex:I

    return p1
.end method

.method static synthetic access$200(Lcom/mtxny/ibms/BMSBottom;)I
    .locals 0

    .line 29
    iget p0, p0, Lcom/mtxny/ibms/BMSBottom;->position_one:I

    return p0
.end method

.method static synthetic access$300(Lcom/mtxny/ibms/BMSBottom;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/mtxny/ibms/BMSBottom;->resetTextViewTextColor()V

    return-void
.end method

.method static synthetic access$400(Lcom/mtxny/ibms/BMSBottom;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/mtxny/ibms/BMSBottom;->resetOtherIconColor()V

    return-void
.end method

.method static synthetic access$500(Lcom/mtxny/ibms/BMSBottom;)I
    .locals 0

    .line 29
    iget p0, p0, Lcom/mtxny/ibms/BMSBottom;->position_two:I

    return p0
.end method

.method static synthetic access$600(Lcom/mtxny/ibms/BMSBottom;)I
    .locals 0

    .line 29
    iget p0, p0, Lcom/mtxny/ibms/BMSBottom;->offset:I

    return p0
.end method

.method static synthetic access$700(Lcom/mtxny/ibms/BMSBottom;)Landroid/widget/ImageView;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/mtxny/ibms/BMSBottom;->cursor:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$800(Lcom/mtxny/ibms/BMSBottom;)Landroid/widget/TextView;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/mtxny/ibms/BMSBottom;->textView1:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$900(Lcom/mtxny/ibms/BMSBottom;)Landroid/widget/TextView;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/mtxny/ibms/BMSBottom;->textView2:Landroid/widget/TextView;

    return-object p0
.end method

.method private initAnimation()V
    .locals 5

    const v0, 0x7f0902b2

    .line 205
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/BMSBottom;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 206
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 208
    new-instance v2, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-direct {v2, v3, v4}, Ljava/util/Date;-><init>(J)V

    .line 209
    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f010025

    .line 213
    invoke-static {p0, v0}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    const/4 v1, 0x1

    .line 215
    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    const v1, 0x7f090089

    .line 217
    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/BMSBottom;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 220
    new-instance v2, Lcom/mtxny/ibms/BMSBottom$2;

    invoke-direct {v2, p0, v1, v0}, Lcom/mtxny/ibms/BMSBottom$2;-><init>(Lcom/mtxny/ibms/BMSBottom;Landroid/widget/ImageView;Landroid/view/animation/Animation;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initFragment()V
    .locals 2

    .line 189
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/BMSBottom;->fragmentArrayList:Ljava/util/ArrayList;

    .line 190
    new-instance v1, Lcom/mtxny/ibms/BMSBottomFragment1;

    invoke-direct {v1}, Lcom/mtxny/ibms/BMSBottomFragment1;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 191
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom;->fragmentArrayList:Ljava/util/ArrayList;

    new-instance v1, Lcom/mtxny/ibms/BMSBottomFragment2;

    invoke-direct {v1}, Lcom/mtxny/ibms/BMSBottomFragment2;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 192
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom;->fragmentArrayList:Ljava/util/ArrayList;

    new-instance v1, Lcom/mtxny/ibms/BMSBottomFragment3;

    invoke-direct {v1}, Lcom/mtxny/ibms/BMSBottomFragment3;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 195
    invoke-virtual {p0}, Lcom/mtxny/ibms/BMSBottom;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/BMSBottom;->fragmentManager:Landroidx/fragment/app/FragmentManager;

    return-void
.end method

.method private initImageView()V
    .locals 4

    const v0, 0x7f0900d9

    .line 166
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/BMSBottom;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mtxny/ibms/BMSBottom;->cursor:Landroid/widget/ImageView;

    .line 167
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 168
    invoke-virtual {p0}, Lcom/mtxny/ibms/BMSBottom;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 171
    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 173
    div-int/lit8 v1, v0, 0x5

    iput v1, p0, Lcom/mtxny/ibms/BMSBottom;->bmpW:I

    .line 176
    iget-object v2, p0, Lcom/mtxny/ibms/BMSBottom;->cursor:Landroid/widget/ImageView;

    invoke-direct {p0, v2, v1}, Lcom/mtxny/ibms/BMSBottom;->setBmpW(Landroid/widget/ImageView;I)V

    const/4 v1, 0x0

    .line 177
    iput v1, p0, Lcom/mtxny/ibms/BMSBottom;->offset:I

    int-to-double v0, v0

    const-wide/high16 v2, 0x4014000000000000L    # 5.0

    div-double/2addr v0, v2

    double-to-int v0, v0

    .line 180
    iput v0, p0, Lcom/mtxny/ibms/BMSBottom;->position_one:I

    mul-int/lit8 v0, v0, 0x2

    .line 181
    iput v0, p0, Lcom/mtxny/ibms/BMSBottom;->position_two:I

    return-void
.end method

.method private initTextView()V
    .locals 3

    const v0, 0x7f09028b

    .line 124
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/BMSBottom;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mtxny/ibms/BMSBottom;->textView1:Landroid/widget/TextView;

    const v0, 0x7f090290

    .line 126
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/BMSBottom;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mtxny/ibms/BMSBottom;->textView2:Landroid/widget/TextView;

    const v0, 0x7f090295

    .line 128
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/BMSBottom;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mtxny/ibms/BMSBottom;->textView3:Landroid/widget/TextView;

    .line 132
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom;->textView1:Landroid/widget/TextView;

    new-instance v1, Lcom/mtxny/ibms/BMSBottom$MyOnClickListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/mtxny/ibms/BMSBottom$MyOnClickListener;-><init>(Lcom/mtxny/ibms/BMSBottom;I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 133
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom;->textView2:Landroid/widget/TextView;

    new-instance v1, Lcom/mtxny/ibms/BMSBottom$MyOnClickListener;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lcom/mtxny/ibms/BMSBottom$MyOnClickListener;-><init>(Lcom/mtxny/ibms/BMSBottom;I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 134
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom;->textView3:Landroid/widget/TextView;

    new-instance v1, Lcom/mtxny/ibms/BMSBottom$MyOnClickListener;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Lcom/mtxny/ibms/BMSBottom$MyOnClickListener;-><init>(Lcom/mtxny/ibms/BMSBottom;I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initViewPager()V
    .locals 4

    const v0, 0x7f090369

    .line 144
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/BMSBottom;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/viewpager/widget/ViewPager;

    iput-object v0, p0, Lcom/mtxny/ibms/BMSBottom;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    .line 145
    new-instance v1, Lcom/mtxny/ibms/BMSBottomFragmentPagerAdapter;

    iget-object v2, p0, Lcom/mtxny/ibms/BMSBottom;->fragmentManager:Landroidx/fragment/app/FragmentManager;

    iget-object v3, p0, Lcom/mtxny/ibms/BMSBottom;->fragmentArrayList:Ljava/util/ArrayList;

    invoke-direct {v1, v2, v3}, Lcom/mtxny/ibms/BMSBottomFragmentPagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;Ljava/util/ArrayList;)V

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 148
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setOffscreenPageLimit(I)V

    .line 151
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 155
    invoke-direct {p0}, Lcom/mtxny/ibms/BMSBottom;->resetTextViewTextColor()V

    .line 156
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom;->textView1:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-static {v1}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 159
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;-><init>(Lcom/mtxny/ibms/BMSBottom;)V

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    return-void
.end method

.method private resetOtherIconColor()V
    .locals 2

    const v0, 0x7f0902ae

    .line 406
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/BMSBottom;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x4

    .line 408
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f0902af

    .line 409
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/BMSBottom;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 410
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f0902b0

    .line 411
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/BMSBottom;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 412
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private resetTextViewTextColor()V
    .locals 4

    .line 394
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom;->textView1:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-static {v1}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 395
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom;->textView1:Landroid/widget/TextView;

    const-string v2, "#FF8D8D8D"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 396
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom;->textView2:Landroid/widget/TextView;

    invoke-static {v1}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 397
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom;->textView2:Landroid/widget/TextView;

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 398
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom;->textView3:Landroid/widget/TextView;

    invoke-static {v1}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 399
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom;->textView3:Landroid/widget/TextView;

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private setBmpW(Landroid/widget/ImageView;I)V
    .locals 1

    .line 384
    invoke-virtual {p1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 385
    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 386
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 69
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0025

    .line 71
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/BMSBottom;->setContentView(I)V

    .line 72
    iput-object p0, p0, Lcom/mtxny/ibms/BMSBottom;->context:Landroid/content/Context;

    .line 73
    sget-object p1, Lcom/mtxny/ibms/BaseApplication;->instance:Lcom/mtxny/ibms/BaseApplication;

    invoke-virtual {p1, p0}, Lcom/mtxny/ibms/BaseApplication;->addActivity(Landroid/app/Activity;)V

    .line 74
    invoke-static {p0}, Lcom/mtxny/ibms/util/CommonUtils;->switchLanguage(Landroid/content/Context;)V

    .line 77
    invoke-direct {p0}, Lcom/mtxny/ibms/BMSBottom;->initTextView()V

    .line 80
    invoke-direct {p0}, Lcom/mtxny/ibms/BMSBottom;->initImageView()V

    .line 83
    invoke-direct {p0}, Lcom/mtxny/ibms/BMSBottom;->initFragment()V

    .line 86
    invoke-direct {p0}, Lcom/mtxny/ibms/BMSBottom;->initViewPager()V

    .line 89
    invoke-direct {p0}, Lcom/mtxny/ibms/BMSBottom;->initAnimation()V

    return-void
.end method

.method public onCreateView(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 0

    .line 97
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/FragmentActivity;->onCreateView(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method protected onResume()V
    .locals 2

    .line 102
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V

    const v0, 0x7f090093

    .line 104
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/BMSBottom;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 105
    new-instance v1, Lcom/mtxny/ibms/BMSBottom$1;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/BMSBottom$1;-><init>(Lcom/mtxny/ibms/BMSBottom;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
