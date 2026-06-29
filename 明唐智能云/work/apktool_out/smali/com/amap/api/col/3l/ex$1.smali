.class final Lcom/amap/api/col/3l/ex$1;
.super Ljava/lang/Object;
.source "OfflineMapPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/ex;->b()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/ex;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/ex;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/amap/api/col/3l/ex$1;->a:Lcom/amap/api/col/3l/ex;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 103
    :try_start_0
    iget-object p1, p0, Lcom/amap/api/col/3l/ex$1;->a:Lcom/amap/api/col/3l/ex;

    invoke-static {p1}, Lcom/amap/api/col/3l/ex;->a(Lcom/amap/api/col/3l/ex;)Landroid/widget/AutoCompleteTextView;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/AutoCompleteTextView;->setText(Ljava/lang/CharSequence;)V

    .line 104
    iget-object p1, p0, Lcom/amap/api/col/3l/ex$1;->a:Lcom/amap/api/col/3l/ex;

    invoke-static {p1}, Lcom/amap/api/col/3l/ex;->b(Lcom/amap/api/col/3l/ex;)Landroid/widget/ImageView;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 105
    iget-object p1, p0, Lcom/amap/api/col/3l/ex$1;->a:Lcom/amap/api/col/3l/ex;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3l/ex;->a(Z)V

    .line 106
    iget-object p1, p0, Lcom/amap/api/col/3l/ex$1;->a:Lcom/amap/api/col/3l/ex;

    invoke-static {p1}, Lcom/amap/api/col/3l/ex;->c(Lcom/amap/api/col/3l/ex;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout$LayoutParams;

    .line 107
    iget-object v1, p0, Lcom/amap/api/col/3l/ex$1;->a:Lcom/amap/api/col/3l/ex;

    const/high16 v2, 0x42be0000    # 95.0f

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3l/ex;->a(F)I

    move-result v1

    iput v1, p1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 108
    iget-object v1, p0, Lcom/amap/api/col/3l/ex$1;->a:Lcom/amap/api/col/3l/ex;

    invoke-static {v1}, Lcom/amap/api/col/3l/ex;->c(Lcom/amap/api/col/3l/ex;)Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 109
    iget-object p1, p0, Lcom/amap/api/col/3l/ex$1;->a:Lcom/amap/api/col/3l/ex;

    invoke-static {p1}, Lcom/amap/api/col/3l/ex;->a(Lcom/amap/api/col/3l/ex;)Landroid/widget/AutoCompleteTextView;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3l/ex$1;->a:Lcom/amap/api/col/3l/ex;

    const/high16 v2, 0x42d20000    # 105.0f

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3l/ex;->a(F)I

    move-result v1

    invoke-virtual {p1, v1, v0, v0, v0}, Landroid/widget/AutoCompleteTextView;->setPadding(IIII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 111
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method
