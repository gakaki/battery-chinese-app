.class Lcom/mtxny/ibms/HomeBottomFragment5$14;
.super Ljava/lang/Object;
.source "HomeBottomFragment5.java"

# interfaces
.implements Lcom/mtxny/ibms/PictureSelectorFragment$OnPictureSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment5;->initEvents()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment5;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment5;)V
    .locals 0

    .line 238
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment5$14;->this$0:Lcom/mtxny/ibms/HomeBottomFragment5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPictureSelected(Landroid/net/Uri;Landroid/graphics/Bitmap;)V
    .locals 2

    .line 241
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment5$14;->this$0:Lcom/mtxny/ibms/HomeBottomFragment5;

    iget-object v0, v0, Lcom/mtxny/ibms/HomeBottomFragment5;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 243
    invoke-virtual {p1}, Landroid/net/Uri;->getEncodedPath()Ljava/lang/String;

    move-result-object p1

    .line 244
    invoke-static {p1}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 245
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment5$14;->this$0:Lcom/mtxny/ibms/HomeBottomFragment5;

    invoke-virtual {p2}, Lcom/mtxny/ibms/HomeBottomFragment5;->getContext()Landroid/content/Context;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u56fe\u7247\u5df2\u7ecf\u4fdd\u5b58\u5230:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p2, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
