.class public final LOooO0oO/OooO0o0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic OooO00o:Ljava/util/ArrayList;

.field public final synthetic OooO0O0:LOooO0oO/OooO0o;


# direct methods
.method public constructor <init>(LOooO0oO/OooO0o;Ljava/util/ArrayList;)V
    .locals 0

    .line 1
    iput-object p1, p0, LOooO0oO/OooO0o0;->OooO0O0:LOooO0oO/OooO0o;

    iput-object p2, p0, LOooO0oO/OooO0o0;->OooO00o:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "decodeAbleBitmap w:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, LOooO0oO/OooO0o0;->OooO0O0:LOooO0oO/OooO0o;

    iget-object v1, v1, LOooO0oO/OooO0o;->OooO0O0:LOooO0oO/OooO0oO;

    iget-object v1, v1, LOooO0oO/OooO0oO;->OooO00o:LOooO0oO/OooO0oo;

    iget-object v1, v1, LOooO0oO/OooO0oo;->OooO00o:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "  h:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, LOooO0oO/OooO0o0;->OooO0O0:LOooO0oO/OooO0o;

    iget-object v2, v2, LOooO0oO/OooO0o;->OooO0O0:LOooO0oO/OooO0oO;

    iget-object v2, v2, LOooO0oO/OooO0oO;->OooO00o:LOooO0oO/OooO0oo;

    iget-object v2, v2, LOooO0oO/OooO0oo;->OooO00o:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "ttttt"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "result_point_view w:"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, LOooO0oO/OooO0o0;->OooO0O0:LOooO0oO/OooO0o;

    iget-object v3, v3, LOooO0oO/OooO0o;->OooO0O0:LOooO0oO/OooO0oO;

    iget-object v3, v3, LOooO0oO/OooO0oO;->OooO00o:LOooO0oO/OooO0oo;

    iget-object v3, v3, LOooO0oO/OooO0oo;->OooO0O0:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    .line 1
    iget-object v3, v3, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0o:Landroidx/camera/view/PreviewView;

    .line 2
    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LOooO0oO/OooO0o0;->OooO0O0:LOooO0oO/OooO0o;

    iget-object v1, v1, LOooO0oO/OooO0o;->OooO0O0:LOooO0oO/OooO0oO;

    iget-object v1, v1, LOooO0oO/OooO0oO;->OooO00o:LOooO0oO/OooO0oo;

    iget-object v1, v1, LOooO0oO/OooO0oo;->OooO0O0:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    .line 3
    iget-object v1, v1, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0o:Landroidx/camera/view/PreviewView;

    .line 4
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, LOooO0oO/OooO0o0;->OooO0O0:LOooO0oO/OooO0o;

    iget-object v0, v0, LOooO0oO/OooO0o;->OooO0O0:LOooO0oO/OooO0oO;

    iget-object v0, v0, LOooO0oO/OooO0oO;->OooO00o:LOooO0oO/OooO0oo;

    iget-object v0, v0, LOooO0oO/OooO0oo;->OooO0O0:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    .line 5
    iget-object v1, v0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0oo:Lcom/xtao/barcodescan/view/ScanResultPointView;

    .line 6
    iget-object v0, v0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0o:Landroidx/camera/view/PreviewView;

    .line 7
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    iget-object v0, p0, LOooO0oO/OooO0o0;->OooO0O0:LOooO0oO/OooO0o;

    iget-object v0, v0, LOooO0oO/OooO0o;->OooO0O0:LOooO0oO/OooO0oO;

    iget-object v0, v0, LOooO0oO/OooO0oO;->OooO00o:LOooO0oO/OooO0oo;

    iget-object v0, v0, LOooO0oO/OooO0oo;->OooO0O0:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    .line 8
    iget-object v0, v0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0o:Landroidx/camera/view/PreviewView;

    .line 9
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    const/4 v2, 0x1

    .line 10
    iput-boolean v2, v1, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooOOOO:Z

    .line 11
    iput v0, v1, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooOOOo:I

    .line 12
    iget-object v0, p0, LOooO0oO/OooO0o0;->OooO0O0:LOooO0oO/OooO0o;

    iget-object v0, v0, LOooO0oO/OooO0o;->OooO0O0:LOooO0oO/OooO0oO;

    iget-object v0, v0, LOooO0oO/OooO0oO;->OooO00o:LOooO0oO/OooO0oo;

    iget-object v1, v0, LOooO0oO/OooO0oo;->OooO0O0:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    .line 13
    iget-object v1, v1, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0oo:Lcom/xtao/barcodescan/view/ScanResultPointView;

    .line 14
    iget-object v2, p0, LOooO0oO/OooO0o0;->OooO00o:Ljava/util/ArrayList;

    iget-object v0, v0, LOooO0oO/OooO0oo;->OooO00o:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v0, v2}, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO00o(Landroid/graphics/Bitmap;Ljava/util/List;)V

    iget-object v0, p0, LOooO0oO/OooO0o0;->OooO0O0:LOooO0oO/OooO0o;

    iget-object v0, v0, LOooO0oO/OooO0o;->OooO0O0:LOooO0oO/OooO0oO;

    iget-object v0, v0, LOooO0oO/OooO0oO;->OooO00o:LOooO0oO/OooO0oo;

    iget-object v0, v0, LOooO0oO/OooO0oo;->OooO0O0:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    .line 15
    iget-object v0, v0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0oo:Lcom/xtao/barcodescan/view/ScanResultPointView;

    const/4 v1, 0x0

    .line 16
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
