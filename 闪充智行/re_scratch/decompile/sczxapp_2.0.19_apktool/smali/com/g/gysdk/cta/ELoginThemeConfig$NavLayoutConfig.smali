.class public Lcom/g/gysdk/cta/ELoginThemeConfig$NavLayoutConfig;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/g/gysdk/cta/ELoginThemeConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NavLayoutConfig"
.end annotation


# instance fields
.field public authNavGone:Z

.field public authNavHeight:I

.field public authNavTransparent:Z

.field public navColor:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, -0xc68c01

    iput v0, p0, Lcom/g/gysdk/cta/ELoginThemeConfig$NavLayoutConfig;->navColor:I

    const/16 v0, 0x31

    iput v0, p0, Lcom/g/gysdk/cta/ELoginThemeConfig$NavLayoutConfig;->authNavHeight:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/g/gysdk/cta/ELoginThemeConfig$NavLayoutConfig;->authNavTransparent:Z

    iput-boolean v0, p0, Lcom/g/gysdk/cta/ELoginThemeConfig$NavLayoutConfig;->authNavGone:Z

    return-void
.end method
