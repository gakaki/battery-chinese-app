.class Lcom/alibaba/android/bindingx/core/internal/Euler;
.super Ljava/lang/Object;


# static fields
.field private static final DEFAULT_ORDER:Ljava/lang/String; = "XYZ"


# instance fields
.field isEuler:Z

.field order:Ljava/lang/String;

.field x:D

.field y:D

.field z:D


# direct methods
.method constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/alibaba/android/bindingx/core/internal/Euler;->isEuler:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/alibaba/android/bindingx/core/internal/Euler;->x:D

    iput-wide v0, p0, Lcom/alibaba/android/bindingx/core/internal/Euler;->y:D

    iput-wide v0, p0, Lcom/alibaba/android/bindingx/core/internal/Euler;->z:D

    return-void
.end method


# virtual methods
.method setValue(DDDLjava/lang/String;)V
    .locals 0

    iput-wide p1, p0, Lcom/alibaba/android/bindingx/core/internal/Euler;->x:D

    iput-wide p3, p0, Lcom/alibaba/android/bindingx/core/internal/Euler;->y:D

    iput-wide p5, p0, Lcom/alibaba/android/bindingx/core/internal/Euler;->z:D

    invoke-static {p7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p7, "XYZ"

    :cond_0
    iput-object p7, p0, Lcom/alibaba/android/bindingx/core/internal/Euler;->order:Ljava/lang/String;

    return-void
.end method
