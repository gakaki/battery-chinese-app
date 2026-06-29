.class public final LOooO0O0/OooO0OO;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/google/android/gms/tasks/OnSuccessListener;


# instance fields
.field public final synthetic OooO00o:Landroid/graphics/Bitmap;

.field public final synthetic OooO0O0:LOooO0O0/OooO0Oo;


# direct methods
.method public constructor <init>(LOooO0O0/OooO0Oo;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 1
    iput-object p1, p0, LOooO0O0/OooO0OO;->OooO0O0:LOooO0O0/OooO0Oo;

    iput-object p2, p0, LOooO0O0/OooO0OO;->OooO00o:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onSuccess(Ljava/lang/Object;)V
    .locals 5

    check-cast p1, Ljava/util/List;

    .line 1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, LOooO0O0/OooO0OO;->OooO0O0:LOooO0O0/OooO0Oo;

    .line 2
    iget-boolean v0, v0, LOooO0O0/OooO0Oo;->OooO0OO:Z

    if-nez v0, :cond_1

    :goto_0
    return-void

    .line 3
    :cond_1
    iget-object v0, p0, LOooO0O0/OooO0OO;->OooO0O0:LOooO0O0/OooO0Oo;

    const/4 v1, 0x0

    .line 4
    iput-boolean v1, v0, LOooO0O0/OooO0Oo;->OooO0OO:Z

    .line 5
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/mlkit/vision/barcode/common/Barcode;

    invoke-virtual {v2}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getDisplayValue()Ljava/lang/String;

    invoke-virtual {v2}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getRawValue()Ljava/lang/String;

    sget-object v3, Lcom/xtao/barcodescan/module/BarcodeScan;->codeFormats:Ljava/util/HashSet;

    invoke-virtual {v3}, Ljava/util/HashSet;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    sget-object v3, Lcom/xtao/barcodescan/module/BarcodeScan;->codeFormats:Ljava/util/HashSet;

    invoke-virtual {v2}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getFormat()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    sget-object v1, Lcom/xtao/barcodescan/module/BarcodeScan;->codeFormats:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, LOooO0O0/OooO0OO;->OooO0O0:LOooO0O0/OooO0Oo;

    .line 6
    iget-object p1, p1, LOooO0O0/OooO0Oo;->OooO00o:LOooO0OO/OooO00o;

    if-eqz p1, :cond_6

    .line 7
    iget-object v1, p0, LOooO0O0/OooO0OO;->OooO00o:Landroid/graphics/Bitmap;

    invoke-interface {p1, v1, v0}, LOooO0OO/OooO00o;->OooO00o(Landroid/graphics/Bitmap;Ljava/util/List;)V

    goto :goto_2

    :cond_4
    iget-object p1, p0, LOooO0O0/OooO0OO;->OooO0O0:LOooO0O0/OooO0Oo;

    const/4 v0, 0x1

    .line 8
    iput-boolean v0, p1, LOooO0O0/OooO0Oo;->OooO0OO:Z

    return-void

    .line 9
    :cond_5
    iget-object v1, p0, LOooO0O0/OooO0OO;->OooO0O0:LOooO0O0/OooO0Oo;

    .line 10
    iget-object v1, v1, LOooO0O0/OooO0Oo;->OooO00o:LOooO0OO/OooO00o;

    if-eqz v1, :cond_6

    .line 11
    iget-object v2, p0, LOooO0O0/OooO0OO;->OooO00o:Landroid/graphics/Bitmap;

    invoke-interface {v1, v2, p1}, LOooO0OO/OooO00o;->OooO00o(Landroid/graphics/Bitmap;Ljava/util/List;)V

    :cond_6
    :goto_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method
