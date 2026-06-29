.class public Lcom/g/gysdk/a/n;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/g/gysdk/a/n$a;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lcom/g/gysdk/a/ab;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/cmic/gen/sdk/auth/c;->getInstance(Landroid/content/Context;)Lcom/cmic/gen/sdk/auth/c;

    return-void
.end method

.method synthetic constructor <init>(Lcom/g/gysdk/a/n$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/g/gysdk/a/n;-><init>()V

    return-void
.end method

.method public static a()Lcom/g/gysdk/a/n;
    .locals 1

    invoke-static {}, Lcom/g/gysdk/a/n$a;->a()Lcom/g/gysdk/a/n;

    move-result-object v0

    return-object v0
.end method

.method public static a(Z)V
    .locals 0

    invoke-static {p0}, Lcom/cmic/gen/sdk/auth/c;->setDebugMode(Z)V

    return-void
.end method


# virtual methods
.method public a(J)V
    .locals 1

    invoke-static {}, Lcom/g/gysdk/a/ab;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/cmic/gen/sdk/auth/c;->getInstance(Landroid/content/Context;)Lcom/cmic/gen/sdk/auth/c;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/cmic/gen/sdk/auth/c;->setOverTime(J)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Lcom/cmic/gen/sdk/auth/GenTokenListener;)V
    .locals 1

    invoke-static {}, Lcom/g/gysdk/a/ab;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/cmic/gen/sdk/auth/c;->getInstance(Landroid/content/Context;)Lcom/cmic/gen/sdk/auth/c;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/cmic/gen/sdk/auth/c;->getPhoneInfo(Ljava/lang/String;Ljava/lang/String;Lcom/cmic/gen/sdk/auth/GenTokenListener;)V

    return-void
.end method

.method public b(Ljava/lang/String;Ljava/lang/String;Lcom/cmic/gen/sdk/auth/GenTokenListener;)V
    .locals 1

    invoke-static {}, Lcom/g/gysdk/a/ab;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/cmic/gen/sdk/auth/c;->getInstance(Landroid/content/Context;)Lcom/cmic/gen/sdk/auth/c;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/cmic/gen/sdk/auth/c;->loginAuth(Ljava/lang/String;Ljava/lang/String;Lcom/cmic/gen/sdk/auth/GenTokenListener;)V

    return-void
.end method

.method public c(Ljava/lang/String;Ljava/lang/String;Lcom/cmic/gen/sdk/auth/GenTokenListener;)V
    .locals 1

    invoke-static {}, Lcom/g/gysdk/a/ab;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/cmic/gen/sdk/auth/c;->getInstance(Landroid/content/Context;)Lcom/cmic/gen/sdk/auth/c;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/cmic/gen/sdk/auth/c;->mobileAuth(Ljava/lang/String;Ljava/lang/String;Lcom/cmic/gen/sdk/auth/GenTokenListener;)V

    return-void
.end method
