.class public final Lcom/g/gysdk/R$styleable;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/g/gysdk/R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "styleable"
.end annotation


# static fields
.field public static gtCustomTheme:[I = null

.field public static gtCustomTheme_gtGifViewStyle:I = 0x0

.field public static gtGifView:[I = null

.field public static gtGifView_gtGif:I = 0x0

.field public static gtGifView_gtPaused:I = 0x1


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    const v0, 0x7f030147

    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Lcom/g/gysdk/R$styleable;->gtCustomTheme:[I

    const v0, 0x7f030146

    const v1, 0x7f030148

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/g/gysdk/R$styleable;->gtGifView:[I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
