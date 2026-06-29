.class public final Landroidx/camera/view/R$styleable;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/camera/view/R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "styleable"
.end annotation


# static fields
.field public static CameraView:[I = null

.field public static CameraView_captureMode:I = 0x0

.field public static CameraView_flash:I = 0x1

.field public static CameraView_lensFacing:I = 0x2

.field public static CameraView_pinchToZoomEnabled:I = 0x3

.field public static CameraView_scaleType:I = 0x4

.field public static PreviewView:[I = null

.field public static PreviewView_implementationMode:I = 0x0

.field public static PreviewView_scaleType:I = 0x1


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    const v0, 0x7f030079

    const v1, 0x7f030132

    const v2, 0x7f030198

    const v3, 0x7f0301e7

    const v4, 0x7f030224

    filled-new-array {v0, v1, v2, v3, v4}, [I

    move-result-object v0

    sput-object v0, Landroidx/camera/view/R$styleable;->CameraView:[I

    const v0, 0x7f030169

    filled-new-array {v0, v4}, [I

    move-result-object v0

    sput-object v0, Landroidx/camera/view/R$styleable;->PreviewView:[I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
