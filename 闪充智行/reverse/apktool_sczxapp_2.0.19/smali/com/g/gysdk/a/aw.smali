.class public Lcom/g/gysdk/a/aw;
.super Ljava/lang/Object;


# static fields
.field private static a:Lcom/g/gysdk/a/ax;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/ax;->a:Lcom/g/gysdk/a/ax;

    sput-object v0, Lcom/g/gysdk/a/aw;->a:Lcom/g/gysdk/a/ax;

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/g/gysdk/GyErrorCode;
    .locals 1

    :try_start_0
    invoke-static {p0}, Lcom/g/gysdk/a/aw;->b(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object p0, Lcom/g/gysdk/GyErrorCode;->NO_NET:Lcom/g/gysdk/GyErrorCode;

    return-object p0

    :cond_0
    invoke-static {p0}, Lcom/g/gysdk/a/aw;->d(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_1

    sget-object p0, Lcom/g/gysdk/GyErrorCode;->NO_MOBILE_DATA:Lcom/g/gysdk/GyErrorCode;

    return-object p0

    :cond_1
    sget-object p0, Lcom/g/gysdk/GyErrorCode;->SUCCESS:Lcom/g/gysdk/GyErrorCode;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    invoke-static {p0}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/Throwable;)V

    sget-object p0, Lcom/g/gysdk/GyErrorCode;->UNKNOWN_ERROR:Lcom/g/gysdk/GyErrorCode;

    return-object p0
.end method

.method private static a()Lcom/g/gysdk/a/ax;
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/g/gysdk/a/d;->c()Landroid/content/Context;

    move-result-object v0

    const-string v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimOperator()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, 0x2f60c77

    if-eq v1, v2, :cond_1

    const v2, 0x2f60c8e

    if-eq v1, v2, :cond_0

    packed-switch v1, :pswitch_data_0

    goto :goto_3

    :pswitch_0
    const-string v1, "46007"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :pswitch_1
    const-string v1, "46006"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_2

    :pswitch_2
    const-string v1, "46005"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    :pswitch_3
    const-string v1, "46004"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :pswitch_4
    const-string v1, "46003"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    :pswitch_5
    const-string v1, "46002"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :pswitch_6
    const-string v1, "46001"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_2

    :pswitch_7
    const-string v1, "46000"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    :goto_0
    sget-object v0, Lcom/g/gysdk/a/ax;->b:Lcom/g/gysdk/a/ax;

    return-object v0

    :cond_0
    const-string v1, "46011"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    :goto_1
    sget-object v0, Lcom/g/gysdk/a/ax;->d:Lcom/g/gysdk/a/ax;

    return-object v0

    :cond_1
    const-string v1, "46009"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    :goto_2
    sget-object v0, Lcom/g/gysdk/a/ax;->c:Lcom/g/gysdk/a/ax;

    return-object v0

    :cond_2
    :goto_3
    sget-object v1, Lcom/g/gysdk/a/ax;->a:Lcom/g/gysdk/a/ax;

    iput-object v0, v1, Lcom/g/gysdk/a/ax;->f:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/Throwable;)V

    :cond_3
    :goto_4
    sget-object v0, Lcom/g/gysdk/a/ax;->a:Lcom/g/gysdk/a/ax;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x2f60c6e
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static a(I)Lcom/g/gysdk/a/ax;
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/d$a;->a:Lcom/g/gysdk/a/d$a;

    invoke-static {v0}, Lcom/g/gysdk/a/d;->a(Lcom/g/gysdk/a/d$a;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "DEBUG_UI\u6a21\u5f0f"

    invoke-static {p0}, Lcom/g/gysdk/a/ao;->c(Ljava/lang/String;)V

    sget-object p0, Lcom/g/gysdk/a/ax;->c:Lcom/g/gysdk/a/ax;

    return-object p0

    :cond_0
    const/4 v0, -0x2

    if-gt p0, v0, :cond_1

    sget-object p0, Lcom/g/gysdk/a/aw;->a:Lcom/g/gysdk/a/ax;

    return-object p0

    :cond_1
    const/4 v0, -0x1

    if-ne p0, v0, :cond_2

    invoke-static {}, Lcom/g/gysdk/a/aw;->a()Lcom/g/gysdk/a/ax;

    move-result-object p0

    sput-object p0, Lcom/g/gysdk/a/aw;->a:Lcom/g/gysdk/a/ax;

    return-object p0

    :cond_2
    invoke-static {p0}, Lcom/g/gysdk/a/ax;->a(I)Lcom/g/gysdk/a/ax;

    move-result-object p0

    return-object p0
.end method

.method public static b(Landroid/content/Context;)Z
    .locals 2

    const/4 v0, 0x1

    :try_start_0
    const-string v1, "connectivity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0

    :catchall_0
    move-exception p0

    invoke-static {p0}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/Throwable;)V

    return v0
