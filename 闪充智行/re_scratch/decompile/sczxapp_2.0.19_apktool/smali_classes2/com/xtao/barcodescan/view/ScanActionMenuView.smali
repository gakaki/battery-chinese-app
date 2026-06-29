.class public Lcom/xtao/barcodescan/view/ScanActionMenuView;
.super Landroid/widget/FrameLayout;
.source "SourceFile"


# instance fields
.field public OooO:LOooO0o/OooO0OO;

.field public final OooO00o:Landroid/widget/LinearLayout;

.field public final OooO0O0:Landroid/widget/ImageView;

.field public final OooO0OO:Landroid/widget/TextView;

.field public final OooO0Oo:Landroid/widget/LinearLayout;

.field public final OooO0o:Landroid/widget/RelativeLayout;

.field public final OooO0o0:Landroid/widget/LinearLayout;

.field public final OooO0oO:Landroid/widget/LinearLayout;

.field public OooO0oo:LOooO/OooO0Oo;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 1
    invoke-direct {p0, p1, v0}, Lcom/xtao/barcodescan/view/ScanActionMenuView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, p1, p2, v0}, Lcom/xtao/barcodescan/view/ScanActionMenuView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 3

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget p2, Lcom/xtao/barcodescan/R$layout;->mn_scan_action_menu:I

    invoke-virtual {p1, p2, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    sget p1, Lcom/xtao/barcodescan/R$id;->btn_scan_light:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/xtao/barcodescan/view/ScanActionMenuView;->OooO00o:Landroid/widget/LinearLayout;

    sget p2, Lcom/xtao/barcodescan/R$id;->iv_scan_light:I

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/xtao/barcodescan/view/ScanActionMenuView;->OooO0O0:Landroid/widget/ImageView;

    sget p2, Lcom/xtao/barcodescan/R$id;->tv_scan_light:I

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/xtao/barcodescan/view/ScanActionMenuView;->OooO0OO:Landroid/widget/TextView;

    sget p2, Lcom/xtao/barcodescan/R$id;->btn_close:I

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/xtao/barcodescan/view/ScanActionMenuView;->OooO0Oo:Landroid/widget/LinearLayout;

    sget p3, Lcom/xtao/barcodescan/R$id;->btn_photo:I

    invoke-virtual {p0, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/xtao/barcodescan/view/ScanActionMenuView;->OooO0o0:Landroid/widget/LinearLayout;

    sget v0, Lcom/xtao/barcodescan/R$id;->rl_default_menu:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/xtao/barcodescan/view/ScanActionMenuView;->OooO0o:Landroid/widget/RelativeLayout;

    sget v1, Lcom/xtao/barcodescan/R$id;->ll_custom_view:I

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/xtao/barcodescan/view/ScanActionMenuView;->OooO0oO:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    new-instance v0, LOooO/OooO00o;

    invoke-direct {v0, p0}, LOooO/OooO00o;-><init>(Lcom/xtao/barcodescan/view/ScanActionMenuView;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, LOooO/OooO0O0;

    invoke-direct {p1, p0}, LOooO/OooO0O0;-><init>(Lcom/xtao/barcodescan/view/ScanActionMenuView;)V

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, LOooO/OooO0OO;

    invoke-direct {p1, p0}, LOooO/OooO0OO;-><init>(Lcom/xtao/barcodescan/view/ScanActionMenuView;)V

    invoke-virtual {p3, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public setOnScanActionMenuListener(LOooO/OooO0Oo;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/xtao/barcodescan/view/ScanActionMenuView;->OooO0oo:LOooO/OooO0Oo;

    return-void
.end method
