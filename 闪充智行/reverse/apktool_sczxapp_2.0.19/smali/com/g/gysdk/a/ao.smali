.class public Lcom/g/gysdk/a/ao;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/g/gysdk/a/ao$a;
    }
.end annotation


# static fields
.field public static a:Ljava/lang/String; = "GySDK-Debug"

.field public static b:Z = false


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static a(Ljava/lang/String;)V
    .locals 2

    sget-boolean v0, Lcom/g/gysdk/a/ao;->b:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/g/gysdk/a/ao;->a:Ljava/lang/String;

    invoke-static {p0}, Lcom/g/gysdk/a/ao;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-static {p0}, Lcom/g/gysdk/a/ap;->b(Ljava/lang/String;)V

    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 2

    sget-object v0, Lcom/g/gysdk/a/ao;->a:Ljava/lang/String;

    invoke-static {p0}, Lcom/g/gysdk/a/ao;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-static {p0, p1}, Lcom/g/gysdk/a/ap;->f(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static a(Ljava/lang/Throwable;)V
    .locals 2

    sget-boolean v0, Lcom/g/gysdk/a/ao;->b:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/g/gysdk/a/ao;->a:Ljava/lang/String;

    const-string v1, ""

    invoke-static {v0, v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    invoke-static {p0}, Lcom/g/gysdk/a/ap;->b(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static b(Ljava/lang/String;)V
    .locals 2

    sget-boolean v0, Lcom/g/gysdk/a/ao;->b:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/g/gysdk/a/ao;->a:Ljava/lang/String;

    invoke-static {p0}, Lcom/g/gysdk/a/ao;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-static {p0}, Lcom/g/gysdk/a/ap;->d(Ljava/lang/String;)V

    return-void
.end method

.method public static b(Ljava/lang/Throwable;)V
    .locals 2

    sget-object v0, Lcom/g/gysdk/a/ao;->a:Ljava/lang/String;

    const-string v1, ""

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-static {p0}, Lcom/g/gysdk/a/ap;->f(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static c(Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lcom/g/gysdk/a/ao;->a:Ljava/lang/String;

    invoke-static {p0}, Lcom/g/gysdk/a/ao;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p0}, Lcom/g/gysdk/a/ap;->f(Ljava/lang/String;)V

    return-void
.end method

.method public static d(Ljava/lang/String;)Lcom/g/gysdk/a/ao$a;
    .locals 1

    new-instance v0, Lcom/g/gysdk/a/ao$a;

    invoke-direct {v0, p0}, Lcom/g/gysdk/a/ao$a;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private static e(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-nez p0, :cond_0

    const-string p0, "null"

    :cond_0
    return-object p0
.end method
