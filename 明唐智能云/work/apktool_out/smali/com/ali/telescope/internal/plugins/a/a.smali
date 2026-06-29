.class public Lcom/ali/telescope/internal/plugins/a/a;
.super Lcom/ali/telescope/base/plugin/Plugin;
.source "ANRPlugin.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Lcom/ali/telescope/base/plugin/Plugin;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V
    .locals 0

    .line 19
    invoke-super {p0, p1, p2, p3}, Lcom/ali/telescope/base/plugin/Plugin;->onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V

    .line 20
    new-instance p2, Lcom/ali/telescope/internal/plugins/a/a/c;

    invoke-direct {p2}, Lcom/ali/telescope/internal/plugins/a/a/c;-><init>()V

    invoke-virtual {p2, p1}, Lcom/ali/telescope/internal/plugins/a/a/c;->a(Landroid/app/Application;)V

    return-void
.end method
