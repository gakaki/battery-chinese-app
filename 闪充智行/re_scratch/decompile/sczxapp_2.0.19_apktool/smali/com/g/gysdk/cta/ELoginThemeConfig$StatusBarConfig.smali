.class public Lcom/g/gysdk/cta/ELoginThemeConfig$StatusBarConfig;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/g/gysdk/cta/ELoginThemeConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "StatusBarConfig"
.end annotation


# instance fields
.field public isLightColor:Z

.field public navigationBarColor:I

.field public statusBarColor:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/g/gysdk/cta/ELoginThemeConfig$StatusBarConfig;->navigationBarColor:I

    iput v0, p0, Lcom/g/gysdk/cta/ELoginThemeConfig$StatusBarConfig;->statusBarColor:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/g/gysdk/cta/ELoginThemeConfig$StatusBarConfig;->isLightColor:Z

    return-void
.end method
