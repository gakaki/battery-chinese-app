.class public final Lcom/dcloud/zxing2/pdf417/encoder/BarcodeMatrix;
.super Ljava/lang/Object;


# instance fields
.field private currentRow:I

.field private final height:I

.field private final matrix:[Lcom/dcloud/zxing2/pdf417/encoder/BarcodeRow;

.field private final width:I


# direct methods
.method constructor <init>(II)V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-array v0, p1, [Lcom/dcloud/zxing2/pdf417/encoder/BarcodeRow;

    iput-object v0, p0, Lcom/dcloud/zxing2/pdf417/encoder/BarcodeMatrix;->matrix:[Lcom/dcloud/zxing2/pdf417/encoder/BarcodeRow;

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    iget-object v1, p0, Lcom/dcloud/zxing2/pdf417/encoder/BarcodeMatrix;->matrix:[Lcom/dcloud/zxing2/pdf417/encoder/BarcodeRow;

    .line 5
    new-instance v2, Lcom/dcloud/zxing2/pdf417/encoder/BarcodeRow;

    add-int/lit8 v3, p2, 0x4

    mul-int/lit8 v3, v3, 0x11

    add-int/lit8 v3, v3, 0x1

    invoke-direct {v2, v3}, Lcom/dcloud/zxing2/pdf417/encoder/BarcodeRow;-><init>(I)V

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    mul-int/lit8 p2, p2, 0x11

    iput p2, p0, Lcom/dcloud/zxing2/pdf417/encoder/BarcodeMatrix;->width:I

    iput p1, p0, Lcom/dcloud/zxing2/pdf417/encoder/BarcodeMatrix;->height:I

    const/4 p1, -0x1

    iput p1, p0, Lcom/dcloud/zxing2/pdf417/encoder/BarcodeMatrix;->currentRow:I

    return-void
.end method


# virtual methods
.method getCurrentRow()Lcom/dcloud/zxing2/pdf417/encoder/BarcodeRow;
    .locals 2

    iget-object v0, p0, Lcom/dcloud/zxing2/pdf417/encoder/BarcodeMatrix;->matrix:[Lcom/dcloud/zxing2/pdf417/encoder/BarcodeRow;

    iget v1, p0, Lcom/dcloud/zxing2/pdf417/encoder/BarcodeMatrix;->currentRow:I

    .line 1
    aget-object v0, v0, v1

    return-object v0
.end method

.method public getMatrix()[[B
    .locals 1

    const/4 v0, 0x1

    .line 1
    invoke-virtual {p0, v0, v0}, Lcom/dcloud/zxing2/pdf417/encoder/BarcodeMatrix;->getScaledMatrix(II)[[B

    move-result-object v0

    return-object v0
.end method

.method public getScaledMatrix(II)[[B
    .locals 6

    iget v0, p0, Lcom/dcloud/zxing2/pdf417/encoder/BarcodeMatrix;->height:I

    mul-int v0, v0, p2

    iget v1, p0, Lcom/dcloud/zxing2/pdf417/encoder/BarcodeMatrix;->width:I

    mul-int v1, v1, p1

    filled-new-array {v0, v1}, [I

    move-result-object v1

    .line 1
    sget-object v2, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    sub-int v3, v0, v2

    add-int/lit8 v3, v3, -0x1

    iget-object v4, p0, Lcom/dcloud/zxing2/pdf417/encoder/BarcodeMatrix;->matrix:[Lcom/dcloud/zxing2/pdf417/encoder/BarcodeRow;

    .line 4
    div-int v5, v2, p2

    aget-object v4, v4, v5

    invoke-virtual {v4, p1}, Lcom/dcloud/zxing2/pdf417/encoder/BarcodeRow;->getScaledRow(I)[B

    move-result-object v4

    aput-object v4, v1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method set(IIB)V
    .locals 1

    iget-object v0, p0, Lcom/dcloud/zxing2/pdf417/encoder/BarcodeMatrix;->matrix:[Lcom/dcloud/zxing2/pdf417/encoder/BarcodeRow;

    .line 1
    aget-object p2, v0, p2

    invoke-virtual {p2, p1, p3}, Lcom/dcloud/zxing2/pdf417/encoder/BarcodeRow;->set(IB)V

    return-void
.end method

.method startRow()V
    .locals 1

    iget v0, p0, Lcom/dcloud/zxing2/pdf417/encoder/BarcodeMatrix;->currentRow:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/dcloud/zxing2/pdf417/encoder/BarcodeMatrix;->currentRow:I

    return-void
.end method
