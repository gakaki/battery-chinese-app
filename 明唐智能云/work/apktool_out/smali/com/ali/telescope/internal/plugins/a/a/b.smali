.class public Lcom/ali/telescope/internal/plugins/a/a/b;
.super Ljava/lang/Object;
.source "HookFactory.java"


# direct methods
.method public static a(Landroid/content/Context;)Landroid/content/Context;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 13
    :cond_0
    instance-of v0, p0, Lcom/ali/telescope/internal/plugins/a/a/a;

    if-eqz v0, :cond_1

    return-object p0

    .line 16
    :cond_1
    new-instance v0, Lcom/ali/telescope/internal/plugins/a/a/a;

    invoke-direct {v0, p0}, Lcom/ali/telescope/internal/plugins/a/a/a;-><init>(Landroid/content/Context;)V

    return-object v0
.end method
