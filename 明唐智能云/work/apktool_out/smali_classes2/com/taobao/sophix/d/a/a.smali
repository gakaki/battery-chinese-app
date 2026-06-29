.class public Lcom/taobao/sophix/d/a/a;
.super Ljava/lang/Object;
.source "Sophix"


# static fields
.field public static a:Ljava/lang/String;

.field public static b:Ljava/lang/String;

.field public static c:Z

.field private static final d:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-string v0, "hotfix-api.aliyuncs.com"

    const-string v1, "pre-hotfix-api.aliyun.com"

    const-string v2, "10.101.84.136"

    .line 14
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/taobao/sophix/d/a/a;->d:[Ljava/lang/String;

    const-string v0, "https://"

    .line 17
    sput-object v0, Lcom/taobao/sophix/d/a/a;->b:Ljava/lang/String;

    const/4 v0, 0x1

    .line 18
    sput-boolean v0, Lcom/taobao/sophix/d/a/a;->c:Z

    return-void
.end method

.method public static a(IZ)V
    .locals 1

    .line 21
    sget-object v0, Lcom/taobao/sophix/d/a/a;->a:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Object;

    const-string p1, "ConnectConfig"

    const-string v0, "fail to set env because host is already set"

    .line 22
    invoke-static {p1, v0, p0}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void

    :cond_0
    if-ltz p0, :cond_2

    const/4 v0, 0x2

    if-le p0, v0, :cond_1

    goto :goto_0

    .line 28
    :cond_1
    sget-object v0, Lcom/taobao/sophix/d/a/a;->d:[Ljava/lang/String;

    aget-object p0, v0, p0

    sput-object p0, Lcom/taobao/sophix/d/a/a;->a:Ljava/lang/String;

    .line 29
    invoke-static {p1}, Lcom/taobao/sophix/d/a/a;->a(Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static a(Ljava/lang/String;Z)V
    .locals 3

    .line 33
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 36
    :cond_0
    sput-object p0, Lcom/taobao/sophix/d/a/a;->a:Ljava/lang/String;

    .line 37
    invoke-static {p1}, Lcom/taobao/sophix/d/a/a;->a(Z)V

    const/4 v0, 0x0

    .line 38
    sput-boolean v0, Lcom/taobao/sophix/d/a/a;->c:Z

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "host"

    aput-object v2, v1, v0

    const/4 v0, 0x1

    aput-object p0, v1, v0

    const/4 p0, 0x2

    const-string v0, "https"

    aput-object v0, v1, p0

    const/4 p0, 0x3

    .line 39
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    aput-object p1, v1, p0

    const-string p0, "ConnectConfig"

    const-string p1, "setHost"

    invoke-static {p0, p1, v1}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method private static a(Z)V
    .locals 0

    if-eqz p0, :cond_0

    const-string p0, "https://"

    .line 44
    sput-object p0, Lcom/taobao/sophix/d/a/a;->b:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string p0, "http://"

    .line 46
    sput-object p0, Lcom/taobao/sophix/d/a/a;->b:Ljava/lang/String;

    :goto_0
    return-void
.end method
