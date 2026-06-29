.class public Lcom/ali/telescope/internal/plugins/a;
.super Ljava/lang/Object;
.source "PhonePerformanceLevel.java"


# static fields
.field private static d:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static getLevel()I
    .locals 2

    .line 21
    sget v0, Lcom/ali/telescope/internal/plugins/a;->d:I

    if-eqz v0, :cond_0

    return v0

    .line 25
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_1

    const/4 v0, 0x1

    .line 27
    sput v0, Lcom/ali/telescope/internal/plugins/a;->d:I

    goto :goto_0

    :cond_1
    const/16 v1, 0x15

    if-lt v0, v1, :cond_2

    const/4 v0, 0x2

    .line 29
    sput v0, Lcom/ali/telescope/internal/plugins/a;->d:I

    goto :goto_0

    :cond_2
    const/4 v0, 0x3

    .line 31
    sput v0, Lcom/ali/telescope/internal/plugins/a;->d:I

    .line 33
    :goto_0
    sget v0, Lcom/ali/telescope/internal/plugins/a;->d:I

    return v0
.end method
