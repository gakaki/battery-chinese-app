.class public Lcom/ali/telescope/api/Telescope$TelescopeConfig;
.super Ljava/lang/Object;
.source "Telescope.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/api/Telescope;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TelescopeConfig"
.end annotation


# static fields
.field public static channel:Ljava/lang/String; = null

.field public static imei:Ljava/lang/String; = null

.field public static imsi:Ljava/lang/String; = null

.field public static utdid:Ljava/lang/String; = "undefined"


# instance fields
.field public appKey:Ljava/lang/String;

.field private appVersion:Ljava/lang/String;

.field private application:Landroid/app/Application;

.field public isAliyunos:Ljava/lang/Boolean;

.field private isStrictMode:Z

.field private logLevel:I

.field public nameConverter:Lcom/ali/telescope/base/plugin/INameConverter;

.field public packageName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 220
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 222
    iput v0, p0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->logLevel:I

    const/4 v0, 0x0

    .line 223
    iput-boolean v0, p0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->isStrictMode:Z

    const/4 v1, 0x0

    .line 224
    iput-object v1, p0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->application:Landroid/app/Application;

    .line 228
    iput-object v1, p0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->appKey:Ljava/lang/String;

    const-string v2, ""

    .line 232
    iput-object v2, p0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->appVersion:Ljava/lang/String;

    .line 236
    iput-object v1, p0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->packageName:Ljava/lang/String;

    .line 240
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->isAliyunos:Ljava/lang/Boolean;

    return-void
.end method

.method static synthetic access$000(Lcom/ali/telescope/api/Telescope$TelescopeConfig;)Landroid/app/Application;
    .locals 0

    .line 220
    iget-object p0, p0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->application:Landroid/app/Application;

    return-object p0
.end method

.method static synthetic access$100(Lcom/ali/telescope/api/Telescope$TelescopeConfig;)I
    .locals 0

    .line 220
    iget p0, p0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->logLevel:I

    return p0
.end method

.method static synthetic access$200(Lcom/ali/telescope/api/Telescope$TelescopeConfig;)Z
    .locals 0

    .line 220
    iget-boolean p0, p0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->isStrictMode:Z

    return p0
.end method

.method static synthetic access$300(Lcom/ali/telescope/api/Telescope$TelescopeConfig;)V
    .locals 0

    .line 220
    invoke-direct {p0}, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->recycle()V

    return-void
.end method

.method static synthetic access$400(Lcom/ali/telescope/api/Telescope$TelescopeConfig;)Ljava/lang/String;
    .locals 0

    .line 220
    iget-object p0, p0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->appVersion:Ljava/lang/String;

    return-object p0
.end method

.method private recycle()V
    .locals 1

    const/4 v0, 0x0

    .line 322
    iput-object v0, p0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->application:Landroid/app/Application;

    const/4 v0, 0x1

    .line 323
    iput v0, p0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->logLevel:I

    const/4 v0, 0x0

    .line 324
    iput-boolean v0, p0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->isStrictMode:Z

    return-void
.end method


# virtual methods
.method public appKey(Ljava/lang/String;)Lcom/ali/telescope/api/Telescope$TelescopeConfig;
    .locals 0

    .line 266
    iput-object p1, p0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->appKey:Ljava/lang/String;

    return-object p0
.end method

.method public appVersion(Ljava/lang/String;)Lcom/ali/telescope/api/Telescope$TelescopeConfig;
    .locals 0

    .line 271
    iput-object p1, p0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->appVersion:Ljava/lang/String;

    return-object p0
.end method

.method public application(Landroid/app/Application;)Lcom/ali/telescope/api/Telescope$TelescopeConfig;
    .locals 0

    .line 256
    iput-object p1, p0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->application:Landroid/app/Application;

    return-object p0
.end method

.method public channel(Ljava/lang/String;)Lcom/ali/telescope/api/Telescope$TelescopeConfig;
    .locals 0

    .line 296
    sput-object p1, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->channel:Ljava/lang/String;

    return-object p0
.end method

.method public checkValid()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/RuntimeException;
        }
    .end annotation

    .line 311
    iget-object v0, p0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->application:Landroid/app/Application;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->appKey:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->appVersion:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->packageName:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->nameConverter:Lcom/ali/telescope/base/plugin/INameConverter;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->channel:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-void

    .line 317
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "You must set application!"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public imei(Ljava/lang/String;)Lcom/ali/telescope/api/Telescope$TelescopeConfig;
    .locals 0

    .line 291
    sput-object p1, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->imei:Ljava/lang/String;

    return-object p0
.end method

.method public imsi(Ljava/lang/String;)Lcom/ali/telescope/api/Telescope$TelescopeConfig;
    .locals 0

    .line 286
    sput-object p1, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->imsi:Ljava/lang/String;

    return-object p0
.end method

.method public isAliyunos(Ljava/lang/Boolean;)Lcom/ali/telescope/api/Telescope$TelescopeConfig;
    .locals 0

    .line 306
    iput-object p1, p0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->isAliyunos:Ljava/lang/Boolean;

    return-object p0
.end method

.method public logLevel(I)Lcom/ali/telescope/api/Telescope$TelescopeConfig;
    .locals 0

    .line 251
    iput p1, p0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->logLevel:I

    return-object p0
.end method

.method public nameConverter(Lcom/ali/telescope/base/plugin/INameConverter;)Lcom/ali/telescope/api/Telescope$TelescopeConfig;
    .locals 0

    .line 281
    iput-object p1, p0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->nameConverter:Lcom/ali/telescope/base/plugin/INameConverter;

    return-object p0
.end method

.method public packageName(Ljava/lang/String;)Lcom/ali/telescope/api/Telescope$TelescopeConfig;
    .locals 0

    .line 276
    iput-object p1, p0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->packageName:Ljava/lang/String;

    return-object p0
.end method

.method public strictMode(Z)Lcom/ali/telescope/api/Telescope$TelescopeConfig;
    .locals 0

    .line 261
    iput-boolean p1, p0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->isStrictMode:Z

    return-object p0
.end method

.method public utdid(Ljava/lang/String;)Lcom/ali/telescope/api/Telescope$TelescopeConfig;
    .locals 0

    .line 301
    sput-object p1, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->utdid:Ljava/lang/String;

    return-object p0
.end method
