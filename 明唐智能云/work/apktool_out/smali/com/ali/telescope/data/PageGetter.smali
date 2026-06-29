.class public Lcom/ali/telescope/data/PageGetter;
.super Ljava/lang/Object;
.source "PageGetter.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getPageHashCode(Landroid/app/Activity;)Ljava/lang/String;
    .locals 0

    .line 31
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getPageName(Landroid/app/Activity;Lcom/ali/telescope/base/plugin/INameConverter;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    .line 17
    :cond_0
    invoke-interface {p1, p0}, Lcom/ali/telescope/base/plugin/INameConverter;->convert(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p1

    .line 19
    invoke-static {p1}, Lcom/ali/telescope/util/h;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 20
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    :cond_1
    return-object p1

    :cond_2
    :goto_0
    const-string p0, ""

    return-object p0
.end method
