.class public Lcom/g/gysdk/GYManager;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/g/gysdk/GYManager$a;
    }
.end annotation


# static fields
.field public static final TIMEOUT_MAX:I = 0x4e20

.field public static final TIMEOUT_MIN:I = 0x3e8


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(I)I
    .locals 3

    const/16 v0, 0x4e20

    const-string v1, "GyManager.checkTimeout:"

    if-gez p0, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " < 0, change to:20000"

    :goto_0
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/String;)V

    return v0

    :cond_0
    const/16 v2, 0x3e8

    if-ge p0, v2, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " too small, change to:1000"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/String;)V

    return v2

    :cond_1
    if-le p0, v0, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " too large, change to:20000"

    goto :goto_0

    :cond_2
    return p0
.end method

.method private b(I)V
    .locals 2

    const-string v0, "GyManager.setTestMode"

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->d(Ljava/lang/String;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v1, "test"

    invoke-virtual {v0, v1, p1}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;I)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/ao$a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/String;)V

    sput p1, Lcom/g/gysdk/a/d;->a:I

    return-void
.end method

.method public static getInstance()Lcom/g/gysdk/GYManager;
    .locals 1

    invoke-static {}, Lcom/g/gysdk/GYManager$a;->a()Lcom/g/gysdk/GYManager;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public addRegisterViewConfig(Ljava/lang/String;Lcom/cmic/sso/sdk/AuthRegisterViewConfig;)V
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, "Deprecated GyManager.addRegisterViewConfig"

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->d(Ljava/lang/String;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {v0, v1, p1}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v1, "viewConfig"

    invoke-virtual {v0, v1, p2}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v1, "please use"

    const-string v2, "eAccountLogin(EloginActivityParam, int, GyCallBack) on your activity created"

    invoke-virtual {v0, v1, v2}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/ao$a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/String;)V

    invoke-static {}, Lcom/g/gysdk/cta/b;->a()Lcom/g/gysdk/cta/b;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/g/gysdk/cta/b;->a(Ljava/lang/String;Lcom/cmic/sso/sdk/AuthRegisterViewConfig;)V

    return-void
.end method

.method public cancelELogin()V
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, "Deprecated GyManager.cancelELogin"

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->d(Ljava/lang/String;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v1, "please use"

    const-string v2, "eAccountLogin(EloginActivityParam, int, GyCallBack) on your activity created"

    invoke-virtual {v0, v1, v2}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/ao$a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/String;)V

    invoke-static {}, Lcom/g/gysdk/cta/b;->a()Lcom/g/gysdk/cta/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/cta/b;->c()V

    return-void
.end method

