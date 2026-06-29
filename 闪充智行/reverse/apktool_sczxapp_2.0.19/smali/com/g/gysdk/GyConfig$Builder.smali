.class public Lcom/g/gysdk/GyConfig$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/g/gysdk/GyConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private final a:Landroid/content/Context;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;

.field private h:Ljava/lang/String;

.field private i:Z

.field private j:Z

.field private k:Lcom/g/gysdk/GyCallBack;

.field private l:Z


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/g/gysdk/GyConfig$Builder;->a:Landroid/content/Context;

    sget-boolean p1, Lcom/g/gysdk/a/t;->a:Z

    iput-boolean p1, p0, Lcom/g/gysdk/GyConfig$Builder;->j:Z

    sget-boolean p1, Lcom/g/gysdk/a/ao;->b:Z

    iput-boolean p1, p0, Lcom/g/gysdk/GyConfig$Builder;->i:Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/g/gysdk/GyConfig$Builder;->l:Z

    return-void
.end method

.method static synthetic a(Lcom/g/gysdk/GyConfig$Builder;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/GyConfig$Builder;->a:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic b(Lcom/g/gysdk/GyConfig$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/GyConfig$Builder;->b:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic c(Lcom/g/gysdk/GyConfig$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/GyConfig$Builder;->c:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic d(Lcom/g/gysdk/GyConfig$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/GyConfig$Builder;->d:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic e(Lcom/g/gysdk/GyConfig$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/GyConfig$Builder;->e:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic f(Lcom/g/gysdk/GyConfig$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/GyConfig$Builder;->f:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic g(Lcom/g/gysdk/GyConfig$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/GyConfig$Builder;->g:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic h(Lcom/g/gysdk/GyConfig$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/GyConfig$Builder;->h:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic i(Lcom/g/gysdk/GyConfig$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/g/gysdk/GyConfig$Builder;->i:Z

    return p0
.end method

.method static synthetic j(Lcom/g/gysdk/GyConfig$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/g/gysdk/GyConfig$Builder;->j:Z

    return p0
.end method

.method static synthetic k(Lcom/g/gysdk/GyConfig$Builder;)Lcom/g/gysdk/GyCallBack;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/GyConfig$Builder;->k:Lcom/g/gysdk/GyCallBack;

    return-object p0
.end method

.method static synthetic l(Lcom/g/gysdk/GyConfig$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/g/gysdk/GyConfig$Builder;->l:Z

    return p0
.end method


# virtual methods
.method public build()Lcom/g/gysdk/GyConfig;
    .locals 1

    new-instance v0, Lcom/g/gysdk/GyConfig;

    invoke-direct {v0, p0}, Lcom/g/gysdk/GyConfig;-><init>(Lcom/g/gysdk/GyConfig$Builder;)V

    return-object v0
.end method

.method public callBack(Lcom/g/gysdk/GyCallBack;)Lcom/g/gysdk/GyConfig$Builder;
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/GyConfig$Builder;->k:Lcom/g/gysdk/GyCallBack;

    return-object p0
.end method

.method public channel(Ljava/lang/String;)Lcom/g/gysdk/GyConfig$Builder;
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/GyConfig$Builder;->h:Ljava/lang/String;

    return-object p0
.end method

.method public debug(Z)Lcom/g/gysdk/GyConfig$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/g/gysdk/GyConfig$Builder;->i:Z

    return-object p0
.end method

.method public eLoginDebug(Z)Lcom/g/gysdk/GyConfig$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/g/gysdk/GyConfig$Builder;->j:Z

    return-object p0
.end method

.method public preLoginUseCache(Z)Lcom/g/gysdk/GyConfig$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/g/gysdk/GyConfig$Builder;->l:Z

    return-object p0
.end method
