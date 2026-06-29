.class public Lcom/ali/telescope/data/AppConfig;
.super Ljava/lang/Object;
.source "AppConfig.java"


# static fields
.field public static appKey:Ljava/lang/String;

.field public static bootActivityNameList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static channel:Ljava/lang/String;

.field public static imei:Ljava/lang/String;

.field public static imsi:Ljava/lang/String;

.field public static isAliyunos:Ljava/lang/Boolean;

.field public static packageName:Ljava/lang/String;

.field public static utdid:Ljava/lang/String;

.field public static versionName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 33
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lcom/ali/telescope/data/AppConfig;->isAliyunos:Ljava/lang/Boolean;

    const/4 v0, 0x0

    .line 35
    sput-object v0, Lcom/ali/telescope/data/AppConfig;->imsi:Ljava/lang/String;

    .line 36
    sput-object v0, Lcom/ali/telescope/data/AppConfig;->imei:Ljava/lang/String;

    .line 37
    sput-object v0, Lcom/ali/telescope/data/AppConfig;->channel:Ljava/lang/String;

    .line 39
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/ali/telescope/data/AppConfig;->bootActivityNameList:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static init(Lcom/ali/telescope/data/beans/AppParam;)V
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/ali/telescope/data/beans/AppParam;->appKey:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 45
    iget-object v0, p0, Lcom/ali/telescope/data/beans/AppParam;->appKey:Ljava/lang/String;

    sput-object v0, Lcom/ali/telescope/data/AppConfig;->appKey:Ljava/lang/String;

    .line 46
    iget-object v0, p0, Lcom/ali/telescope/data/beans/AppParam;->versionName:Ljava/lang/String;

    sput-object v0, Lcom/ali/telescope/data/AppConfig;->versionName:Ljava/lang/String;

    .line 47
    iget-object v0, p0, Lcom/ali/telescope/data/beans/AppParam;->packageName:Ljava/lang/String;

    sput-object v0, Lcom/ali/telescope/data/AppConfig;->packageName:Ljava/lang/String;

    .line 48
    iget-object v0, p0, Lcom/ali/telescope/data/beans/AppParam;->isAliyunos:Ljava/lang/Boolean;

    sput-object v0, Lcom/ali/telescope/data/AppConfig;->isAliyunos:Ljava/lang/Boolean;

    .line 49
    iget-object p0, p0, Lcom/ali/telescope/data/beans/AppParam;->utdid:Ljava/lang/String;

    sput-object p0, Lcom/ali/telescope/data/AppConfig;->utdid:Ljava/lang/String;

    .line 50
    sget-object p0, Lcom/ali/telescope/data/beans/AppParam;->imsi:Ljava/lang/String;

    sput-object p0, Lcom/ali/telescope/data/AppConfig;->imsi:Ljava/lang/String;

    .line 51
    sget-object p0, Lcom/ali/telescope/data/beans/AppParam;->imei:Ljava/lang/String;

    sput-object p0, Lcom/ali/telescope/data/AppConfig;->imei:Ljava/lang/String;

    .line 52
    sget-object p0, Lcom/ali/telescope/data/beans/AppParam;->channel:Ljava/lang/String;

    sput-object p0, Lcom/ali/telescope/data/AppConfig;->channel:Ljava/lang/String;

    return-void

    .line 43
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "AppParam Error : appKey is necessary!"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
