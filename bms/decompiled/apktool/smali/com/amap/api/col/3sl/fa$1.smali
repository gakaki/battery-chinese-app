.class final Lcom/amap/api/col/3sl/fa$1;
.super Ljava/lang/Object;
.source "OfflineMapPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/fa;->b()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/fa;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/fa;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/fa$1;->a:Lcom/amap/api/col/3sl/fa;

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    :try_start_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/fa$1;->a:Lcom/amap/api/col/3sl/fa;

    .line 103
    invoke-static {p1}, Lcom/amap/api/col/3sl/fa;->a(Lcom/amap/api/col/3sl/fa;)Landroid/widget/AutoCompleteTextView;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/AutoCompleteTextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/fa$1;->a:Lcom/amap/api/col/3sl/fa;

    .line 104
    invoke-static {p1}, Lcom/amap/api/col/3sl/fa;->b(Lcom/amap/api/col/3sl/fa;)Landroid/widget/ImageView;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/fa$1;->a:Lcom/amap/api/col/3sl/fa;

    const/4 v0, 0x0

    .line 105
    invoke-virtual {p1, v0}, Lcom/amap/api/col/3sl/fa;->a(Z)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/fa$1;->a:Lcom/amap/api/col/3sl/fa;

    .line 106
    invoke-static {p1}, Lcom/amap/api/col/3sl/fa;->c(Lcom/amap/api/col/3sl/fa;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v1, p0, Lcom/amap/api/col/3sl/fa$1;->a:Lcom/amap/api/col/3sl/fa;

    const/high16 v2, 0x42be0000    # 95.0f

    .line 107
    invoke-virtual {v1, v2}, Lcom/amap/api/col/3sl/fa;->a(F)I

    move-result v1

    iput v1, p1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iget-object v1, p0, Lcom/amap/api/col/3sl/fa$1;->a:Lcom/amap/api/col/3sl/fa;

    .line 108
    invoke-static {v1}, Lcom/amap/api/col/3sl/fa;->c(Lcom/amap/api/col/3sl/fa;)Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/fa$1;->a:Lcom/amap/api/col/3sl/fa;

    .line 109
    invoke-static {p1}, Lcom/amap/api/col/3sl/fa;->a(Lcom/amap/api/col/3sl/fa;)Landroid/widget/AutoCompleteTextView;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/fa$1;->a:Lcom/amap/api/col/3sl/fa;

    const/high16 v2, 0x42d20000    # 105.0f

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3sl/fa;->a(F)I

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
