.class public Lcom/mtxny/ibms/widget/QSNotDataNetworkView;
.super Landroid/widget/LinearLayout;
.source "QSNotDataNetworkView.java"


# static fields
.field public static final TYPE_ELECTRONIC_FENCE:I = 0x1


# instance fields
.field private ivImage:Landroid/widget/ImageView;

.field private mCurrentType:I

.field private tvContent:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 39
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 33
    iput v0, p0, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->mCurrentType:I

    .line 40
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 33
    iput p2, p0, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->mCurrentType:I

    .line 45
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 33
    iput p2, p0, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->mCurrentType:I

    .line 50
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->init(Landroid/content/Context;)V

    return-void
.end method

.method private init(Landroid/content/Context;)V
    .locals 1

    .line 55
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0c00a2

    invoke-virtual {p1, v0, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    const p1, 0x7f09016b

    .line 57
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->ivImage:Landroid/widget/ImageView;

    const p1, 0x7f090326

    .line 58
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->tvContent:Landroid/widget/TextView;

    const/4 p1, -0x1

    .line 60
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->setCurrentType(I)Lcom/mtxny/ibms/widget/QSNotDataNetworkView;

    return-void
.end method


# virtual methods
.method public getInstance()Lcom/mtxny/ibms/widget/QSNotDataNetworkView;
    .locals 0

    return-object p0
.end method

.method public setContent(Ljava/lang/String;)Lcom/mtxny/ibms/widget/QSNotDataNetworkView;
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->tvContent:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public setCurrentType(I)Lcom/mtxny/ibms/widget/QSNotDataNetworkView;
    .locals 2

    .line 70
    iput p1, p0, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->mCurrentType:I

    const v0, 0x7f0f0059

    const/4 v1, 0x1

    if-eq p1, v1, :cond_0

    .line 78
    invoke-virtual {p0}, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->setContent(Ljava/lang/String;)Lcom/mtxny/ibms/widget/QSNotDataNetworkView;

    goto :goto_0

    .line 74
    :cond_0
    invoke-virtual {p0}, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->setContent(Ljava/lang/String;)Lcom/mtxny/ibms/widget/QSNotDataNetworkView;

    :goto_0
    const p1, 0x7f080134

    .line 82
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->setImageResource(I)Lcom/mtxny/ibms/widget/QSNotDataNetworkView;

    return-object p0
.end method

.method public setImageResource(I)Lcom/mtxny/ibms/widget/QSNotDataNetworkView;
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->ivImage:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    .line 89
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p1

    new-instance v0, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v0}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    .line 90
    invoke-virtual {p1, v0}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/BaseRequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->ivImage:Landroid/widget/ImageView;

    .line 91
    invoke-virtual {p1, v0}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    return-object p0
.end method
