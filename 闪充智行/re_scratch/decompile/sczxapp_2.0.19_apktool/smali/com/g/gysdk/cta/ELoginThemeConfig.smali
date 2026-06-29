.class public Lcom/g/gysdk/cta/ELoginThemeConfig;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;,
        Lcom/g/gysdk/cta/ELoginThemeConfig$NavReturnImgConfig;,
        Lcom/g/gysdk/cta/ELoginThemeConfig$NavLayoutConfig;,
        Lcom/g/gysdk/cta/ELoginThemeConfig$StatusBarConfig;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private a:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;


# direct methods
.method private constructor <init>(Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/g/gysdk/cta/ELoginThemeConfig;->a:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    return-void
.end method

.method synthetic constructor <init>(Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;Lcom/g/gysdk/cta/ELoginThemeConfig$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/g/gysdk/cta/ELoginThemeConfig;-><init>(Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;)V

    return-void
.end method


# virtual methods
.method public getBuilder()Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/cta/ELoginThemeConfig;->a:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    return-object v0
.end method
