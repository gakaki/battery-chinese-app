.class public final Lcom/zyao89/view/zloading/R$styleable;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/zyao89/view/zloading/R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "styleable"
.end annotation


# static fields
.field public static final ZLoadingTextView:[I

.field public static final ZLoadingTextView_z_text:I = 0x0

.field public static final ZLoadingView:[I

.field public static final ZLoadingView_z_color:I = 0x0

.field public static final ZLoadingView_z_type:I = 0x1


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, 0x0

    const v2, 0x7f040342

    aput v2, v0, v1

    sput-object v0, Lcom/zyao89/view/zloading/R$styleable;->ZLoadingTextView:[I

    const/4 v0, 0x2

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/zyao89/view/zloading/R$styleable;->ZLoadingView:[I

    return-void

    :array_0
    .array-data 4
        0x7f040341
        0x7f040343
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
