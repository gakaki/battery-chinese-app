.class public Lcom/ali/telescope/internal/plugins/b;
.super Ljava/lang/Object;
.source "SoLoader.java"


# static fields
.field private static volatile e:Z = false


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static d()V
    .locals 1

    .line 12
    sget-boolean v0, Lcom/ali/telescope/internal/plugins/b;->e:Z

    if-nez v0, :cond_0

    const-string v0, "telescope_hook"

    .line 13
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 14
    sput-boolean v0, Lcom/ali/telescope/internal/plugins/b;->e:Z

    :cond_0
    return-void
.end method
