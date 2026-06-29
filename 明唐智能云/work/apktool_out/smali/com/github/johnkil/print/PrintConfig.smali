.class public Lcom/github/johnkil/print/PrintConfig;
.super Ljava/lang/Object;
.source "PrintConfig.java"


# static fields
.field private static sInstance:Lcom/github/johnkil/print/PrintConfig;


# instance fields
.field private final mFont:Landroid/graphics/Typeface;

.field private final mIsFontSet:Z


# direct methods
.method private constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 59
    invoke-direct {p0, v0}, Lcom/github/johnkil/print/PrintConfig;-><init>(Landroid/graphics/Typeface;)V

    return-void
.end method

.method private constructor <init>(Landroid/graphics/Typeface;)V
    .locals 0

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    iput-object p1, p0, Lcom/github/johnkil/print/PrintConfig;->mFont:Landroid/graphics/Typeface;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 64
    :goto_0
    iput-boolean p1, p0, Lcom/github/johnkil/print/PrintConfig;->mIsFontSet:Z

    return-void
.end method

.method static get()Lcom/github/johnkil/print/PrintConfig;
    .locals 1

    .line 49
    sget-object v0, Lcom/github/johnkil/print/PrintConfig;->sInstance:Lcom/github/johnkil/print/PrintConfig;

    if-nez v0, :cond_0

    .line 50
    new-instance v0, Lcom/github/johnkil/print/PrintConfig;

    invoke-direct {v0}, Lcom/github/johnkil/print/PrintConfig;-><init>()V

    sput-object v0, Lcom/github/johnkil/print/PrintConfig;->sInstance:Lcom/github/johnkil/print/PrintConfig;

    .line 51
    :cond_0
    sget-object v0, Lcom/github/johnkil/print/PrintConfig;->sInstance:Lcom/github/johnkil/print/PrintConfig;

    return-object v0
.end method

.method public static initDefault(Landroid/content/res/AssetManager;Ljava/lang/String;)V
    .locals 0

    .line 35
    invoke-static {p0, p1}, Lcom/github/johnkil/print/TypefaceManager;->load(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p0

    .line 36
    invoke-static {p0}, Lcom/github/johnkil/print/PrintConfig;->initDefault(Landroid/graphics/Typeface;)V

    return-void
.end method

.method public static initDefault(Landroid/graphics/Typeface;)V
    .locals 1

    .line 45
    new-instance v0, Lcom/github/johnkil/print/PrintConfig;

    invoke-direct {v0, p0}, Lcom/github/johnkil/print/PrintConfig;-><init>(Landroid/graphics/Typeface;)V

    sput-object v0, Lcom/github/johnkil/print/PrintConfig;->sInstance:Lcom/github/johnkil/print/PrintConfig;

    return-void
.end method


# virtual methods
.method getFont()Landroid/graphics/Typeface;
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/github/johnkil/print/PrintConfig;->mFont:Landroid/graphics/Typeface;

    return-object v0
.end method

.method isFontSet()Z
    .locals 1

    .line 78
    iget-boolean v0, p0, Lcom/github/johnkil/print/PrintConfig;->mIsFontSet:Z

    return v0
.end method
