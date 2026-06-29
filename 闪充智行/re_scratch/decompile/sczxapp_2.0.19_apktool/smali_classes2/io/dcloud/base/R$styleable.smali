.class public final Lio/dcloud/base/R$styleable;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/base/R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "styleable"
.end annotation


# static fields
.field public static ActionSheet:[I = null

.field public static ActionSheet_actionSheetBackground:I = 0x0

.field public static ActionSheet_actionSheetPadding:I = 0x1

.field public static ActionSheet_actionSheetTextSize:I = 0x2

.field public static ActionSheet_cancelButtonBackground:I = 0x3

.field public static ActionSheet_cancelButtonMarginTop:I = 0x4

.field public static ActionSheet_cancelButtonTextColor:I = 0x5

.field public static ActionSheet_destructiveButtonTextColor:I = 0x6

.field public static ActionSheet_otherButtonBottomBackground:I = 0x7

.field public static ActionSheet_otherButtonMiddleBackground:I = 0x8

.field public static ActionSheet_otherButtonSingleBackground:I = 0x9

.field public static ActionSheet_otherButtonSpacing:I = 0xa

.field public static ActionSheet_otherButtonTextColor:I = 0xb

.field public static ActionSheet_otherButtonTitleBackground:I = 0xc

.field public static ActionSheet_otherButtonTopBackground:I = 0xd

.field public static ActionSheet_titleButtonTextColor:I = 0xe

.field public static ActionSheets:[I = null

.field public static ActionSheets_actionSheetStyle:I = 0x0

.field public static GIFVIEW:[I = null

.field public static GIFVIEW_authPlay:I = 0x0

.field public static GIFVIEW_gifSrc:I = 0x1

.field public static GIFVIEW_playCount:I = 0x2

.field public static IMGColorRadio:[I = null

.field public static IMGColorRadio_image_color:I = 0x0

.field public static IMGColorRadio_image_stroke_color:I = 0x1


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    const/16 v0, 0xf

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lio/dcloud/base/R$styleable;->ActionSheet:[I

    const v0, 0x7f030024

    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Lio/dcloud/base/R$styleable;->ActionSheets:[I

    const v0, 0x7f030144

    const v1, 0x7f0301ea

    const v2, 0x7f030037

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lio/dcloud/base/R$styleable;->GIFVIEW:[I

    const v0, 0x7f030165

    const v1, 0x7f030168

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Lio/dcloud/base/R$styleable;->IMGColorRadio:[I

    return-void

    :array_0
    .array-data 4
        0x7f030022
        0x7f030023
        0x7f030025
        0x7f030076
        0x7f030077
        0x7f030078
        0x7f0300ec
        0x7f0301d2
        0x7f0301d3
        0x7f0301d4
        0x7f0301d5
        0x7f0301d6
        0x7f0301d7
        0x7f0301d8
        0x7f0302a5
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
