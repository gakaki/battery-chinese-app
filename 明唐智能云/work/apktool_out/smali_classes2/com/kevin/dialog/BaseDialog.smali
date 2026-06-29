.class public abstract Lcom/kevin/dialog/BaseDialog;
.super Landroidx/fragment/app/DialogFragment;
.source "BaseDialog.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kevin/dialog/BaseDialog$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0008\n\u0002\u0010\u0015\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000f\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008&\u0018\u0000 72\u00020\u0001:\u00017B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u0003\u001a\u00020\u00002\u0008\u0008\u0001\u0010\u0003\u001a\u00020\u0004J\u000e\u0010\u0015\u001a\u00020\u00002\u0006\u0010\u0005\u001a\u00020\u0006J\u000e\u0010\u0007\u001a\u00020\u00002\u0006\u0010\u0016\u001a\u00020\u0008J\u000e\u0010\t\u001a\u00020\u00002\u0006\u0010\u0016\u001a\u00020\u0008J$\u0010\u0017\u001a\u00020\u00182\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u001a2\u0006\u0010\u001b\u001a\u00020\u001c2\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u001eH&J\u000e\u0010\n\u001a\u00020\u00002\u0006\u0010\n\u001a\u00020\u0008J\u000e\u0010\u000b\u001a\u00020\u00002\u0006\u0010\u000b\u001a\u00020\u0006J\u0010\u0010\u000c\u001a\u00020\u00002\u0008\u0008\u0001\u0010\u000c\u001a\u00020\u0004J\u0010\u0010\u000f\u001a\u00020\u00002\u0008\u0008\u0001\u0010\u000f\u001a\u00020\u0004J\u0012\u0010\u001f\u001a\u00020 2\u0008\u0010!\u001a\u0004\u0018\u00010\"H\u0016J\u0012\u0010#\u001a\u00020$2\u0008\u0010!\u001a\u0004\u0018\u00010\"H\u0016J&\u0010%\u001a\u0004\u0018\u00010\u00182\u0006\u0010\u001b\u001a\u00020\u001c2\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u001e2\u0008\u0010!\u001a\u0004\u0018\u00010\"H\u0016J\u0010\u0010&\u001a\u00020 2\u0006\u0010\'\u001a\u00020\"H\u0016J\u0008\u0010(\u001a\u00020 H\u0016J&\u0010\u0010\u001a\u00020\u00002\u0006\u0010)\u001a\u00020\u00062\u0006\u0010*\u001a\u00020\u00062\u0006\u0010+\u001a\u00020\u00062\u0006\u0010,\u001a\u00020\u0006J\u0006\u0010-\u001a\u00020 J\u0010\u0010.\u001a\u00020\u00062\u0006\u0010/\u001a\u00020\u0006H\u0002J\u0010\u00100\u001a\u00020 2\u0006\u00101\u001a\u00020$H\u0002J\u0018\u00102\u001a\u00020 2\u0006\u00103\u001a\u0002042\u0006\u00105\u001a\u000206H\u0016J\u0010\u0010\u0012\u001a\u00020\u00002\u0008\u0008\u0001\u0010\u0012\u001a\u00020\u0004J\u000e\u0010\u0013\u001a\u00020\u00002\u0006\u0010\u0013\u001a\u00020\u0006J\u000e\u0010\u0014\u001a\u00020\u00002\u0006\u0010\u0014\u001a\u00020\u0006R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0011\u0010\r\u001a\u00020\u00088F\u00a2\u0006\u0006\u001a\u0004\u0008\r\u0010\u000eR\u000e\u0010\u000f\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u00068"
    }
    d2 = {
        "Lcom/kevin/dialog/BaseDialog;",
        "Landroidx/fragment/app/DialogFragment;",
        "()V",
        "alpha",
        "",
        "animStyle",
        "",
        "canceledBack",
        "",
        "canceledOnTouchOutside",
        "dimEnabled",
        "gravity",
        "height",
        "isShowing",
        "()Z",
        "offsetY",
        "padding",
        "",
        "width",
        "x",
        "y",
        "animations",
        "cancel",
        "createView",
        "Landroid/view/View;",
        "context",
        "Landroid/content/Context;",
        "inflater",
        "Landroid/view/LayoutInflater;",
        "container",
        "Landroid/view/ViewGroup;",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onCreateDialog",
        "Landroid/app/Dialog;",
        "onCreateView",
        "onSaveInstanceState",
        "outState",
        "onStart",
        "left",
        "top",
        "right",
        "bottom",
        "remove",
        "scaleValue",
        "pxVal",
        "setDialog",
        "dialog",
        "show",
        "manager",
        "Landroidx/fragment/app/FragmentManager;",
        "tag",
        "",
        "Companion",
        "dialog_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0xd
    }
