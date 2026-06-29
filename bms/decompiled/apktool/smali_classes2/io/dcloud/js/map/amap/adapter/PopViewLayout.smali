.class Lio/dcloud/js/map/amap/adapter/PopViewLayout;
.super Landroid/widget/LinearLayout;
.source "PopViewLayout.java"


# instance fields
.field private mImageView:Landroid/widget/ImageView;

.field private mTextView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "label",
            "icon"
        }
    .end annotation

    .line 15
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 16
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lio/dcloud/js/map/amap/adapter/PopViewLayout;->mTextView:Landroid/widget/TextView;

    .line 17
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/PopViewLayout;->mTextView:Landroid/widget/TextView;

    .line 18
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 20
    :cond_0
    new-instance p2, Landroid/widget/ImageView;

    invoke-direct {p2, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lio/dcloud/js/map/amap/adapter/PopViewLayout;->mImageView:Landroid/widget/ImageView;

    if-eqz p3, :cond_1

    .line 22
    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/PopViewLayout;->mImageView:Landroid/widget/ImageView;

    .line 24
    invoke-virtual {p0, p1}, Lio/dcloud/js/map/amap/adapter/PopViewLayout;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/PopViewLayout;->mTextView:Landroid/widget/TextView;

    .line 25
    invoke-virtual {p0, p1}, Lio/dcloud/js/map/amap/adapter/PopViewLayout;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method setBubbleIcon(Landroid/graphics/drawable/Drawable;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "drawable"
        }
    .end annotation

    if-eqz p1, :cond_0

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/PopViewLayout;->mImageView:Landroid/widget/ImageView;

    .line 36
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method setBubbleLabel(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "label"
        }
    .end annotation

    .line 29
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/PopViewLayout;->mTextView:Landroid/widget/TextView;

    .line 30
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
