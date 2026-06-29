.class public Lcom/ali/telescope/internal/c/a/a;
.super Ljava/lang/Object;
.source "PluginData.java"


# instance fields
.field public b:Lorg/json/JSONObject;

.field public d:Z

.field public name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 1

    const/4 v0, 0x0

    .line 21
    invoke-direct {p0, p1, p2, v0}, Lcom/ali/telescope/internal/c/a/a;-><init>(Ljava/lang/String;ZLorg/json/JSONObject;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ZLorg/json/JSONObject;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/ali/telescope/internal/c/a/a;->name:Ljava/lang/String;

    .line 16
    iput-boolean p2, p0, Lcom/ali/telescope/internal/c/a/a;->d:Z

    .line 17
    iput-object p3, p0, Lcom/ali/telescope/internal/c/a/a;->b:Lorg/json/JSONObject;

    return-void
.end method
