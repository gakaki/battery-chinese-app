.class public Lcom/ali/telescope/internal/b/a;
.super Ljava/lang/Object;
.source "Loopers.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ali/telescope/internal/b/a$c;,
        Lcom/ali/telescope/internal/b/a$a;,
        Lcom/ali/telescope/internal/b/a$b;
    }
.end annotation


# direct methods
.method public static a()Landroid/os/Handler;
    .locals 1

    .line 44
    sget-object v0, Lcom/ali/telescope/internal/b/a$b;->a:Landroid/os/Handler;

    return-object v0
.end method

.method public static a()Landroid/os/Looper;
    .locals 1

    .line 40
    sget-object v0, Lcom/ali/telescope/internal/b/a$b;->a:Landroid/os/Looper;

    return-object v0
.end method

.method public static b()Landroid/os/Handler;
    .locals 1

    .line 52
    sget-object v0, Lcom/ali/telescope/internal/b/a$a;->a:Landroid/os/Handler;

    return-object v0
.end method

.method public static b()Landroid/os/Looper;
    .locals 1

    .line 48
    sget-object v0, Lcom/ali/telescope/internal/b/a$a;->a:Landroid/os/Looper;

    return-object v0
.end method

.method public static c()Landroid/os/Handler;
    .locals 1

    .line 63
    sget-object v0, Lcom/ali/telescope/internal/b/a$c;->b:Landroid/os/Handler;

    return-object v0
.end method