.end method

.method public static c(Landroid/content/Context;)Z
    .locals 2

    const/4 v0, 0x1

    :try_start_0
    const-string v1, "phone"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/TelephonyManager;

    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getSimState()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    if-eq p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :catchall_0
    move-exception p0

    invoke-static {p0}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/Throwable;)V

    :goto_0
    return v0
.end method

.method public static d(Landroid/content/Context;)Z
    .locals 4

    const/4 v0, 0x1

    :try_start_0
    const-string v1, "connectivity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    const-class v1, Landroid/net/ConnectivityManager;

    const-string v2, "getMobileDataEnabled"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    invoke-virtual {v1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    invoke-static {p0}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/Throwable;)V

    return v0
.end method

.method public static e(Landroid/content/Context;)I
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_0
    const-string v2, "connectivity"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/ConnectivityManager;

    invoke-virtual {v2, v1}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroid/net/NetworkInfo;->isConnectedOrConnecting()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    goto :goto_1

    :catchall_0
    move-exception v2

    const-string v3, "getNetworkType error"

    invoke-static {v3, v2}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    const/4 v2, 0x1

    :goto_1
    invoke-static {p0}, Lcom/g/gysdk/a/aw;->a(Landroid/content/Context;)Lcom/g/gysdk/GyErrorCode;

    move-result-object p0

    sget-object v3, Lcom/g/gysdk/GyErrorCode;->SUCCESS:Lcom/g/gysdk/GyErrorCode;

    if-ne p0, v3, :cond_1

    const/4 v0, 0x1

    :cond_1
    if-eqz v2, :cond_2

    add-int/lit8 v0, v0, 0x2

    :cond_2
    return v0
.end method

.method public static f(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    const-string v0, ""

    :try_start_0
    const-string v1, "android.permission.READ_PHONE_STATE"

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Lcom/getui/gtc/base/util/CommonUtil;->hasPermission(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    const-string p0, "getRadioType: hasPermission(READ_PHONE_STATE) return false"

    invoke-static {p0}, Lcom/g/gysdk/a/ap;->c(Ljava/lang/String;)V

    return-object v0

    :cond_0
    const-string v1, "phone"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/TelephonyManager;

    if-eqz p0, :cond_2

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt v1, v2, :cond_1

    invoke-static {p0}, Lcom/g/gysdk/a/z$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/TelephonyManager;)I

    move-result v2

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result v2

    :cond_2
    :goto_0
    packed-switch v2, :pswitch_data_0

    :pswitch_0
    return-object v0

    :pswitch_1
    const-string p0, "5G"

    return-object p0

    :pswitch_2
    const-string p0, "4G"

    return-object p0

    :pswitch_3
    const-string p0, "3G"

    return-object p0

    :pswitch_4
    const-string p0, "2G"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    const-string v1, "getRadioType error"

    invoke-static {v1, p0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_3
        :pswitch_3
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