.method public eAccountLogin(Lcom/g/gysdk/EloginActivityParam;ILcom/g/gysdk/GyCallBack;)V
    .locals 3

    const/4 v0, 0x3

    sput v0, Lcom/g/gysdk/a/d;->m:I

    const/4 v1, 0x1

    if-nez p1, :cond_0

    const/4 v0, 0x1

    :cond_0
    sput v0, Lcom/g/gysdk/a/d;->n:I

    const-string v0, "GyManager.eAccountLogin"

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->d(Ljava/lang/String;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v2, "activityParam"

    invoke-virtual {v0, v2, p1}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v2, "gyCallBack"

    invoke-virtual {v0, v2, p3}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/ao$a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->a(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/g/gysdk/GYManager;->a(I)I

    move-result p2

    new-instance v0, Lcom/g/gysdk/a;

    invoke-direct {v0, p3, v1}, Lcom/g/gysdk/a;-><init>(Lcom/g/gysdk/GyCallBack;Z)V

    invoke-static {v1, p1, p2, v0}, Lcom/g/gysdk/a/c;->a(ZLcom/g/gysdk/EloginActivityParam;ILcom/g/gysdk/a;)V

    return-void
.end method

.method public eAccountLogin(Lcom/g/gysdk/cta/ELoginThemeConfig;Lcom/g/gysdk/GyCallBack;)V
    .locals 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x2

    sput v0, Lcom/g/gysdk/a/d;->m:I

    const/4 v1, 0x1

    if-nez p1, :cond_0

    const/4 v0, 0x1

    :cond_0
    sput v0, Lcom/g/gysdk/a/d;->n:I

    const-string v0, "Deprecated GyManager.eAccountLogin"

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->d(Ljava/lang/String;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v2, "themeConfig"

    invoke-virtual {v0, v2, p1}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v2, "gyCallBack"

    invoke-virtual {v0, v2, p2}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v2, "please use"

    const-string v3, "eAccountLogin(EloginActivityParam, int, GyCallBack) on your activity created"

    invoke-virtual {v0, v2, v3}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/ao$a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/String;)V

    invoke-static {}, Lcom/g/gysdk/cta/b;->a()Lcom/g/gysdk/cta/b;

    move-result-object v0

    new-instance v2, Lcom/g/gysdk/a;

    invoke-direct {v2, p2, v1}, Lcom/g/gysdk/a;-><init>(Lcom/g/gysdk/GyCallBack;Z)V

    invoke-virtual {v0, p1, v2}, Lcom/g/gysdk/cta/b;->a(Lcom/g/gysdk/cta/ELoginThemeConfig;Lcom/g/gysdk/a;)V

    return-void
.end method

.method public ePreLogin(ILcom/g/gysdk/GyCallBack;)V
    .locals 2

    const-string v0, "GyManager.ePreLogin"

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->d(Ljava/lang/String;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v1, "timeout"

    invoke-virtual {v0, v1, p1}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;I)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v1, "gyCallBack"

    invoke-virtual {v0, v1, p2}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/ao$a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->a(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/g/gysdk/GYManager;->a(I)I

    move-result p1

    new-instance v0, Lcom/g/gysdk/a;

    const/4 v1, 0x1

    invoke-direct {v0, p2, v1}, Lcom/g/gysdk/a;-><init>(Lcom/g/gysdk/GyCallBack;Z)V

    invoke-static {p1, v0}, Lcom/g/gysdk/a/c;->a(ILcom/g/gysdk/a;)V

    return-void
.end method

.method public finishAuthActivity()V
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, "Deprecated GyManager.finishAuthActivity"

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->d(Ljava/lang/String;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v1, "please use"

    const-string v2, "eAccountLogin(EloginActivityParam, int, GyCallBack) on your activity created"

    invoke-virtual {v0, v1, v2}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/ao$a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/String;)V

    invoke-static {}, Lcom/g/gysdk/cta/b;->a()Lcom/g/gysdk/cta/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/cta/b;->b()V

    return-void
.end method

.method public getPreLoginResult()Lcom/g/gysdk/GyPreloginResult;
    .locals 1

    const-string v0, "GyManager.getPreLoginResult"

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->d(Ljava/lang/String;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/ao$a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->a(Ljava/lang/String;)V

    invoke-static {}, Lcom/g/gysdk/a/c;->a()Lcom/g/gysdk/GyPreloginResult;

    move-result-object v0

    return-object v0
.end method

.method public getSimCount(Landroid/content/Context;)I
    .locals 0

    invoke-static {p1}, Lcom/g/gysdk/a/ay;->a(Landroid/content/Context;)I

    move-result p1

    return p1
.end method

.method public getVerifyToken(Ljava/lang/String;ILcom/g/gysdk/GyCallBack;)V
    .locals 2

    const-string v0, "GyManager.getVerifyToken"

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->d(Ljava/lang/String;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v1, "phone"

    invoke-virtual {v0, v1, p1}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v1, "timeout"

    invoke-virtual {v0, v1, p2}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;I)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v1, "gyCallBack"

    invoke-virtual {v0, v1, p3}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/ao$a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->a(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/g/gysdk/GYManager;->a(I)I

    move-result p2

    new-instance v0, Lcom/g/gysdk/a;

    const/4 v1, 0x1

    invoke-direct {v0, p3, v1}, Lcom/g/gysdk/a;-><init>(Lcom/g/gysdk/GyCallBack;Z)V

    invoke-static {p1, p2, v0}, Lcom/g/gysdk/a/c;->a(Ljava/lang/String;ILcom/g/gysdk/a;)V

    return-void
.end method

.method public getVersion()Ljava/lang/String;
    .locals 1

    const-string v0, "GY-3.2.0.0"

    return-object v0
.end method

.method public init(Landroid/content/Context;Lcom/g/gysdk/GyCallBack;)V
    .locals 0

    invoke-static {p1}, Lcom/g/gysdk/GyConfig;->with(Landroid/content/Context;)Lcom/g/gysdk/GyConfig$Builder;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/g/gysdk/GyConfig$Builder;->callBack(Lcom/g/gysdk/GyCallBack;)Lcom/g/gysdk/GyConfig$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/g/gysdk/GyConfig$Builder;->build()Lcom/g/gysdk/GyConfig;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/g/gysdk/GYManager;->init(Lcom/g/gysdk/GyConfig;)V

    return-void
.end method

.method public init(Lcom/g/gysdk/GyConfig;)V
    .locals 3

    if-nez p1, :cond_0

    const-string p1, "GyManager.init gyConfig==null"

    invoke-static {p1}, Lcom/g/gysdk/a/ao;->c(Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x2

    sput v0, Lcom/g/gysdk/a/d;->l:I

    iget-boolean v0, p1, Lcom/g/gysdk/GyConfig;->i:Z

    sput-boolean v0, Lcom/g/gysdk/a/ao;->b:Z

    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/g/gysdk/a/t;->a(Lcom/g/gysdk/GyConfig;)V

    iget-object v0, p1, Lcom/g/gysdk/GyConfig;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/g/gysdk/a/d;->a(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "GyManager.init "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->a(Ljava/lang/String;)V

    iget-object v0, p1, Lcom/g/gysdk/GyConfig;->a:Landroid/content/Context;

    new-instance v1, Lcom/g/gysdk/a;

    iget-object p1, p1, Lcom/g/gysdk/GyConfig;->l:Lcom/g/gysdk/GyCallBack;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lcom/g/gysdk/a;-><init>(Lcom/g/gysdk/GyCallBack;Z)V

    invoke-static {v0, v1}, Lcom/g/gysdk/a/c;->a(Landroid/content/Context;Lcom/g/gysdk/a;)V

    return-void
.end method

.method public isPreLoginResultValid()Z
    .locals 1

    const-string v0, "GyManager.isPreLoginResultValid"

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->d(Ljava/lang/String;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/ao$a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->a(Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/g/gysdk/a/c;->a(Z)Z

    move-result v0

    return v0
.end method

.method public isPrivacyChecked()Z
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, "Deprecated GyManager.isPrivacyChecked"

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->d(Ljava/lang/String;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v1, "please use"

    const-string v2, "eAccountLogin(EloginActivityParam, int, GyCallBack) on your activity created"

    invoke-virtual {v0, v1, v2}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/ao$a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/String;)V

    invoke-static {}, Lcom/g/gysdk/cta/b;->a()Lcom/g/gysdk/cta/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/cta/b;->j()Z

    move-result v0

    return v0
.end method

.method public login(ILcom/g/gysdk/cta/ELoginThemeConfig;Lcom/g/gysdk/GyCallBack;)V
    .locals 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x1

    sput v0, Lcom/g/gysdk/a/d;->m:I

    if-nez p2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    :goto_0
    sput v1, Lcom/g/gysdk/a/d;->n:I

    const-string v1, "Deprecated GYManager.login"

    invoke-static {v1}, Lcom/g/gysdk/a/ao;->d(Ljava/lang/String;)Lcom/g/gysdk/a/ao$a;

    move-result-object v1

    const-string v2, "timeout"

    invoke-virtual {v1, v2, p1}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;I)Lcom/g/gysdk/a/ao$a;

    move-result-object v1

    const-string v2, "config"

    invoke-virtual {v1, v2, p2}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/g/gysdk/a/ao$a;

    move-result-object v1

    const-string v2, "gyCallBack"

    invoke-virtual {v1, v2, p3}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/g/gysdk/a/ao$a;

    move-result-object v1

    const-string v2, "please contact"

    const-string v3, "us"

    invoke-virtual {v1, v2, v3}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/g/gysdk/a/ao$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/g/gysdk/a/ao$a;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/g/gysdk/GYManager;->a(I)I

    move-result p1

    invoke-static {}, Lcom/g/gysdk/cta/b;->a()Lcom/g/gysdk/cta/b;

    move-result-object v1

    new-instance v2, Lcom/g/gysdk/a;

    invoke-direct {v2, p3, v0}, Lcom/g/gysdk/a;-><init>(Lcom/g/gysdk/GyCallBack;Z)V

    invoke-virtual {v1, p1, p2, v2}, Lcom/g/gysdk/cta/b;->a(ILcom/g/gysdk/cta/ELoginThemeConfig;Lcom/g/gysdk/a;)V

    return-void
.end method

.method public preInit(Landroid/content/Context;)V
    .locals 1

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/g/gysdk/view/c;->a()Lcom/g/gysdk/view/c;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/g/gysdk/view/c;->a(Landroid/content/Context;)V

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "context cannot be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public releaseAll()V
    .locals 1

    invoke-static {}, Lcom/g/gysdk/view/c;->a()Lcom/g/gysdk/view/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/view/c;->b()V

    return-void
.end method

.method public releaseNetwork()V
    .locals 1

    invoke-static {}, Lcom/g/gysdk/a/ac;->a()Lcom/g/gysdk/a/ac;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/ac;->e()V

    return-void
.end method

.method public requestNetwork(Landroid/content/Context;)V
    .locals 1

    invoke-static {}, Lcom/g/gysdk/a/ac;->a()Lcom/g/gysdk/a/ac;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/g/gysdk/a/ac;->a(Landroid/content/Context;)V

    return-void
.end method

.method public setAdvertisingIdEnable(Landroid/content/Context;Z)Z
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/getui/gtc/dim/DimManager;->getInstance()Lcom/getui/gtc/dim/DimManager;

    move-result-object v0

    const-string v1, "dim-2-3-9-1"

    sget-object v2, Lcom/getui/gtc/dim/Caller;->GY:Lcom/getui/gtc/dim/Caller;

    invoke-virtual {v2}, Lcom/getui/gtc/dim/Caller;->name()Ljava/lang/String;

    move-result-object v2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, v1, v2, p2}, Lcom/getui/gtc/dim/DimManager;->setSetting(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return p1
.end method

.method public setAdvertisingIdInterval(Landroid/content/Context;J)Z
    .locals 5

    :try_start_0
    invoke-static {}, Lcom/getui/gtc/dim/DimManager;->getInstance()Lcom/getui/gtc/dim/DimManager;

    move-result-object v0

    const-string v1, "dim-2-3-9-2"

    sget-object v2, Lcom/getui/gtc/dim/Caller;->GY:Lcom/getui/gtc/dim/Caller;

    invoke-virtual {v2}, Lcom/getui/gtc/dim/Caller;->name()Ljava/lang/String;

    move-result-object v2

    const-wide/32 v3, 0x36ee80

    mul-long p2, p2, v3

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, v1, v2, p2}, Lcom/getui/gtc/dim/DimManager;->setSetting(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return p1
.end method

.method public setAppListInterval(Landroid/content/Context;J)Z
    .locals 5

    :try_start_0
    invoke-static {}, Lcom/getui/gtc/dim/DimManager;->getInstance()Lcom/getui/gtc/dim/DimManager;

    move-result-object v0

    const-string v1, "dim-2-3-1-2"

    sget-object v2, Lcom/getui/gtc/dim/Caller;->GY:Lcom/getui/gtc/dim/Caller;

    invoke-virtual {v2}, Lcom/getui/gtc/dim/Caller;->name()Ljava/lang/String;

    move-result-object v2

    const-wide/32 v3, 0x36ee80

    mul-long p2, p2, v3

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, v1, v2, p2}, Lcom/getui/gtc/dim/DimManager;->setSetting(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return p1
.end method

.method public setAuthPageListener(Lcom/g/gysdk/cta/AuthPageListener;)V
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, "Deprecated GyManager.setAuthPageListener"

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->d(Ljava/lang/String;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v1, "authPageListener"

    invoke-virtual {v0, v1, p1}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v1, "please use"

    const-string v2, "eAccountLogin(EloginActivityParam, int, GyCallBack) on your activity created"

    invoke-virtual {v0, v1, v2}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/ao$a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/String;)V

    invoke-static {}, Lcom/g/gysdk/cta/b;->a()Lcom/g/gysdk/cta/b;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/g/gysdk/cta/b;->a(Lcom/g/gysdk/cta/AuthPageListener;)V

    return-void
.end method

.method public setCellInfoEnable(Landroid/content/Context;Z)Z
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/getui/gtc/dim/DimManager;->getInstance()Lcom/getui/gtc/dim/DimManager;

    move-result-object v0

    const-string v1, "dim-2-3-10-1"

    sget-object v2, Lcom/getui/gtc/dim/Caller;->GY:Lcom/getui/gtc/dim/Caller;

    invoke-virtual {v2}, Lcom/getui/gtc/dim/Caller;->name()Ljava/lang/String;

    move-result-object v2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, v1, v2, p2}, Lcom/getui/gtc/dim/DimManager;->setSetting(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return p1
.end method

.method public setCellInfoInterval(Landroid/content/Context;J)Z
    .locals 5

    :try_start_0
    invoke-static {}, Lcom/getui/gtc/dim/DimManager;->getInstance()Lcom/getui/gtc/dim/DimManager;

    move-result-object v0

    const-string v1, "dim-2-3-10-2"

    sget-object v2, Lcom/getui/gtc/dim/Caller;->GY:Lcom/getui/gtc/dim/Caller;

    invoke-virtual {v2}, Lcom/getui/gtc/dim/Caller;->name()Ljava/lang/String;

    move-result-object v2

    const-wide/16 v3, 0x3e8

    mul-long p2, p2, v3

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, v1, v2, p2}, Lcom/getui/gtc/dim/DimManager;->setSetting(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return p1
.end method

.method public setChannel(Ljava/lang/String;)V
    .locals 2

    const-string v0, "GyManager.setChannel"

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->d(Ljava/lang/String;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v1, "channel"

    invoke-virtual {v0, v1, p1}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/ao$a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/g/gysdk/a/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public setDebug(Z)V
    .locals 2

    const-string v0, "GyManager.setDebug"

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->d(Ljava/lang/String;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v1, "isDebug"

    invoke-virtual {v0, v1, p1}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Z)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/ao$a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->a(Ljava/lang/String;)V

    sput-boolean p1, Lcom/g/gysdk/a/ao;->b:Z

    return-void
.end method

.method public setELoginDebug(Z)V
    .locals 2

    const-string v0, "GyManager.setELoginDebug"

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->d(Ljava/lang/String;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v1, "debug"

    invoke-virtual {v0, v1, p1}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Z)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/ao$a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->a(Ljava/lang/String;)V

    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/g/gysdk/a/t;->a(Z)V

    return-void
.end method

.method public setIccidEnable(Landroid/content/Context;Z)Z
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/getui/gtc/dim/DimManager;->getInstance()Lcom/getui/gtc/dim/DimManager;

    move-result-object v0

    const-string v1, "dim-2-3-7-1"

    sget-object v2, Lcom/getui/gtc/dim/Caller;->GY:Lcom/getui/gtc/dim/Caller;

    invoke-virtual {v2}, Lcom/getui/gtc/dim/Caller;->name()Ljava/lang/String;

    move-result-object v2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, v1, v2, p2}, Lcom/getui/gtc/dim/DimManager;->setSetting(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return p1
.end method

.method public setIccidInterval(Landroid/content/Context;J)Z
    .locals 5

    :try_start_0
    invoke-static {}, Lcom/getui/gtc/dim/DimManager;->getInstance()Lcom/getui/gtc/dim/DimManager;

    move-result-object v0

    const-string v1, "dim-2-3-7-2"

    sget-object v2, Lcom/getui/gtc/dim/Caller;->GY:Lcom/getui/gtc/dim/Caller;

    invoke-virtual {v2}, Lcom/getui/gtc/dim/Caller;->name()Ljava/lang/String;

    move-result-object v2

    const-wide/32 v3, 0x36ee80

    mul-long p2, p2, v3

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, v1, v2, p2}, Lcom/getui/gtc/dim/DimManager;->setSetting(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return p1
.end method

.method public setImeiEnable(Landroid/content/Context;Z)Z
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/getui/gtc/dim/DimManager;->getInstance()Lcom/getui/gtc/dim/DimManager;

    move-result-object v0

    const-string v1, "dim-2-3-4-1"

    sget-object v2, Lcom/getui/gtc/dim/Caller;->GY:Lcom/getui/gtc/dim/Caller;

    invoke-virtual {v2}, Lcom/getui/gtc/dim/Caller;->name()Ljava/lang/String;

    move-result-object v2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, v1, v2, p2}, Lcom/getui/gtc/dim/DimManager;->setSetting(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return p1
.end method

.method public setImeiInterval(Landroid/content/Context;J)Z
    .locals 5

    :try_start_0
    invoke-static {}, Lcom/getui/gtc/dim/DimManager;->getInstance()Lcom/getui/gtc/dim/DimManager;

    move-result-object v0

    const-string v1, "dim-2-3-4-2"

    sget-object v2, Lcom/getui/gtc/dim/Caller;->GY:Lcom/getui/gtc/dim/Caller;

    invoke-virtual {v2}, Lcom/getui/gtc/dim/Caller;->name()Ljava/lang/String;

    move-result-object v2

    const-wide/32 v3, 0x36ee80

    mul-long p2, p2, v3

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, v1, v2, p2}, Lcom/getui/gtc/dim/DimManager;->setSetting(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return p1
.end method

.method public setImsiEnable(Landroid/content/Context;Z)Z
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/getui/gtc/dim/DimManager;->getInstance()Lcom/getui/gtc/dim/DimManager;

    move-result-object v0

    const-string v1, "dim-2-3-5-1"

    sget-object v2, Lcom/getui/gtc/dim/Caller;->GY:Lcom/getui/gtc/dim/Caller;

    invoke-virtual {v2}, Lcom/getui/gtc/dim/Caller;->name()Ljava/lang/String;

    move-result-object v2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, v1, v2, p2}, Lcom/getui/gtc/dim/DimManager;->setSetting(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return p1
.end method

.method public setImsiInterval(Landroid/content/Context;J)Z
    .locals 5

    :try_start_0
    invoke-static {}, Lcom/getui/gtc/dim/DimManager;->getInstance()Lcom/getui/gtc/dim/DimManager;

    move-result-object v0

    const-string v1, "dim-2-3-5-2"

    sget-object v2, Lcom/getui/gtc/dim/Caller;->GY:Lcom/getui/gtc/dim/Caller;

    invoke-virtual {v2}, Lcom/getui/gtc/dim/Caller;->name()Ljava/lang/String;

    move-result-object v2

    const-wide/32 v3, 0x36ee80

    mul-long p2, p2, v3

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, v1, v2, p2}, Lcom/getui/gtc/dim/DimManager;->setSetting(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return p1
.end method

.method public setLocationInterval(Landroid/content/Context;J)Z
    .locals 6

    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/getui/gtc/dim/DimManager;->getInstance()Lcom/getui/gtc/dim/DimManager;

    move-result-object v1

    const-string v2, "dim-2-3-3-2"

    sget-object v3, Lcom/getui/gtc/dim/Caller;->GY:Lcom/getui/gtc/dim/Caller;

    invoke-virtual {v3}, Lcom/getui/gtc/dim/Caller;->name()Ljava/lang/String;

    move-result-object v3

    const-wide/16 v4, 0x3e8

    mul-long p2, p2, v4

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, p1, v2, v3, v4}, Lcom/getui/gtc/dim/DimManager;->setSetting(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    invoke-static {}, Lcom/getui/gtc/dim/DimManager;->getInstance()Lcom/getui/gtc/dim/DimManager;

    move-result-object v2

    const-string v3, "dim-2-3-2-2"

    sget-object v4, Lcom/getui/gtc/dim/Caller;->GY:Lcom/getui/gtc/dim/Caller;

    invoke-virtual {v4}, Lcom/getui/gtc/dim/Caller;->name()Ljava/lang/String;

    move-result-object v4

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, p1, v3, v4, v5}, Lcom/getui/gtc/dim/DimManager;->setSetting(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    invoke-static {}, Lcom/getui/gtc/dim/DimManager;->getInstance()Lcom/getui/gtc/dim/DimManager;

    move-result-object v3

    const-string v4, "dim-2-3-13-2"

    sget-object v5, Lcom/getui/gtc/dim/Caller;->GY:Lcom/getui/gtc/dim/Caller;

    invoke-virtual {v5}, Lcom/getui/gtc/dim/Caller;->name()Ljava/lang/String;

    move-result-object v5

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v3, p1, v4, v5, p2}, Lcom/getui/gtc/dim/DimManager;->setSetting(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    if-eqz v2, :cond_0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v0

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/Throwable;)V

    return v0
.end method

.method public setMacEnable(Landroid/content/Context;Z)Z
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/getui/gtc/dim/DimManager;->getInstance()Lcom/getui/gtc/dim/DimManager;

    move-result-object v0

    const-string v1, "dim-2-3-6-1"

    sget-object v2, Lcom/getui/gtc/dim/Caller;->GY:Lcom/getui/gtc/dim/Caller;

    invoke-virtual {v2}, Lcom/getui/gtc/dim/Caller;->name()Ljava/lang/String;

    move-result-object v2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, v1, v2, p2}, Lcom/getui/gtc/dim/DimManager;->setSetting(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return p1
.end method

.method public setMacInterval(Landroid/content/Context;J)Z
    .locals 5

    :try_start_0
    invoke-static {}, Lcom/getui/gtc/dim/DimManager;->getInstance()Lcom/getui/gtc/dim/DimManager;

    move-result-object v0

    const-string v1, "dim-2-3-6-2"

    sget-object v2, Lcom/getui/gtc/dim/Caller;->GY:Lcom/getui/gtc/dim/Caller;

    invoke-virtual {v2}, Lcom/getui/gtc/dim/Caller;->name()Ljava/lang/String;

    move-result-object v2

    const-wide/32 v3, 0x36ee80

    mul-long p2, p2, v3

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, v1, v2, p2}, Lcom/getui/gtc/dim/DimManager;->setSetting(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return p1
.end method

.method public setSecurity(Landroid/content/Context;Z)Z
    .locals 7

    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/getui/gtc/dim/DimManager;->getInstance()Lcom/getui/gtc/dim/DimManager;

    move-result-object v1

    const-string v2, "dim-2-3-1-1"

    sget-object v3, Lcom/getui/gtc/dim/Caller;->GY:Lcom/getui/gtc/dim/Caller;

    invoke-virtual {v3}, Lcom/getui/gtc/dim/Caller;->name()Ljava/lang/String;

    move-result-object v3

    invoke-static {p2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, p1, v2, v3, v4}, Lcom/getui/gtc/dim/DimManager;->setSetting(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    invoke-static {}, Lcom/getui/gtc/dim/DimManager;->getInstance()Lcom/getui/gtc/dim/DimManager;

    move-result-object v2

    const-string v3, "dim-2-3-3-1"

    sget-object v4, Lcom/getui/gtc/dim/Caller;->GY:Lcom/getui/gtc/dim/Caller;

    invoke-virtual {v4}, Lcom/getui/gtc/dim/Caller;->name()Ljava/lang/String;

    move-result-object v4

    invoke-static {p2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, p1, v3, v4, v5}, Lcom/getui/gtc/dim/DimManager;->setSetting(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    invoke-static {}, Lcom/getui/gtc/dim/DimManager;->getInstance()Lcom/getui/gtc/dim/DimManager;

    move-result-object v3

    const-string v4, "dim-2-3-2-1"

    sget-object v5, Lcom/getui/gtc/dim/Caller;->GY:Lcom/getui/gtc/dim/Caller;

    invoke-virtual {v5}, Lcom/getui/gtc/dim/Caller;->name()Ljava/lang/String;

    move-result-object v5

    invoke-static {p2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, p1, v4, v5, v6}, Lcom/getui/gtc/dim/DimManager;->setSetting(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    invoke-static {}, Lcom/getui/gtc/dim/DimManager;->getInstance()Lcom/getui/gtc/dim/DimManager;

    move-result-object v4

    const-string v5, "dim-2-3-13-1"

    sget-object v6, Lcom/getui/gtc/dim/Caller;->GY:Lcom/getui/gtc/dim/Caller;

    invoke-virtual {v6}, Lcom/getui/gtc/dim/Caller;->name()Ljava/lang/String;

    move-result-object v6

    invoke-static {p2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v4, p1, v5, v6, p2}, Lcom/getui/gtc/dim/DimManager;->setSetting(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    if-eqz v2, :cond_0

    if-eqz v3, :cond_0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v0

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/Throwable;)V

    return v0
.end method

.method public setSerialNumberEnable(Landroid/content/Context;Z)Z
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/getui/gtc/dim/DimManager;->getInstance()Lcom/getui/gtc/dim/DimManager;

    move-result-object v0

    const-string v1, "dim-2-3-8-1"

    sget-object v2, Lcom/getui/gtc/dim/Caller;->GY:Lcom/getui/gtc/dim/Caller;

    invoke-virtual {v2}, Lcom/getui/gtc/dim/Caller;->name()Ljava/lang/String;

    move-result-object v2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, v1, v2, p2}, Lcom/getui/gtc/dim/DimManager;->setSetting(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return p1
.end method

.method public setSerialNumberInterval(Landroid/content/Context;J)Z
    .locals 5

    :try_start_0
    invoke-static {}, Lcom/getui/gtc/dim/DimManager;->getInstance()Lcom/getui/gtc/dim/DimManager;

    move-result-object v0

    const-string v1, "dim-2-3-8-2"

    sget-object v2, Lcom/getui/gtc/dim/Caller;->GY:Lcom/getui/gtc/dim/Caller;

    invoke-virtual {v2}, Lcom/getui/gtc/dim/Caller;->name()Ljava/lang/String;

    move-result-object v2

    const-wide/32 v3, 0x36ee80

    mul-long p2, p2, v3

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, v1, v2, p2}, Lcom/getui/gtc/dim/DimManager;->setSetting(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return p1
.end method

.method public setTestMode(ZZ)V
    .locals 2

    if-nez p1, :cond_0

    if-eqz p2, :cond_1

    :cond_0
    const-string v0, "\u5355\u5143\u6d4b\u8bd5\u6a21\u5f0f\uff0c\u4ec5\u7528\u4e8e\u8c03\u8bd5\uff01\nGyManager.setTestMode"

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->d(Ljava/lang/String;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v1, "onlyDebugUI"

    invoke-virtual {v0, v1, p1}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Z)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v1, "notTokenUpload"

    invoke-virtual {v0, v1, p2}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Z)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/ao$a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->c(Ljava/lang/String;)V

    :cond_1
    if-eqz p2, :cond_2

    const/4 p2, 0x2

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    :goto_0
    or-int/2addr p1, p2

    invoke-direct {p0, p1}, Lcom/g/gysdk/GYManager;->b(I)V

    return-void
.end method

.method public stopLoading()V
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, "Deprecated GyManager.stopLoading"

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->d(Ljava/lang/String;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v1, "please use"

    const-string v2, "eAccountLogin(EloginActivityParam, int, GyCallBack) on your activity created"

    invoke-virtual {v0, v1, v2}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/ao$a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/String;)V

    invoke-static {}, Lcom/g/gysdk/cta/b;->a()Lcom/g/gysdk/cta/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/cta/b;->k()V

    return-void
.end method

.method public verifyPhoneNumber(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/g/gysdk/GyCallBack;)V
    .locals 7

    const-string v0, "GYManager.verifyPhoneNumber"

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->d(Ljava/lang/String;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v1, "accessCode"

    invoke-virtual {v0, v1, p1}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v1, "processId"

    invoke-virtual {v0, v1, p2}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v1, "phone"

    invoke-virtual {v0, v1, p3}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v1, "operatorType"

    invoke-virtual {v0, v1, p4}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;I)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    const-string v1, "gyCallBack"

    invoke-virtual {v0, v1, p5}, Lcom/g/gysdk/a/ao$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/g/gysdk/a/ao$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/ao$a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->a(Ljava/lang/String;)V

    new-instance v6, Lcom/g/gysdk/a;

    const/4 v0, 0x0

    invoke-direct {v6, p5, v0}, Lcom/g/gysdk/a;-><init>(Lcom/g/gysdk/GyCallBack;Z)V

    const/4 v5, -0x1

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    invoke-static/range {v1 .. v6}, Lcom/g/gysdk/a/c;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILcom/g/gysdk/a;)V

    return-void
.end method
