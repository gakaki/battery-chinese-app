.class public final Lio/dcloud/feature/barcode2/view/ViewfinderResultPointCallback;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dcloud/zxing2/ResultPointCallback;


# instance fields
.field private final viewfinderView:Lio/dcloud/feature/barcode2/view/ViewfinderView;


# direct methods
.method public constructor <init>(Lio/dcloud/feature/barcode2/view/ViewfinderView;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/dcloud/feature/barcode2/view/ViewfinderResultPointCallback;->viewfinderView:Lio/dcloud/feature/barcode2/view/ViewfinderView;

    return-void
.end method


# virtual methods
.method public foundPossibleResultPoint(Lcom/dcloud/zxing2/ResultPoint;)V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/barcode2/view/ViewfinderResultPointCallback;->viewfinderView:Lio/dcloud/feature/barcode2/view/ViewfinderView;

    .line 1
    invoke-virtual {v0, p1}, Lio/dcloud/feature/barcode2/view/ViewfinderView;->addPossibleResultPoint(Lcom/dcloud/zxing2/ResultPoint;)V

    return-void
.end method
