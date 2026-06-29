.class public Lcom/alibaba/ha/protocol/AliHaParam;
.super Ljava/lang/Object;
.source "AliHaParam.java"


# instance fields
.field public appId:Ljava/lang/String;

.field public appKey:Ljava/lang/String;

.field public appSecret:Ljava/lang/String;

.field public appVersion:Ljava/lang/String;

.field public application:Landroid/app/Application;

.field public channel:Ljava/lang/String;

.field public context:Landroid/content/Context;

.field public userNick:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 16
    iput-object v0, p0, Lcom/alibaba/ha/protocol/AliHaParam;->application:Landroid/app/Application;

    .line 19
    iput-object v0, p0, Lcom/alibaba/ha/protocol/AliHaParam;->context:Landroid/content/Context;

    .line 22
    iput-object v0, p0, Lcom/alibaba/ha/protocol/AliHaParam;->appId:Ljava/lang/String;

    .line 25
    iput-object v0, p0, Lcom/alibaba/ha/protocol/AliHaParam;->appKey:Ljava/lang/String;

    .line 28
    iput-object v0, p0, Lcom/alibaba/ha/protocol/AliHaParam;->appSecret:Ljava/lang/String;

    .line 31
    iput-object v0, p0, Lcom/alibaba/ha/protocol/AliHaParam;->appVersion:Ljava/lang/String;

    .line 34
    iput-object v0, p0, Lcom/alibaba/ha/protocol/AliHaParam;->channel:Ljava/lang/String;

    .line 37
    iput-object v0, p0, Lcom/alibaba/ha/protocol/AliHaParam;->userNick:Ljava/lang/String;

    return-void
.end method
