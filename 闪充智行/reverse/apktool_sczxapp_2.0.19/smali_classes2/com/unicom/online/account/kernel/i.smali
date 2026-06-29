.class public Lcom/unicom/online/account/kernel/i;
.super Ljava/lang/Object;


# static fields
.field private static volatile b:Lcom/unicom/online/account/kernel/i;


# instance fields
.field public a:Landroid/content/Context;

.field private c:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/unicom/online/account/kernel/i;->c:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public static a()Lcom/unicom/online/account/kernel/i;
    .locals 2

    sget-object v0, Lcom/unicom/online/account/kernel/i;->b:Lcom/unicom/online/account/kernel/i;

    if-nez v0, :cond_1

    const-class v0, Lcom/unicom/online/account/kernel/i;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/unicom/online/account/kernel/i;->b:Lcom/unicom/online/account/kernel/i;

    if-nez v1, :cond_0

    new-instance v1, Lcom/unicom/online/account/kernel/i;

    invoke-direct {v1}, Lcom/unicom/online/account/kernel/i;-><init>()V

    sput-object v1, Lcom/unicom/online/account/kernel/i;->b:Lcom/unicom/online/account/kernel/i;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/unicom/online/account/kernel/i;->b:Lcom/unicom/online/account/kernel/i;

    return-object v0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/unicom/online/account/kernel/j;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static a(ILcom/unicom/online/account/kernel/h;Ljava/lang/String;)V
    .locals 3

    const-string v0, ""

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "type:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "\nmsg:"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/unicom/online/account/kernel/ag;->d(Ljava/lang/String;)V

    :try_start_0
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "resultCode"

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "resultMsg"

    invoke-virtual {p0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "resultData"

    invoke-virtual {p0, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "seq"

    invoke-virtual {p0, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/unicom/online/account/kernel/h;->onResult(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    invoke-static {}, Lcom/unicom/online/account/kernel/ag;->b()V

    return-void
.end method

.method public static a(Z)V
    .locals 0

    invoke-static {p0}, Lcom/unicom/online/account/kernel/ag;->a(Z)V

    return-void
.end method

.method public static a(Landroid/content/Context;)Z
    .locals 1

    invoke-static {p0}, Lcom/unicom/online/account/kernel/k;->a(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/unicom/online/account/kernel/k;->c(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/unicom/online/account/kernel/j;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static b()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/unicom/online/account/kernel/aa;->c()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static b(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/unicom/online/account/kernel/k;->b(Landroid/content/Context;)V

    return-void
.end method

.method public static b(Ljava/lang/String;)Z
    .locals 1

    sget-object v0, Lcom/unicom/online/account/kernel/ah;->f:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/unicom/online/account/kernel/ah;->g:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/unicom/online/account/kernel/ah;->e:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/unicom/online/account/kernel/ah;->h:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/unicom/online/account/kernel/ah;->e:Ljava/lang/String;

    sput-object p0, Lcom/unicom/online/account/kernel/aa;->g:Ljava/lang/String;

    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    sput-object p0, Lcom/unicom/online/account/kernel/aa;->g:Ljava/lang/String;

    const/4 p0, 0x1

    return p0
.end method

.method public static c()Ljava/lang/String;
    .locals 2

    invoke-static {}, Lcom/unicom/online/account/kernel/ab;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/unicom/online/account/kernel/ag;->b(Ljava/lang/String;)V

    sget-object v1, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-static {v1}, Lcom/unicom/online/account/kernel/ah;->h(Ljava/lang/String;)V

    return-object v0
.end method

.method public static c(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/unicom/online/account/kernel/k;->d(Landroid/content/Context;)V

    return-void
.end method

.method public static d()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/unicom/online/account/kernel/af;->b()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static d(Landroid/content/Context;)Z
    .locals 1

    invoke-static {p0}, Lcom/unicom/online/account/kernel/ai;->b(Landroid/content/Context;)I

    move-result p0

    const/4 v0, 0x1

    if-eqz p0, :cond_1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    return v0
.end method

.method public static e()V
    .locals 0

    invoke-static {}, Lcom/unicom/online/account/kernel/af;->a()V

    return-void
.end method

.method public static e(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/unicom/online/account/kernel/j;->a(Landroid/content/Context;)V

    return-void
.end method

.method public static f()Z
    .locals 1

    invoke-static {}, Lcom/unicom/online/account/kernel/aa;->a()Z

    move-result v0

    return v0
.end method

.method public static g()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/unicom/online/account/kernel/aa;->g:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "null"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_1

    :cond_1
    :goto_0
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    :goto_1
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/unicom/online/account/kernel/ah;->e:Ljava/lang/String;

    sput-object v0, Lcom/unicom/online/account/kernel/aa;->g:Ljava/lang/String;

    :cond_2
    sget-object v0, Lcom/unicom/online/account/kernel/aa;->g:Ljava/lang/String;

    return-object v0
.end method

.method public static h()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/unicom/online/account/kernel/ah;->i:Ljava/lang/String;

    return-object v0
.end method

.method public static i()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/unicom/online/account/kernel/y;->a:Z

    sput-boolean v0, Lcom/unicom/online/account/kernel/y;->b:Z

    return-void
.end method

.method public static j()V
    .locals 1

    invoke-static {}, Lcom/unicom/online/account/kernel/ac;->a()Lcom/unicom/online/account/kernel/ac;

    move-result-object v0

    invoke-virtual {v0}, Lcom/unicom/online/account/kernel/ac;->b()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const-string v0, "BC"

    iget-object v1, p0, Lcom/unicom/online/account/kernel/i;->a:Landroid/content/Context;

    if-nez v1, :cond_0

    const-string p1, "sdk \u672a\u521d\u59cb\u5316, context \u4e3a\u7a7a"

    return-object p1

    :cond_0
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v3, 0x2

    const/4 v4, 0x1

    const-string v5, "sdk \u672a\u521d\u59cb\u5316\u652f\u6301\u56fd\u5bc6"

    sparse-switch v2, :sswitch_data_0

    goto/16 :goto_1

    :sswitch_0
    :try_start_1
    const-string p1, "bcproviderversion"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    sget-boolean p1, Lcom/unicom/online/account/kernel/aa;->a:Z

    if-eqz p1, :cond_2

    invoke-static {v0}, Ljava/security/Security;->getProvider(Ljava/lang/String;)Ljava/security/Provider;

    move-result-object p1

    if-eqz p1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Ljava/security/Security;->getProvider(Ljava/lang/String;)Ljava/security/Provider;

    move-result-object v0

    invoke-virtual {v0}, Ljava/security/Provider;->getVersion()D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    const-string p1, "Security.getProvider(BouncyCastleProvider.PROVIDER_NAME) is null"

    return-object p1

    :cond_2
    return-object v5

    :sswitch_1
    const-string p1, "debuginfoall"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-static {v4}, Lcom/unicom/online/account/kernel/ai;->a(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :sswitch_2
    const-string p1, "packagename"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/unicom/online/account/kernel/i;->a:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :sswitch_3
    const-string p1, "deviceinfo"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-static {}, Lcom/unicom/online/account/kernel/ab;->a()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :sswitch_4
    const-string p1, "sdkversion"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-static {}, Lcom/unicom/online/account/kernel/aa;->c()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :sswitch_5
    const-string p1, "appid"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-static {}, Lcom/unicom/online/account/kernel/ah;->b()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :sswitch_6
    const-string v0, "sha1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_0

    :sswitch_7
    const-string p1, "sm3"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    sget-boolean p1, Lcom/unicom/online/account/kernel/aa;->a:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/unicom/online/account/kernel/i;->a:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/unicom/online/account/kernel/ai;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    return-object v5

    :sswitch_8
    const-string v0, "md5"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_0

    :sswitch_9
    const-string p1, "debuginfo"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    const/4 p1, 0x0

    invoke-static {p1}, Lcom/unicom/online/account/kernel/ai;->a(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :sswitch_a
    const-string p1, "debuginforesult"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-static {v3}, Lcom/unicom/online/account/kernel/ai;->a(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :sswitch_b
    const-string v0, "sha256"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    :goto_0
    iget-object v0, p0, Lcom/unicom/online/account/kernel/i;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lcom/unicom/online/account/kernel/ai;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :sswitch_c
    const-string p1, "getip2"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-static {v3}, Lcom/unicom/online/account/kernel/ai;->b(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :sswitch_d
    const-string p1, "getip1"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-static {v4}, Lcom/unicom/online/account/kernel/ai;->b(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :sswitch_e
    const-string p1, "testversion"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-static {}, Lcom/unicom/online/account/kernel/aa;->d()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4
    :goto_1
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "no info"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "no info:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x65aa0ffa -> :sswitch_e
        -0x4a773f2c -> :sswitch_d
        -0x4a773f2b -> :sswitch_c
        -0x35dc49d9 -> :sswitch_b
        -0xc0c8322 -> :sswitch_a
        -0xbc7667f -> :sswitch_9
        0x1a57e -> :sswitch_8
        0x1bd19 -> :sswitch_7
        0x35d905 -> :sswitch_6
        0x58b82fc -> :sswitch_5
        0x27cc0b5e -> :sswitch_4
        0x2e996804 -> :sswitch_3
        0x36391bd1 -> :sswitch_2
        0x4690e480 -> :sswitch_1
        0x4c9c7f66 -> :sswitch_0
    .end sparse-switch
.end method

.method public final a(Ljava/lang/String;IILcom/unicom/online/account/kernel/h;)Z
    .locals 1

    iget-object v0, p0, Lcom/unicom/online/account/kernel/i;->a:Landroid/content/Context;

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/unicom/online/account/kernel/ah;->b()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/unicom/online/account/kernel/ah;->c()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/unicom/online/account/kernel/ai;->b()V

    invoke-static {p1}, Lcom/unicom/online/account/kernel/ai;->e(Ljava/lang/String;)V

    invoke-static {}, Lcom/unicom/online/account/kernel/ai;->c()I

    invoke-static {p2}, Lcom/unicom/online/account/kernel/ah;->c(I)V

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    const-string p1, "sdk\u672a\u521d\u59cb\u5316"

    invoke-static {p3, p4, p1}, Lcom/unicom/online/account/kernel/i;->a(ILcom/unicom/online/account/kernel/h;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method
