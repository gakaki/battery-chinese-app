.class public Lcom/alibaba/ha/adapter/AliHaConfig;
.super Ljava/lang/Object;
.source "AliHaConfig.java"


# instance fields
.field public appKey:Ljava/lang/String;

.field public appSecret:Ljava/lang/String;

.field public appVersion:Ljava/lang/String;

.field public application:Landroid/app/Application;

.field public channel:Ljava/lang/String;

.field public context:Landroid/content/Context;

.field public isAliyunos:Ljava/lang/Boolean;

.field public rsaPublicKey:Ljava/lang/String;

.field public userNick:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 14
    iput-object v0, p0, Lcom/alibaba/ha/adapter/AliHaConfig;->application:Landroid/app/Application;

    .line 16
    iput-object v0, p0, Lcom/alibaba/ha/adapter/AliHaConfig;->context:Landroid/content/Context;

    .line 18
    iput-object v0, p0, Lcom/alibaba/ha/adapter/AliHaConfig;->appKey:Ljava/lang/String;

    .line 20
    iput-object v0, p0, Lcom/alibaba/ha/adapter/AliHaConfig;->appSecret:Ljava/lang/String;

    .line 22
    iput-object v0, p0, Lcom/alibaba/ha/adapter/AliHaConfig;->appVersion:Ljava/lang/String;

    const/4 v1, 0x0

    .line 24
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lcom/alibaba/ha/adapter/AliHaConfig;->isAliyunos:Ljava/lang/Boolean;

    .line 26
    iput-object v0, p0, Lcom/alibaba/ha/adapter/AliHaConfig;->channel:Ljava/lang/String;

    .line 28
    iput-object v0, p0, Lcom/alibaba/ha/adapter/AliHaConfig;->userNick:Ljava/lang/String;

    .line 30
    iput-object v0, p0, Lcom/alibaba/ha/adapter/AliHaConfig;->rsaPublicKey:Ljava/lang/String;

    return-void
.end method
