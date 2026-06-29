.class public Lcom/g/gysdk/a/d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/g/gysdk/a/d$a;
    }
.end annotation


# static fields
.field public static a:I = 0x0

.field public static b:Landroid/content/Context; = null

.field public static c:Ljava/lang/String; = "GY-3.2.0.0"

.field public static d:Ljava/lang/String; = "android"

.field public static e:Ljava/lang/String; = ""

.field public static f:Ljava/lang/String; = ""

.field public static g:Ljava/lang/String; = ""

.field public static h:Ljava/lang/String; = ""

.field public static i:Z = true

.field public static j:Z = true

.field public static k:Lcom/g/gysdk/a/ak; = null

.field public static l:I = 0x0

.field public static m:I = 0x0

.field public static n:I = 0x0

.field private static o:Ljava/lang/String; = "MHwwDQYJKoZIhvcNAQEBBQADawAwaAJhAJp1rROuvBF7sBSnvLaesj2iFhMcY8aXyLvpnNLKs2wjL3JmEnyr++SlVa35liUlzi83tnAFkn3A9GB7pHBNzawyUkBh8WUhq5bnFIkk2RaDa6+5MpG84DEv52p7RR+aWwIDAQAB"

.field private static p:Ljava/lang/String; = "69d747c4b9f641baf4004be4297e9f3b"

.field private static q:Ljava/lang/String; = ""

