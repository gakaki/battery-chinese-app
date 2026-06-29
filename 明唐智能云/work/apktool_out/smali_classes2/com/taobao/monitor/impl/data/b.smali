.class public Lcom/taobao/monitor/impl/data/b;
.super Ljava/lang/Object;
.source "CanvasCalculator.java"

# interfaces
.implements Lcom/taobao/monitor/impl/data/e;


# instance fields
.field private a:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field private final b:Landroid/view/View;

.field private final c:Landroid/view/View;

.field private f:Z


# direct methods
.method public constructor <init>(Landroid/view/View;Landroid/view/View;)V
    .locals 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/taobao/monitor/impl/data/b;->a:Ljava/util/HashSet;

    const/4 v0, 0x0

    .line 46
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/data/b;->f:Z

    .line 49
    iput-object p1, p0, Lcom/taobao/monitor/impl/data/b;->b:Landroid/view/View;

    .line 50
    iput-object p2, p0, Lcom/taobao/monitor/impl/data/b;->c:Landroid/view/View;

    return-void
.end method

.method private a(Landroid/view/View;Ljava/util/List;)F
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Lcom/taobao/monitor/impl/data/k;",
            ">;)F"
        }
    .end annotation

    .line 59
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b;->c:Landroid/view/View;

    invoke-static {p1, v0}, Lcom/taobao/monitor/impl/data/l;->a(Landroid/view/View;Landroid/view/View;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 63
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v0

    sget v2, Lcom/taobao/monitor/impl/data/l;->h:I

    div-int/lit8 v2, v2, 0x14

    const/high16 v3, 0x3f800000    # 1.0f

    if-ge v0, v2, :cond_1

    return v3

    .line 68
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_2

    return v1

    .line 73
    :cond_2
    instance-of v0, p1, Landroid/view/ViewStub;

    if-eqz v0, :cond_3

    return v1

    .line 77
    :cond_3
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_18

    .line 78
    move-object v0, p1

    check-cast v0, Landroid/view/ViewGroup;

    .line 79
    instance-of v2, v0, Landroid/webkit/WebView;

    if-eqz v2, :cond_5

    .line 81
    sget-object p1, Lcom/taobao/monitor/impl/data/c;->a:Lcom/taobao/monitor/impl/data/c;

    check-cast v0, Landroid/webkit/WebView;

    invoke-virtual {p1, v0}, Lcom/taobao/monitor/impl/data/c;->isWebViewLoadFinished(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_4

    return v3

    :cond_4
    return v1

    .line 84
    :cond_5
    sget-object v2, Lcom/taobao/monitor/impl/data/WebViewProxy;->INSTANCE:Lcom/taobao/monitor/impl/data/WebViewProxy;

    invoke-virtual {v2, v0}, Lcom/taobao/monitor/impl/data/WebViewProxy;->isWebView(Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 86
    sget-object p1, Lcom/taobao/monitor/impl/data/WebViewProxy;->INSTANCE:Lcom/taobao/monitor/impl/data/WebViewProxy;

    invoke-virtual {p1, v0}, Lcom/taobao/monitor/impl/data/WebViewProxy;->isWebViewLoadFinished(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_6

    return v3

    :cond_6
    return v1

    .line 92
    :cond_7
    invoke-static {v0}, Lcom/taobao/monitor/impl/data/l;->a(Landroid/view/ViewGroup;)[Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_8

    return v1

    .line 98
    :cond_8
    array-length v1, v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_0
    const v8, 0x3f4ccccd    # 0.8f

    if-ge v5, v1, :cond_c

    aget-object v9, v2, v5

    if-nez v9, :cond_9

    goto :goto_2

    :cond_9
    add-int/lit8 v6, v6, 0x1

    .line 104
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 105
    invoke-direct {p0, v9, v10}, Lcom/taobao/monitor/impl/data/b;->a(Landroid/view/View;Ljava/util/List;)F

    move-result v11

    cmpl-float v8, v11, v8

    if-lez v8, :cond_a

    add-int/lit8 v7, v7, 0x1

    .line 108
    iget-object v8, p0, Lcom/taobao/monitor/impl/data/b;->c:Landroid/view/View;

    invoke-static {v9, v8}, Lcom/taobao/monitor/impl/data/k;->a(Landroid/view/View;Landroid/view/View;)Lcom/taobao/monitor/impl/data/k;

    move-result-object v8

    .line 109
    invoke-interface {p2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 110
    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_b

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/taobao/monitor/impl/data/k;

    .line 111
    invoke-virtual {v9}, Lcom/taobao/monitor/impl/data/k;->recycle()V

    goto :goto_1

    .line 114
    :cond_a
    invoke-interface {p2, v10}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_b
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 118
    :cond_c
    :goto_2
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    sget v2, Lcom/taobao/monitor/impl/data/l;->h:I

    div-int/lit8 v2, v2, 0x8

    if-ge v1, v2, :cond_e

    instance-of v1, v0, Landroid/widget/LinearLayout;

    if-nez v1, :cond_d

    instance-of v1, v0, Landroid/widget/RelativeLayout;

    if-eqz v1, :cond_e

    :cond_d
    if-ne v6, v7, :cond_e

    if-eqz v6, :cond_e

    return v3

    .line 125
    :cond_e
    new-instance v1, Lcom/taobao/monitor/impl/data/g;

    const/16 v2, 0x1e

    invoke-static {v2}, Lcom/taobao/monitor/impl/util/b;->a(I)I

    move-result v2

    invoke-direct {v1, v2}, Lcom/taobao/monitor/impl/data/g;-><init>(I)V

    .line 126
    iget-object v2, p0, Lcom/taobao/monitor/impl/data/b;->c:Landroid/view/View;

    invoke-virtual {v1, v0, p2, v2}, Lcom/taobao/monitor/impl/data/g;->a(Landroid/view/View;Ljava/util/List;Landroid/view/View;)F

    move-result v1

    cmpl-float v2, v1, v8

    if-lez v2, :cond_f

    return v3

    .line 132
    :cond_f
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v5

    mul-int v2, v2, v5

    sget v5, Lcom/taobao/monitor/impl/data/l;->g:I

    const/4 v6, 0x3

    div-int/2addr v5, v6

    sget v7, Lcom/taobao/monitor/impl/data/l;->h:I

    mul-int v5, v5, v7

    div-int/lit8 v5, v5, 0x4

    if-gt v2, v5, :cond_17

    .line 133
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v2

    sget v5, Lcom/taobao/monitor/impl/data/l;->g:I

    div-int/2addr v5, v6

    if-lt v2, v5, :cond_10

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    sget v2, Lcom/taobao/monitor/impl/data/l;->h:I

    div-int/lit8 v2, v2, 0x4

    if-ge p1, v2, :cond_17

    .line 134
    :cond_10
    iget-object p1, p0, Lcom/taobao/monitor/impl/data/b;->c:Landroid/view/View;

    invoke-static {v0, p1}, Lcom/taobao/monitor/impl/data/k;->a(Landroid/view/View;Landroid/view/View;)Lcom/taobao/monitor/impl/data/k;

    move-result-object p1

    .line 136
    iget v0, p1, Lcom/taobao/monitor/impl/data/k;->top:I

    iget v2, p1, Lcom/taobao/monitor/impl/data/k;->bottom:I

    add-int/2addr v0, v2

    div-int/lit8 v0, v0, 0x2

    .line 137
    iget v2, p1, Lcom/taobao/monitor/impl/data/k;->left:I

    iget p1, p1, Lcom/taobao/monitor/impl/data/k;->right:I

    add-int/2addr v2, p1

    div-int/lit8 v2, v2, 0x2

    .line 142
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 p2, 0x0

    :cond_11
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_17

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/taobao/monitor/impl/data/k;

    .line 143
    iget v7, v5, Lcom/taobao/monitor/impl/data/k;->top:I

    if-ge v7, v0, :cond_12

    iget v7, v5, Lcom/taobao/monitor/impl/data/k;->bottom:I

    if-ge v0, v7, :cond_12

    iget v7, v5, Lcom/taobao/monitor/impl/data/k;->left:I

    if-ge v7, v2, :cond_12

    iget v7, v5, Lcom/taobao/monitor/impl/data/k;->right:I

    if-ge v2, v7, :cond_12

    return v3

    .line 149
    :cond_12
    iget v7, v5, Lcom/taobao/monitor/impl/data/k;->top:I

    iget v8, v5, Lcom/taobao/monitor/impl/data/k;->bottom:I

    add-int/2addr v7, v8

    div-int/lit8 v7, v7, 0x2

    .line 150
    iget v8, v5, Lcom/taobao/monitor/impl/data/k;->left:I

    iget v5, v5, Lcom/taobao/monitor/impl/data/k;->right:I

    add-int/2addr v8, v5

    div-int/lit8 v8, v8, 0x2

    if-gt v0, v7, :cond_13

    or-int/lit8 v4, v4, 0x1

    int-to-byte v4, v4

    :cond_13
    if-lt v0, v7, :cond_14

    or-int/lit8 v4, v4, 0x2

    int-to-byte v4, v4

    :cond_14
    if-gt v2, v8, :cond_15

    or-int/lit8 p2, p2, 0x1

    int-to-byte p2, p2

    :cond_15
    if-lt v2, v8, :cond_16

    or-int/lit8 p2, p2, 0x2

    int-to-byte p2, p2

    :cond_16
    if-ne v4, v6, :cond_11

    if-ne p2, v6, :cond_11

    return v3

    :cond_17
    return v1

    .line 176
    :cond_18
    instance-of p2, p1, Landroid/widget/ImageView;

    if-eqz p2, :cond_1d

    .line 178
    move-object p2, p1

    check-cast p2, Landroid/widget/ImageView;

    invoke-virtual {p2}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 179
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v0, v2, :cond_19

    .line 180
    instance-of v0, p2, Landroid/graphics/drawable/DrawableWrapper;

    if-eqz v0, :cond_19

    .line 181
    check-cast p2, Landroid/graphics/drawable/DrawableWrapper;

    invoke-virtual {p2}, Landroid/graphics/drawable/DrawableWrapper;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 185
    :cond_19
    invoke-direct {p0, p2}, Lcom/taobao/monitor/impl/data/b;->a(Landroid/graphics/drawable/Drawable;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 186
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b;->a:Ljava/util/HashSet;

    invoke-virtual {v0, p2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    .line 187
    iget-object p1, p0, Lcom/taobao/monitor/impl/data/b;->a:Ljava/util/HashSet;

    invoke-virtual {p1, p2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    return v3

    .line 192
    :cond_1a
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 193
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v2, :cond_1b

    .line 194
    instance-of v0, p1, Landroid/graphics/drawable/DrawableWrapper;

    if-eqz v0, :cond_1b

    .line 195
    check-cast p2, Landroid/graphics/drawable/DrawableWrapper;

    invoke-virtual {p2}, Landroid/graphics/drawable/DrawableWrapper;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 199
    :cond_1b
    invoke-direct {p0, p1}, Lcom/taobao/monitor/impl/data/b;->a(Landroid/graphics/drawable/Drawable;)Z

    move-result p2

    if-eqz p2, :cond_1c

    .line 201
    iget-object p2, p0, Lcom/taobao/monitor/impl/data/b;->a:Ljava/util/HashSet;

    invoke-virtual {p2, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1c

    .line 202
    iget-object p2, p0, Lcom/taobao/monitor/impl/data/b;->a:Ljava/util/HashSet;

    invoke-virtual {p2, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    return v3

    :cond_1c
    return v1

    .line 207
    :cond_1d
    instance-of p2, p1, Landroid/widget/TextView;

    if-eqz p2, :cond_1f

    .line 208
    instance-of p2, p1, Landroid/widget/EditText;

    if-eqz p2, :cond_1e

    .line 210
    invoke-virtual {p1}, Landroid/view/View;->isFocusable()Z

    move-result p1

    iput-boolean p1, p0, Lcom/taobao/monitor/impl/data/b;->f:Z

    return v3

    .line 214
    :cond_1e
    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1f

    return v1

    :cond_1f
    return v3
.end method

.method private a(Landroid/graphics/drawable/Drawable;)Z
    .locals 1

    .line 225
    instance-of v0, p1, Landroid/graphics/drawable/BitmapDrawable;

    if-nez v0, :cond_1

    instance-of v0, p1, Landroid/graphics/drawable/NinePatchDrawable;

    if-nez v0, :cond_1

    instance-of v0, p1, Landroid/graphics/drawable/AnimationDrawable;

    if-nez v0, :cond_1

    instance-of v0, p1, Landroid/graphics/drawable/ShapeDrawable;

    if-nez v0, :cond_1

    instance-of p1, p1, Landroid/graphics/drawable/PictureDrawable;

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method


# virtual methods
.method public a()F
    .locals 3

    .line 234
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 235
    iget-object v1, p0, Lcom/taobao/monitor/impl/data/b;->b:Landroid/view/View;

    invoke-direct {p0, v1, v0}, Lcom/taobao/monitor/impl/data/b;->a(Landroid/view/View;Ljava/util/List;)F

    move-result v1

    .line 237
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/taobao/monitor/impl/data/k;

    .line 238
    invoke-virtual {v2}, Lcom/taobao/monitor/impl/data/k;->recycle()V

    goto :goto_0

    .line 240
    :cond_0
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b;->a:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    .line 242
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/data/b;->f:Z

    if-eqz v0, :cond_1

    const/high16 v1, 0x3f800000    # 1.0f

    :cond_1
    return v1
.end method
