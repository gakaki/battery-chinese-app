.class public Lcom/ali/telescope/util/AccessibleEnlarger;
.super Ljava/lang/Object;
.source "AccessibleEnlarger.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static enlargeClass(Ljava/lang/Class;)V
    .locals 2

    .line 29
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 30
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object p0

    const/4 v1, 0x0

    aget-object p0, p0, v1

    invoke-static {}, Lcom/ali/telescope/util/AccessibleEnlarger;->isArt()Z

    move-result v1

    invoke-static {p0, v0, v1}, Lcom/ali/telescope/util/AccessibleEnlarger;->nativeEnlargeClassAccessible(Ljava/lang/reflect/Method;IZ)V

    return-void
.end method

.method public static enlargeField(Ljava/lang/reflect/Field;)V
    .locals 2

    .line 24
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 25
    invoke-static {}, Lcom/ali/telescope/util/AccessibleEnlarger;->isArt()Z

    move-result v1

    invoke-static {p0, v0, v1}, Lcom/ali/telescope/util/AccessibleEnlarger;->nativeEnlargeFieldAccessible(Ljava/lang/reflect/Field;IZ)V

    return-void
.end method

.method public static enlargeMethod(Ljava/lang/Object;)V
    .locals 2

    .line 19
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 20
    invoke-static {}, Lcom/ali/telescope/util/AccessibleEnlarger;->isArt()Z

    move-result v1

    invoke-static {p0, v0, v1}, Lcom/ali/telescope/util/AccessibleEnlarger;->nativeEnlargeMethodAccessible(Ljava/lang/Object;IZ)V

    return-void
.end method

.method private static isArt()Z
    .locals 2

    const-string v0, "java.vm.version"

    .line 38
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "2"

    .line 39
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static native nativeEnlargeClassAccessible(Ljava/lang/reflect/Method;IZ)V
.end method

.method private static native nativeEnlargeFieldAccessible(Ljava/lang/reflect/Field;IZ)V
.end method

.method private static native nativeEnlargeMethodAccessible(Ljava/lang/Object;IZ)V
.end method