.end annotation


# static fields
.field public static final Companion:Lcom/kevin/dialog/BaseDialog$Companion;

# The value of this static final field might be set in the static constructor
.field private static final SAVED_ALPHA:Ljava/lang/String; = "SAVED_ALPHA"

# The value of this static final field might be set in the static constructor
.field private static final SAVED_ANIM_STYLE:Ljava/lang/String; = "SAVED_ANIM_STYLE"

# The value of this static final field might be set in the static constructor
.field private static final SAVED_CANCELED_BACK:Ljava/lang/String; = "SAVED_CANCELED_BACK"

# The value of this static final field might be set in the static constructor
.field private static final SAVED_DIM_ENABLED:Ljava/lang/String; = "SAVED_DIM_ENABLED"

# The value of this static final field might be set in the static constructor
.field private static final SAVED_GRAVITY:Ljava/lang/String; = "SAVED_GRAVITY"

# The value of this static final field might be set in the static constructor
.field private static final SAVED_HEIGHT:Ljava/lang/String; = "SAVED_HEIGHT"

# The value of this static final field might be set in the static constructor
.field private static final SAVED_OFFSET_Y:Ljava/lang/String; = "SAVED_OFFSET_Y"

# The value of this static final field might be set in the static constructor
.field private static final SAVED_PADDING:Ljava/lang/String; = "SAVED_PADDING"

# The value of this static final field might be set in the static constructor
.field private static final SAVED_TOUCH_OUT:Ljava/lang/String; = "SAVED_TOUCH_OUT"

# The value of this static final field might be set in the static constructor
.field private static final SAVED_WIDTH:Ljava/lang/String; = "SAVED_WIDTH"

# The value of this static final field might be set in the static constructor
.field private static final SAVED_X:Ljava/lang/String; = "SAVED_X"

# The value of this static final field might be set in the static constructor
.field private static final SAVED_Y:Ljava/lang/String; = "SAVED_Y"


# instance fields
.field private alpha:F

.field private animStyle:I

.field private canceledBack:Z

.field private canceledOnTouchOutside:Z

.field private dimEnabled:Z

.field private gravity:I

.field private height:F

.field private offsetY:F

