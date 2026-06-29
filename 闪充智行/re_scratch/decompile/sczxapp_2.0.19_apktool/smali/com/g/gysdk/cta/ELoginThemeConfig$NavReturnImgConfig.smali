.class public Lcom/g/gysdk/cta/ELoginThemeConfig$NavReturnImgConfig;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/g/gysdk/cta/ELoginThemeConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NavReturnImgConfig"
.end annotation


# instance fields
.field public navReturnHeight:I

.field public navReturnImgHidden:Z

.field public navReturnImgOffsetX:I

.field public navReturnImgPath:Ljava/lang/String;

.field public navReturnWidth:I

.field public returnImgCenterInVertical:Z

.field public returnImgOffsetY:I


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "gy_one_login_ic_chevron_left_black"

    iput-object v0, p0, Lcom/g/gysdk/cta/ELoginThemeConfig$NavReturnImgConfig;->navReturnImgPath:Ljava/lang/String;

    const/16 v0, 0x18

    iput v0, p0, Lcom/g/gysdk/cta/ELoginThemeConfig$NavReturnImgConfig;->navReturnHeight:I

    iput v0, p0, Lcom/g/gysdk/cta/ELoginThemeConfig$NavReturnImgConfig;->navReturnWidth:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/g/gysdk/cta/ELoginThemeConfig$NavReturnImgConfig;->navReturnImgHidden:Z

    const/16 v1, 0xc

    iput v1, p0, Lcom/g/gysdk/cta/ELoginThemeConfig$NavReturnImgConfig;->navReturnImgOffsetX:I

    iput v0, p0, Lcom/g/gysdk/cta/ELoginThemeConfig$NavReturnImgConfig;->returnImgOffsetY:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/g/gysdk/cta/ELoginThemeConfig$NavReturnImgConfig;->returnImgCenterInVertical:Z

    return-void
.end method
