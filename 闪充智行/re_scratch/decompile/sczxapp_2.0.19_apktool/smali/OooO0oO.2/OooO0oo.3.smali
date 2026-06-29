.class public final LOooO0oO/OooO0oo;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic OooO00o:Landroid/graphics/Bitmap;

.field public final synthetic OooO0O0:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;


# direct methods
.method public constructor <init>(Lcom/xtao/barcodescan/ui/ScanPreviewActivity;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 1
    iput-object p1, p0, LOooO0oO/OooO0oo;->OooO0O0:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    iput-object p2, p0, LOooO0oO/OooO0oo;->OooO00o:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, LOooO0oO/OooO0oo;->OooO00o:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/google/mlkit/vision/common/InputImage;->fromBitmap(Landroid/graphics/Bitmap;I)Lcom/google/mlkit/vision/common/InputImage;

    move-result-object v0

    iget-object v1, p0, LOooO0oO/OooO0oo;->OooO0O0:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    .line 1
    iget-object v1, v1, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0Oo:LOooO0o0/OooO0o0;

    .line 2
    iget-object v1, v1, LOooO0o0/OooO0o0;->OooOO0:LOooO0O0/OooO0Oo;

    .line 3
    iget-object v1, v1, LOooO0O0/OooO0Oo;->OooO0O0:Lcom/google/mlkit/vision/barcode/BarcodeScanner;

    .line 4
    invoke-interface {v1, v0}, Lcom/google/mlkit/vision/barcode/BarcodeScanner;->process(Lcom/google/mlkit/vision/common/InputImage;)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    new-instance v1, LOooO0oO/OooO0oO;

    invoke-direct {v1, p0}, LOooO0oO/OooO0oO;-><init>(LOooO0oO/OooO0oo;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    new-instance v1, LOooO0oO/OooO0Oo;

    invoke-direct {v1}, LOooO0oO/OooO0Oo;-><init>()V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    return-void
.end method