.field private padding:[I

.field private width:F

.field private x:I

.field private y:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/kevin/dialog/BaseDialog$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/kevin/dialog/BaseDialog$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/kevin/dialog/BaseDialog;->Companion:Lcom/kevin/dialog/BaseDialog$Companion;

    const-string v0, "SAVED_GRAVITY"

    .line 302
    sput-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_GRAVITY:Ljava/lang/String;

    const-string v0, "SAVED_TOUCH_OUT"

    .line 303
    sput-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_TOUCH_OUT:Ljava/lang/String;

    const-string v0, "SAVED_CANCELED_BACK"

    .line 304
    sput-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_CANCELED_BACK:Ljava/lang/String;

    const-string v0, "SAVED_WIDTH"

    .line 305
    sput-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_WIDTH:Ljava/lang/String;

    const-string v0, "SAVED_HEIGHT"

    .line 306
    sput-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_HEIGHT:Ljava/lang/String;

    const-string v0, "SAVED_OFFSET_Y"

    .line 307
    sput-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_OFFSET_Y:Ljava/lang/String;

    const-string v0, "SAVED_PADDING"

    .line 308
    sput-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_PADDING:Ljava/lang/String;

    const-string v0, "SAVED_ANIM_STYLE"

    .line 309
    sput-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_ANIM_STYLE:Ljava/lang/String;

    const-string v0, "SAVED_DIM_ENABLED"

    .line 310
    sput-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_DIM_ENABLED:Ljava/lang/String;

    const-string v0, "SAVED_ALPHA"

    .line 311
    sput-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_ALPHA:Ljava/lang/String;

    const-string v0, "SAVED_X"

    .line 312
    sput-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_X:Ljava/lang/String;

    const-string v0, "SAVED_Y"

    .line 313
    sput-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_Y:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 45
    invoke-direct {p0}, Landroidx/fragment/app/DialogFragment;-><init>()V

    const/16 v0, 0x11

    .line 47
    iput v0, p0, Lcom/kevin/dialog/BaseDialog;->gravity:I

    const/4 v0, 0x1

    .line 48
    iput-boolean v0, p0, Lcom/kevin/dialog/BaseDialog;->canceledOnTouchOutside:Z

    .line 49
    iput-boolean v0, p0, Lcom/kevin/dialog/BaseDialog;->canceledBack:Z

    const v1, 0x3f666666    # 0.9f

    .line 50
    iput v1, p0, Lcom/kevin/dialog/BaseDialog;->width:F

    .line 55
    iput-boolean v0, p0, Lcom/kevin/dialog/BaseDialog;->dimEnabled:Z

    const/high16 v0, 0x3f800000    # 1.0f

    .line 56
    iput v0, p0, Lcom/kevin/dialog/BaseDialog;->alpha:F

    return-void
.end method

.method private final scaleValue(I)I
    .locals 2

    int-to-float p1, p1

    .line 294
    invoke-virtual {p0}, Lcom/kevin/dialog/BaseDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    const-string v1, "context!!"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "context!!.resources"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x2

    .line 292
    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method private final setDialog(Landroid/app/Dialog;)V
    .locals 8

    .line 126
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-nez p1, :cond_0

    .line 127
    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    const v0, 0x106000d

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 128
    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 129
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 130
    invoke-virtual {p0}, Lcom/kevin/dialog/BaseDialog;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    if-nez v2, :cond_1

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_1
    const-string v3, "activity!!"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Landroidx/fragment/app/FragmentActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    const-string v3, "activity!!.windowManager"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 131
    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v2, v2

    iget v3, p0, Lcom/kevin/dialog/BaseDialog;->width:F

    mul-float v2, v2, v3

    float-to-int v2, v2

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 132
    iget v2, p0, Lcom/kevin/dialog/BaseDialog;->height:F

    const/4 v3, 0x0

    int-to-float v4, v3

    cmpl-float v2, v2, v4

    if-lez v2, :cond_2

    .line 133
    iget v2, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v2, v2

    iget v4, p0, Lcom/kevin/dialog/BaseDialog;->height:F

    mul-float v2, v2, v4

    float-to-int v2, v2

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 135
    :cond_2
    iget v2, p0, Lcom/kevin/dialog/BaseDialog;->gravity:I

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 136
    iget v2, p0, Lcom/kevin/dialog/BaseDialog;->x:I

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 137
    iget v2, p0, Lcom/kevin/dialog/BaseDialog;->y:I

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 138
    iget v2, p0, Lcom/kevin/dialog/BaseDialog;->offsetY:F

    const/4 v4, 0x0

    cmpg-float v2, v2, v4

    if-eqz v2, :cond_3

    .line 139
    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v1, v1

    iget v2, p0, Lcom/kevin/dialog/BaseDialog;->offsetY:F

    mul-float v1, v1, v2

    float-to-int v1, v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 142
    :cond_3
    iget-object v1, p0, Lcom/kevin/dialog/BaseDialog;->padding:[I

    const/4 v2, 0x2

    if-eqz v1, :cond_5

    if-nez v1, :cond_4

    .line 143
    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_4
    const/4 v4, -0x1

    .line 144
    iput v4, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 145
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v4

    .line 146
    aget v3, v1, v3

    invoke-direct {p0, v3}, Lcom/kevin/dialog/BaseDialog;->scaleValue(I)I

    move-result v3

    const/4 v5, 0x1

    aget v5, v1, v5

    invoke-direct {p0, v5}, Lcom/kevin/dialog/BaseDialog;->scaleValue(I)I

    move-result v5

    .line 147
    aget v6, v1, v2

    invoke-direct {p0, v6}, Lcom/kevin/dialog/BaseDialog;->scaleValue(I)I

    move-result v6

    const/4 v7, 0x3

    aget v1, v1, v7

    invoke-direct {p0, v1}, Lcom/kevin/dialog/BaseDialog;->scaleValue(I)I

    move-result v1

    .line 145
    invoke-virtual {v4, v3, v5, v6, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 151
    :cond_5
    iget v1, p0, Lcom/kevin/dialog/BaseDialog;->animStyle:I

    if-eqz v1, :cond_6

    .line 152
    invoke-virtual {p1, v1}, Landroid/view/Window;->setWindowAnimations(I)V

    .line 155
    :cond_6
    iget-boolean v1, p0, Lcom/kevin/dialog/BaseDialog;->dimEnabled:Z

    if-eqz v1, :cond_7

    .line 156
    invoke-virtual {p1, v2}, Landroid/view/Window;->addFlags(I)V

    goto :goto_0

    .line 158
    :cond_7
    invoke-virtual {p1, v2}, Landroid/view/Window;->clearFlags(I)V

    .line 160
    :goto_0
    invoke-virtual {p1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method


# virtual methods
.method public final alpha(F)Lcom/kevin/dialog/BaseDialog;
    .locals 0

    .line 277
    iput p1, p0, Lcom/kevin/dialog/BaseDialog;->alpha:F

    return-object p0
.end method

.method public final animations(I)Lcom/kevin/dialog/BaseDialog;
    .locals 0

    .line 257
    iput p1, p0, Lcom/kevin/dialog/BaseDialog;->animStyle:I

    return-object p0
.end method

.method public final canceledBack(Z)Lcom/kevin/dialog/BaseDialog;
    .locals 0

    .line 204
    iput-boolean p1, p0, Lcom/kevin/dialog/BaseDialog;->canceledBack:Z

    return-object p0
.end method

.method public final canceledOnTouchOutside(Z)Lcom/kevin/dialog/BaseDialog;
    .locals 0

    .line 194
    iput-boolean p1, p0, Lcom/kevin/dialog/BaseDialog;->canceledOnTouchOutside:Z

    return-object p0
.end method

.method public abstract createView(Landroid/content/Context;Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;
.end method

.method public final dimEnabled(Z)Lcom/kevin/dialog/BaseDialog;
    .locals 0

    .line 267
    iput-boolean p1, p0, Lcom/kevin/dialog/BaseDialog;->dimEnabled:Z

    return-object p0
.end method

.method public final gravity(I)Lcom/kevin/dialog/BaseDialog;
    .locals 0

    .line 184
    iput p1, p0, Lcom/kevin/dialog/BaseDialog;->gravity:I

    return-object p0
.end method

.method public final height(F)Lcom/kevin/dialog/BaseDialog;
    .locals 0

    .line 224
    iput p1, p0, Lcom/kevin/dialog/BaseDialog;->height:F

    return-object p0
.end method

.method public final isShowing()Z
    .locals 2

    .line 61
    invoke-virtual {p0}, Lcom/kevin/dialog/BaseDialog;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/kevin/dialog/BaseDialog;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    const-string v1, "dialog"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final offsetY(F)Lcom/kevin/dialog/BaseDialog;
    .locals 0

    .line 234
    iput p1, p0, Lcom/kevin/dialog/BaseDialog;->offsetY:F

    return-object p0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 64
    invoke-super {p0, p1}, Landroidx/fragment/app/DialogFragment;->onCreate(Landroid/os/Bundle;)V

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 66
    invoke-virtual {p0, v0, v1}, Lcom/kevin/dialog/BaseDialog;->setStyle(II)V

    if-eqz p1, :cond_0

    .line 68
    sget-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_GRAVITY:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/kevin/dialog/BaseDialog;->gravity:I

    .line 69
    sget-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_TOUCH_OUT:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/kevin/dialog/BaseDialog;->canceledOnTouchOutside:Z

    .line 70
    sget-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_CANCELED_BACK:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/kevin/dialog/BaseDialog;->canceledBack:Z

    .line 71
    sget-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_WIDTH:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    move-result v0

    iput v0, p0, Lcom/kevin/dialog/BaseDialog;->width:F

    .line 72
    sget-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_HEIGHT:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    move-result v0

    iput v0, p0, Lcom/kevin/dialog/BaseDialog;->height:F

    .line 73
    sget-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_OFFSET_Y:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    move-result v0

    iput v0, p0, Lcom/kevin/dialog/BaseDialog;->offsetY:F

    .line 74
    sget-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_PADDING:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/kevin/dialog/BaseDialog;->padding:[I

    .line 75
    sget-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_ANIM_STYLE:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/kevin/dialog/BaseDialog;->animStyle:I

    .line 76
    sget-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_DIM_ENABLED:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/kevin/dialog/BaseDialog;->dimEnabled:Z

    .line 77
    sget-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_ALPHA:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    move-result v0

    iput v0, p0, Lcom/kevin/dialog/BaseDialog;->alpha:F

    .line 78
    sget-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_X:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/kevin/dialog/BaseDialog;->x:I

    .line 79
    sget-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_Y:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/kevin/dialog/BaseDialog;->y:I

    :cond_0
    return-void
.end method

.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 3

    .line 102
    invoke-super {p0, p1}, Landroidx/fragment/app/DialogFragment;->onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;

    move-result-object p1

    const-string v0, "super.onCreateDialog(savedInstanceState)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 103
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 104
    :cond_0
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/Window;->requestFeature(I)Z

    :cond_1
    return-object p1
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    const-string p3, "inflater"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 109
    invoke-virtual {p0}, Lcom/kevin/dialog/BaseDialog;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p0, p3, p1, p2}, Lcom/kevin/dialog/BaseDialog;->createView(Landroid/content/Context;Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 110
    iget p2, p0, Lcom/kevin/dialog/BaseDialog;->alpha:F

    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    return-object p1
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "outState"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 84
    invoke-super {p0, p1}, Landroidx/fragment/app/DialogFragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 85
    sget-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_GRAVITY:Ljava/lang/String;

    iget v1, p0, Lcom/kevin/dialog/BaseDialog;->gravity:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 86
    sget-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_TOUCH_OUT:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/kevin/dialog/BaseDialog;->canceledOnTouchOutside:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 87
    sget-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_CANCELED_BACK:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/kevin/dialog/BaseDialog;->canceledBack:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 88
    sget-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_WIDTH:Ljava/lang/String;

    iget v1, p0, Lcom/kevin/dialog/BaseDialog;->width:F

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 89
    sget-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_HEIGHT:Ljava/lang/String;

    iget v1, p0, Lcom/kevin/dialog/BaseDialog;->height:F

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 90
    sget-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_OFFSET_Y:Ljava/lang/String;

    iget v1, p0, Lcom/kevin/dialog/BaseDialog;->offsetY:F

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 91
    iget-object v0, p0, Lcom/kevin/dialog/BaseDialog;->padding:[I

    if-eqz v0, :cond_0

    .line 92
    sget-object v1, Lcom/kevin/dialog/BaseDialog;->SAVED_PADDING:Ljava/lang/String;

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putIntArray(Ljava/lang/String;[I)V

    .line 94
    :cond_0
    sget-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_ANIM_STYLE:Ljava/lang/String;

    iget v1, p0, Lcom/kevin/dialog/BaseDialog;->animStyle:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 95
    sget-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_DIM_ENABLED:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/kevin/dialog/BaseDialog;->dimEnabled:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 96
    sget-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_ALPHA:Ljava/lang/String;

    iget v1, p0, Lcom/kevin/dialog/BaseDialog;->alpha:F

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 97
    sget-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_X:Ljava/lang/String;

    iget v1, p0, Lcom/kevin/dialog/BaseDialog;->x:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 98
    sget-object v0, Lcom/kevin/dialog/BaseDialog;->SAVED_Y:Ljava/lang/String;

    iget v1, p0, Lcom/kevin/dialog/BaseDialog;->y:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 115
    invoke-virtual {p0}, Lcom/kevin/dialog/BaseDialog;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 117
    iget-boolean v1, p0, Lcom/kevin/dialog/BaseDialog;->canceledOnTouchOutside:Z

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 118
    iget-boolean v1, p0, Lcom/kevin/dialog/BaseDialog;->canceledBack:Z

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 119
    invoke-direct {p0, v0}, Lcom/kevin/dialog/BaseDialog;->setDialog(Landroid/app/Dialog;)V

    .line 121
    :cond_0
    invoke-super {p0}, Landroidx/fragment/app/DialogFragment;->onStart()V

    return-void
.end method

.method public final padding(IIII)Lcom/kevin/dialog/BaseDialog;
    .locals 2

    const/4 v0, 0x4

    new-array v0, v0, [I

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x1

    aput p2, v0, p1

    const/4 p1, 0x2

    aput p3, v0, p1

    const/4 p1, 0x3

    aput p4, v0, p1

    .line 247
    iput-object v0, p0, Lcom/kevin/dialog/BaseDialog;->padding:[I

    return-object p0
.end method

.method public final remove()V
    .locals 3

    .line 173
    invoke-virtual {p0}, Lcom/kevin/dialog/BaseDialog;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_1

    .line 174
    move-object v2, p0

    check-cast v2, Landroidx/fragment/app/Fragment;

    invoke-virtual {v0, v2}, Landroidx/fragment/app/FragmentTransaction;->remove(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    :cond_1
    if-eqz v0, :cond_2

    .line 175
    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    :cond_2
    return-void
.end method

.method public show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V
    .locals 1

    const-string v0, "manager"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tag"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 164
    invoke-virtual {p0}, Lcom/kevin/dialog/BaseDialog;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    .line 165
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    const-string v0, "manager.beginTransaction()"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x1001

    .line 166
    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentTransaction;->setTransition(I)Landroidx/fragment/app/FragmentTransaction;

    .line 167
    move-object v0, p0

    check-cast v0, Landroidx/fragment/app/Fragment;

    invoke-virtual {p1, v0, p2}, Landroidx/fragment/app/FragmentTransaction;->add(Landroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 168
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commitAllowingStateLoss()I

    :cond_0
    return-void
.end method

.method public final width(F)Lcom/kevin/dialog/BaseDialog;
    .locals 0

    .line 214
    iput p1, p0, Lcom/kevin/dialog/BaseDialog;->width:F

    return-object p0
.end method

.method public final x(I)Lcom/kevin/dialog/BaseDialog;
    .locals 0

    .line 282
    iput p1, p0, Lcom/kevin/dialog/BaseDialog;->x:I

    return-object p0
.end method

.method public final y(I)Lcom/kevin/dialog/BaseDialog;
    .locals 0

    .line 287
    iput p1, p0, Lcom/kevin/dialog/BaseDialog;->y:I

    return-object p0
.end method
