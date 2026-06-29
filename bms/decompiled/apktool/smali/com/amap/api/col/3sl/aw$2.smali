.class final Lcom/amap/api/col/3sl/aw$2;
.super Ljava/lang/Object;
.source "InfoWindowDelegate.java"

# interfaces
.implements Lcom/amap/api/maps/AMap$CommonInfoWindowAdapter;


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

.field private b:Lcom/amap/api/maps/InfoWindowParams;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/aw;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/aw$2;->a:Lcom/amap/api/col/3sl/aw;

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/amap/api/col/3sl/aw$2;->b:Lcom/amap/api/maps/InfoWindowParams;

    return-void
.end method


# virtual methods
.method public final getInfoWindowParams(Lcom/amap/api/maps/model/BasePointOverlay;)Lcom/amap/api/maps/InfoWindowParams;
    .locals 3

    :try_start_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/aw$2;->b:Lcom/amap/api/maps/InfoWindowParams;

    if-nez p1, :cond_1

    .line 141
    new-instance p1, Lcom/amap/api/maps/InfoWindowParams;

    invoke-direct {p1}, Lcom/amap/api/maps/InfoWindowParams;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/aw$2;->b:Lcom/amap/api/maps/InfoWindowParams;

    iget-object p1, p0, Lcom/amap/api/col/3sl/aw$2;->a:Lcom/amap/api/col/3sl/aw;

    .line 142
    invoke-static {p1}, Lcom/amap/api/col/3sl/aw;->a(Lcom/amap/api/col/3sl/aw;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/amap/api/col/3sl/aw$2;->a:Lcom/amap/api/col/3sl/aw;

    .line 143
    iget-object v0, p1, Lcom/amap/api/col/3sl/aw;->c:Landroid/content/Context;

    const-string v1, "infowindow_bg.9.png"

    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/dn;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/amap/api/col/3sl/aw;->a(Lcom/amap/api/col/3sl/aw;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/aw$2;->a:Lcom/amap/api/col/3sl/aw;

    .line 149
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/amap/api/col/3sl/aw$2;->a:Lcom/amap/api/col/3sl/aw;

    iget-object v1, v1, Lcom/amap/api/col/3sl/aw;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p1, v0}, Lcom/amap/api/col/3sl/aw;->a(Lcom/amap/api/col/3sl/aw;Landroid/view/View;)Landroid/view/View;

    iget-object p1, p0, Lcom/amap/api/col/3sl/aw$2;->a:Lcom/amap/api/col/3sl/aw;

    .line 150
    invoke-static {p1}, Lcom/amap/api/col/3sl/aw;->b(Lcom/amap/api/col/3sl/aw;)Landroid/view/View;

    move-result-object p1

    iget-object v0, p0, Lcom/amap/api/col/3sl/aw$2;->a:Lcom/amap/api/col/3sl/aw;

    invoke-static {v0}, Lcom/amap/api/col/3sl/aw;->a(Lcom/amap/api/col/3sl/aw;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/aw$2;->a:Lcom/amap/api/col/3sl/aw;

    .line 152
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/amap/api/col/3sl/aw$2;->a:Lcom/amap/api/col/3sl/aw;

    iget-object v1, v1, Lcom/amap/api/col/3sl/aw;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-static {p1, v0}, Lcom/amap/api/col/3sl/aw;->a(Lcom/amap/api/col/3sl/aw;Landroid/widget/TextView;)Landroid/widget/TextView;

    iget-object p1, p0, Lcom/amap/api/col/3sl/aw$2;->a:Lcom/amap/api/col/3sl/aw;

    .line 153
    invoke-static {p1}, Lcom/amap/api/col/3sl/aw;->c(Lcom/amap/api/col/3sl/aw;)Landroid/widget/TextView;

    move-result-object p1

    const-string v0, "\u6807\u9898"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/aw$2;->a:Lcom/amap/api/col/3sl/aw;

    .line 154
    invoke-static {p1}, Lcom/amap/api/col/3sl/aw;->c(Lcom/amap/api/col/3sl/aw;)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v0, -0x1000000

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/aw$2;->a:Lcom/amap/api/col/3sl/aw;

    .line 155
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/amap/api/col/3sl/aw$2;->a:Lcom/amap/api/col/3sl/aw;

    iget-object v2, v2, Lcom/amap/api/col/3sl/aw;->c:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-static {p1, v1}, Lcom/amap/api/col/3sl/aw;->b(Lcom/amap/api/col/3sl/aw;Landroid/widget/TextView;)Landroid/widget/TextView;

    iget-object p1, p0, Lcom/amap/api/col/3sl/aw$2;->a:Lcom/amap/api/col/3sl/aw;

    .line 156
    invoke-static {p1}, Lcom/amap/api/col/3sl/aw;->d(Lcom/amap/api/col/3sl/aw;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/aw$2;->a:Lcom/amap/api/col/3sl/aw;

    .line 157
    invoke-static {p1}, Lcom/amap/api/col/3sl/aw;->d(Lcom/amap/api/col/3sl/aw;)Landroid/widget/TextView;

    move-result-object p1

    const-string v0, "\u5185\u5bb9"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/aw$2;->a:Lcom/amap/api/col/3sl/aw;

    .line 158
    invoke-static {p1}, Lcom/amap/api/col/3sl/aw;->b(Lcom/amap/api/col/3sl/aw;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/aw$2;->a:Lcom/amap/api/col/3sl/aw;

    .line 159
    invoke-static {p1}, Lcom/amap/api/col/3sl/aw;->b(Lcom/amap/api/col/3sl/aw;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/amap/api/col/3sl/aw$2;->a:Lcom/amap/api/col/3sl/aw;

    invoke-static {v0}, Lcom/amap/api/col/3sl/aw;->c(Lcom/amap/api/col/3sl/aw;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/aw$2;->a:Lcom/amap/api/col/3sl/aw;

    .line 160
    invoke-static {p1}, Lcom/amap/api/col/3sl/aw;->b(Lcom/amap/api/col/3sl/aw;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/amap/api/col/3sl/aw$2;->a:Lcom/amap/api/col/3sl/aw;

    invoke-static {v0}, Lcom/amap/api/col/3sl/aw;->d(Lcom/amap/api/col/3sl/aw;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/aw$2;->b:Lcom/amap/api/maps/InfoWindowParams;

    const/4 v0, 0x2

    .line 162
    invoke-virtual {p1, v0}, Lcom/amap/api/maps/InfoWindowParams;->setInfoWindowType(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/aw$2;->b:Lcom/amap/api/maps/InfoWindowParams;

    iget-object v0, p0, Lcom/amap/api/col/3sl/aw$2;->a:Lcom/amap/api/col/3sl/aw;

    .line 163
    invoke-static {v0}, Lcom/amap/api/col/3sl/aw;->b(Lcom/amap/api/col/3sl/aw;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/InfoWindowParams;->setInfoWindow(Landroid/view/View;)V

    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3sl/aw$2;->b:Lcom/amap/api/maps/InfoWindowParams;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    const-string v0, "InfoWindowDelegate"

    const-string v1, "showInfoWindow decodeDrawableFromAsset"

    .line 167
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method
