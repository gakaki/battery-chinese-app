.class final Lcom/amap/api/col/3sl/aw$1;
.super Ljava/lang/Object;
.source "InfoWindowDelegate.java"

# interfaces
.implements Lcom/amap/api/maps/AMap$InfoWindowAdapter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/aw;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/aw;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/aw;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/aw$1;->a:Lcom/amap/api/col/3sl/aw;

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getInfoContents(Lcom/amap/api/maps/model/Marker;)Landroid/view/View;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public final getInfoWindow(Lcom/amap/api/maps/model/Marker;)Landroid/view/View;
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/aw$1;->a:Lcom/amap/api/col/3sl/aw;

    .line 95
    invoke-static {v0}, Lcom/amap/api/col/3sl/aw;->a(Lcom/amap/api/col/3sl/aw;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/aw$1;->a:Lcom/amap/api/col/3sl/aw;

    .line 96
    iget-object v1, v0, Lcom/amap/api/col/3sl/aw;->c:Landroid/content/Context;

    const-string v2, "infowindow_bg.9.png"

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/dn;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/aw;->a(Lcom/amap/api/col/3sl/aw;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/aw$1;->a:Lcom/amap/api/col/3sl/aw;

    .line 100
    invoke-static {v0}, Lcom/amap/api/col/3sl/aw;->b(Lcom/amap/api/col/3sl/aw;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/aw$1;->a:Lcom/amap/api/col/3sl/aw;

    .line 102
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/amap/api/col/3sl/aw$1;->a:Lcom/amap/api/col/3sl/aw;

    iget-object v2, v2, Lcom/amap/api/col/3sl/aw;->c:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/aw;->a(Lcom/amap/api/col/3sl/aw;Landroid/view/View;)Landroid/view/View;

    iget-object v0, p0, Lcom/amap/api/col/3sl/aw$1;->a:Lcom/amap/api/col/3sl/aw;

    .line 103
    invoke-static {v0}, Lcom/amap/api/col/3sl/aw;->b(Lcom/amap/api/col/3sl/aw;)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/aw$1;->a:Lcom/amap/api/col/3sl/aw;

    invoke-static {v1}, Lcom/amap/api/col/3sl/aw;->a(Lcom/amap/api/col/3sl/aw;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/aw$1;->a:Lcom/amap/api/col/3sl/aw;

    .line 105
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/amap/api/col/3sl/aw$1;->a:Lcom/amap/api/col/3sl/aw;

    iget-object v2, v2, Lcom/amap/api/col/3sl/aw;->c:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/aw;->a(Lcom/amap/api/col/3sl/aw;Landroid/widget/TextView;)Landroid/widget/TextView;

    iget-object v0, p0, Lcom/amap/api/col/3sl/aw$1;->a:Lcom/amap/api/col/3sl/aw;

    .line 106
    invoke-static {v0}, Lcom/amap/api/col/3sl/aw;->c(Lcom/amap/api/col/3sl/aw;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/aw$1;->a:Lcom/amap/api/col/3sl/aw;

    .line 107
    invoke-static {v0}, Lcom/amap/api/col/3sl/aw;->c(Lcom/amap/api/col/3sl/aw;)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/aw$1;->a:Lcom/amap/api/col/3sl/aw;

    .line 108
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/amap/api/col/3sl/aw$1;->a:Lcom/amap/api/col/3sl/aw;

    iget-object v3, v3, Lcom/amap/api/col/3sl/aw;->c:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-static {v0, v2}, Lcom/amap/api/col/3sl/aw;->b(Lcom/amap/api/col/3sl/aw;Landroid/widget/TextView;)Landroid/widget/TextView;

    iget-object v0, p0, Lcom/amap/api/col/3sl/aw$1;->a:Lcom/amap/api/col/3sl/aw;

    .line 109
    invoke-static {v0}, Lcom/amap/api/col/3sl/aw;->d(Lcom/amap/api/col/3sl/aw;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/aw$1;->a:Lcom/amap/api/col/3sl/aw;

    .line 110
    invoke-static {v0}, Lcom/amap/api/col/3sl/aw;->d(Lcom/amap/api/col/3sl/aw;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getSnippet()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/aw$1;->a:Lcom/amap/api/col/3sl/aw;

    .line 111
    invoke-static {p1}, Lcom/amap/api/col/3sl/aw;->b(Lcom/amap/api/col/3sl/aw;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/aw$1;->a:Lcom/amap/api/col/3sl/aw;

    .line 112
    invoke-static {p1}, Lcom/amap/api/col/3sl/aw;->b(Lcom/amap/api/col/3sl/aw;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/amap/api/col/3sl/aw$1;->a:Lcom/amap/api/col/3sl/aw;

    invoke-static {v0}, Lcom/amap/api/col/3sl/aw;->c(Lcom/amap/api/col/3sl/aw;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/aw$1;->a:Lcom/amap/api/col/3sl/aw;

    .line 113
    invoke-static {p1}, Lcom/amap/api/col/3sl/aw;->b(Lcom/amap/api/col/3sl/aw;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/amap/api/col/3sl/aw$1;->a:Lcom/amap/api/col/3sl/aw;

    invoke-static {v0}, Lcom/amap/api/col/3sl/aw;->d(Lcom/amap/api/col/3sl/aw;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string v0, "InfoWindowDelegate"

    const-string v1, "showInfoWindow decodeDrawableFromAsset"

    .line 116
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/aw$1;->a:Lcom/amap/api/col/3sl/aw;

    .line 121
    invoke-static {p1}, Lcom/amap/api/col/3sl/aw;->b(Lcom/amap/api/col/3sl/aw;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method
