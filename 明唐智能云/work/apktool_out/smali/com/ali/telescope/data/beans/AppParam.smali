.class public Lcom/ali/telescope/data/beans/AppParam;
.super Ljava/lang/Object;
.source "AppParam.java"


# static fields
.field public static channel:Ljava/lang/String;

.field public static imei:Ljava/lang/String;

.field public static imsi:Ljava/lang/String;


# instance fields
.field public appKey:Ljava/lang/String;

.field public isAliyunos:Ljava/lang/Boolean;

.field public packageName:Ljava/lang/String;

.field public utdid:Ljava/lang/String;

.field public versionName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 12
    iput-object v0, p0, Lcom/ali/telescope/data/beans/AppParam;->appKey:Ljava/lang/String;

    .line 16
    iput-object v0, p0, Lcom/ali/telescope/data/beans/AppParam;->versionName:Ljava/lang/String;

    .line 20
    iput-object v0, p0, Lcom/ali/telescope/data/beans/AppParam;->packageName:Ljava/lang/String;

    .line 24
    iput-object v0, p0, Lcom/ali/telescope/data/beans/AppParam;->utdid:Ljava/lang/String;

    const/4 v0, 0x0

    .line 28
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/ali/telescope/data/beans/AppParam;->isAliyunos:Ljava/lang/Boolean;

    return-void
.end method