.field private static r:Ljava/lang/String; = ""


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/g/gysdk/GyErrorCode;
    .locals 3

    const-string v0, "gtcid from db:"

    sget-object v1, Lcom/g/gysdk/a/d;->b:Landroid/content/Context;

    if-nez v1, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/g/gysdk/a/d;->b:Landroid/content/Context;

    :cond_0
    sget-object p0, Lcom/g/gysdk/a/d;->b:Landroid/content/Context;

    if-eqz p0, :cond_6

    const-string p0, "GY_APP_ID"

    const-string v1, ""

    invoke-static {p0, v1}, Lcom/g/gysdk/a/av;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/g/gysdk/a/d;->e:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "GETUI_APPID"

    invoke-static {p0, v1}, Lcom/g/gysdk/a/av;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/g/gysdk/a/d;->e:Ljava/lang/String;

    :cond_1
    sget-object p0, Lcom/g/gysdk/a/d;->e:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "GY_APP_ID and GETUI_APPID are all empty"

    invoke-static {p0}, Lcom/g/gysdk/a/ao;->c(Ljava/lang/String;)V

    sget-object p0, Lcom/g/gysdk/GyErrorCode;->APPID_EMPTY:Lcom/g/gysdk/GyErrorCode;

    return-object p0

    :cond_2
    sget-object p0, Lcom/g/gysdk/a/d;->f:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3

    const-string p0, "GT_INSTALL_CHANNEL"

    invoke-static {p0, v1}, Lcom/g/gysdk/a/av;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/g/gysdk/a/d;->f:Ljava/lang/String;

    :cond_3
    const-string p0, "GY_PK"

    sget-object v2, Lcom/g/gysdk/a/d;->o:Ljava/lang/String;

    invoke-static {p0, v2}, Lcom/g/gysdk/a/av;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/g/gysdk/a/d;->o:Ljava/lang/String;

    const-string p0, "GY_KI"

    sget-object v2, Lcom/g/gysdk/a/d;->p:Ljava/lang/String;

    invoke-static {p0, v2}, Lcom/g/gysdk/a/av;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/g/gysdk/a/d;->p:Ljava/lang/String;

    const-string p0, "GY_AS_CRYPT"

    invoke-static {p0, v1}, Lcom/g/gysdk/a/av;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/g/gysdk/a/d;->q:Ljava/lang/String;

    const-string p0, "GY_BS_CRYPT"

    invoke-static {p0, v1}, Lcom/g/gysdk/a/av;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/g/gysdk/a/d;->r:Ljava/lang/String;

    const-string p0, "GY_AUTO_PRE"

    invoke-static {p0, v1}, Lcom/g/gysdk/a/av;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "none"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    const/4 v1, 0x1

    xor-int/2addr p0, v1

    sput-boolean p0, Lcom/g/gysdk/a/d;->i:Z

    :try_start_0
    sget-object p0, Lcom/g/gysdk/a/d;->b:Landroid/content/Context;

    const-string v2, "new-gy3.db"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p0

    sput-boolean p0, Lcom/g/gysdk/a/d;->j:Z

    if-eqz p0, :cond_5

    invoke-static {}, Lcom/g/gysdk/a/h;->a()Lcom/g/gysdk/a/i;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/g/gysdk/a/i;->a(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "c"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/g/gysdk/a/d;->g:Ljava/lang/String;

    sput-object p0, Lcom/g/gysdk/a/d;->h:Ljava/lang/String;

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/g/gysdk/a/d;->h:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_4
    const-string p0, "gtcid not found from db"

    goto :goto_0

    :cond_5
    const-string p0, "db file not exist"

    :goto_0
    invoke-static {p0}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    invoke-static {p0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/Throwable;)V

    :goto_1
    sget-object p0, Lcom/g/gysdk/GyErrorCode;->SUCCESS:Lcom/g/gysdk/GyErrorCode;

    return-object p0

    :cond_6
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "context null in init"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static a(Z)Lcom/getui/gtc/base/http/Interceptor;
    .locals 2

    if-eqz p0, :cond_0

    sget-object p0, Lcom/g/gysdk/a/d;->q:Ljava/lang/String;

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/g/gysdk/a/d;->r:Ljava/lang/String;

    :goto_0
    const-string v0, "none"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "default"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    new-instance p0, Lcom/getui/gtc/base/http/crypt/PtRASCryptoInterceptor;

    const-string v0, "69d747c4b9f641baf4004be4297e9f3b"

    const-string v1, "MHwwDQYJKoZIhvcNAQEBBQADawAwaAJhAJp1rROuvBF7sBSnvLaesj2iFhMcY8aXyLvpnNLKs2wjL3JmEnyr++SlVa35liUlzi83tnAFkn3A9GB7pHBNzawyUkBh8WUhq5bnFIkk2RaDa6+5MpG84DEv52p7RR+aWwIDAQAB"

    invoke-direct {p0, v0, v1}, Lcom/getui/gtc/base/http/crypt/PtRASCryptoInterceptor;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_1
    new-instance p0, Lcom/getui/gtc/base/http/crypt/PtRASCryptoInterceptor;

    sget-object v0, Lcom/g/gysdk/a/d;->p:Ljava/lang/String;

    sget-object v1, Lcom/g/gysdk/a/d;->o:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/getui/gtc/base/http/crypt/PtRASCryptoInterceptor;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public static a()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "initApi_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v1, Lcom/g/gysdk/a/d;->l:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "-loginApi_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/g/gysdk/a/d;->m:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "-uiApi_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/g/gysdk/a/d;->n:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static a(Ljava/lang/String;)V
    .locals 1

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    sput-object p0, Lcom/g/gysdk/a/d;->f:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public static a(Lcom/g/gysdk/a/d$a;)Z
    .locals 1

    sget v0, Lcom/g/gysdk/a/d;->a:I

    invoke-virtual {p0}, Lcom/g/gysdk/a/d$a;->ordinal()I

    move-result p0

    shr-int p0, v0, p0

    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static b()Lcom/g/gysdk/a/ak;
    .locals 2

    sget-object v0, Lcom/g/gysdk/a/d;->k:Lcom/g/gysdk/a/ak;

    if-nez v0, :cond_0

    new-instance v0, Lcom/g/gysdk/a/ak;

    sget-object v1, Lcom/g/gysdk/a/d;->b:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/g/gysdk/a/ak;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/g/gysdk/a/d;->k:Lcom/g/gysdk/a/ak;

    :cond_0
    sget-object v0, Lcom/g/gysdk/a/d;->k:Lcom/g/gysdk/a/ak;

    return-object v0
.end method

.method public static c()Landroid/content/Context;
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/d;->b:Landroid/content/Context;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    invoke-static {}, Lcom/getui/gtc/base/GtcProvider;->context()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method
