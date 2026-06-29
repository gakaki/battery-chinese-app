.class public Lcom/aliyun/ams/emas/push/h;
.super Ljava/lang/Object;
.source "Taobao"


# static fields
.field public static a:Ljava/lang/String;

.field private static b:Ljava/lang/Class;

.field private static c:Lcom/aliyun/ams/emas/push/f;

.field private static d:Lcom/aliyun/ams/emas/push/IReportPushArrive;

.field private static e:I

.field private static f:I

.field private static g:Landroid/content/SharedPreferences;

.field private static h:Ljava/util/Random;

.field public static final imortantLogger:Lcom/alibaba/sdk/android/logger/ILog;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "[MPS]"

    .line 21
    invoke-static {v0}, Lcom/taobao/accs/utl/AccsLogger;->getLogger(Ljava/lang/Object;)Lcom/alibaba/sdk/android/logger/ILog;

    move-result-object v0

    sput-object v0, Lcom/aliyun/ams/emas/push/h;->imortantLogger:Lcom/alibaba/sdk/android/logger/ILog;

    const-string v0, "com.alibaba.sdk.android.push.NOTIFY_ACTION"

    .line 23
    sput-object v0, Lcom/aliyun/ams/emas/push/h;->a:Ljava/lang/String;

    const/4 v0, 0x0

    .line 25
    sput-object v0, Lcom/aliyun/ams/emas/push/h;->b:Ljava/lang/Class;

    .line 27
    sput-object v0, Lcom/aliyun/ams/emas/push/h;->c:Lcom/aliyun/ams/emas/push/f;

    .line 28
    sput-object v0, Lcom/aliyun/ams/emas/push/h;->d:Lcom/aliyun/ams/emas/push/IReportPushArrive;

    const/4 v1, 0x0

    .line 30
    sput v1, Lcom/aliyun/ams/emas/push/h;->e:I

    .line 32
    sput v1, Lcom/aliyun/ams/emas/push/h;->f:I

    .line 34
    sput-object v0, Lcom/aliyun/ams/emas/push/h;->g:Landroid/content/SharedPreferences;

    .line 35
    sput-object v0, Lcom/aliyun/ams/emas/push/h;->h:Ljava/util/Random;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Ljava/lang/Class;
    .locals 1

    .line 67
    sget-object v0, Lcom/aliyun/ams/emas/push/h;->b:Ljava/lang/Class;

    return-object v0
.end method

.method public static a(IIIILcom/aliyun/ams/emas/push/CommonCallback;)V
    .locals 6

    .line 91
    sget-object v0, Lcom/aliyun/ams/emas/push/h;->c:Lcom/aliyun/ams/emas/push/f;

    move v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/aliyun/ams/emas/push/f;->a(IIIILcom/aliyun/ams/emas/push/CommonCallback;)V

    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .locals 2

    .line 39
    new-instance v0, Lcom/aliyun/ams/emas/push/f;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/aliyun/ams/emas/push/f;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/aliyun/ams/emas/push/h;->c:Lcom/aliyun/ams/emas/push/f;

    .line 40
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    sput-object p0, Lcom/aliyun/ams/emas/push/h;->g:Landroid/content/SharedPreferences;

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 1

    .line 111
    sget-object v0, Lcom/aliyun/ams/emas/push/h;->d:Lcom/aliyun/ams/emas/push/IReportPushArrive;

    if-eqz v0, :cond_0

    .line 112
    invoke-interface {v0, p0, p1, p2}, Lcom/aliyun/ams/emas/push/IReportPushArrive;->reportPushArrive(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method public static a(Lcom/aliyun/ams/emas/push/IReportPushArrive;)V
    .locals 0

    .line 49
    sput-object p0, Lcom/aliyun/ams/emas/push/h;->d:Lcom/aliyun/ams/emas/push/IReportPushArrive;

    return-void
.end method

.method public static a(Lcom/aliyun/ams/emas/push/notification/CPushMessage;)V
    .locals 1

    .line 161
    sget-object v0, Lcom/aliyun/ams/emas/push/h;->c:Lcom/aliyun/ams/emas/push/f;

    invoke-virtual {v0, p0}, Lcom/aliyun/ams/emas/push/f;->a(Lcom/aliyun/ams/emas/push/notification/CPushMessage;)V

    return-void
.end method

.method public static a(Ljava/lang/Class;)V
    .locals 0

    .line 58
    sput-object p0, Lcom/aliyun/ams/emas/push/h;->b:Ljava/lang/Class;

    return-void
.end method

.method public static a(Z)V
    .locals 1

    .line 76
    sget-object v0, Lcom/aliyun/ams/emas/push/h;->c:Lcom/aliyun/ams/emas/push/f;

    invoke-virtual {v0, p0}, Lcom/aliyun/ams/emas/push/f;->a(Z)V

    return-void
.end method

.method public static b(Lcom/aliyun/ams/emas/push/notification/CPushMessage;)V
    .locals 1

    .line 170
    sget-object v0, Lcom/aliyun/ams/emas/push/h;->c:Lcom/aliyun/ams/emas/push/f;

    invoke-virtual {v0, p0}, Lcom/aliyun/ams/emas/push/f;->b(Lcom/aliyun/ams/emas/push/notification/CPushMessage;)V

    return-void
.end method

.method public static b()Z
    .locals 1

    .line 100
    sget-object v0, Lcom/aliyun/ams/emas/push/h;->c:Lcom/aliyun/ams/emas/push/f;

    invoke-virtual {v0}, Lcom/aliyun/ams/emas/push/f;->a()Z

    move-result v0

    return v0
.end method

.method public static c()I
    .locals 3

    .line 122
    sget v0, Lcom/aliyun/ams/emas/push/h;->f:I

    if-nez v0, :cond_1

    .line 123
    sget-object v0, Lcom/aliyun/ams/emas/push/h;->h:Ljava/util/Random;

    if-nez v0, :cond_0

    .line 124
    new-instance v0, Ljava/util/Random;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/Random;-><init>(J)V

    sput-object v0, Lcom/aliyun/ams/emas/push/h;->h:Ljava/util/Random;

    .line 127
    :cond_0
    sget-object v0, Lcom/aliyun/ams/emas/push/h;->h:Ljava/util/Random;

    const v1, 0xf4240

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    sput v0, Lcom/aliyun/ams/emas/push/h;->f:I

    if-gez v0, :cond_1

    mul-int/lit8 v0, v0, -0x1

    .line 129
    sput v0, Lcom/aliyun/ams/emas/push/h;->f:I

    .line 132
    :cond_1
    sget v0, Lcom/aliyun/ams/emas/push/h;->f:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/aliyun/ams/emas/push/h;->f:I

    return v0
.end method

.method public static d()I
    .locals 3

    .line 141
    sget v0, Lcom/aliyun/ams/emas/push/h;->e:I

    if-nez v0, :cond_1

    .line 142
    sget-object v0, Lcom/aliyun/ams/emas/push/h;->h:Ljava/util/Random;

    if-nez v0, :cond_0

    .line 143
    new-instance v0, Ljava/util/Random;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/Random;-><init>(J)V

    sput-object v0, Lcom/aliyun/ams/emas/push/h;->h:Ljava/util/Random;

    .line 146
    :cond_0
    sget-object v0, Lcom/aliyun/ams/emas/push/h;->h:Ljava/util/Random;

    const v1, 0xf4240

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    sput v0, Lcom/aliyun/ams/emas/push/h;->e:I

    if-gez v0, :cond_1

    mul-int/lit8 v0, v0, -0x1

    .line 148
    sput v0, Lcom/aliyun/ams/emas/push/h;->e:I

    .line 152
    :cond_1
    sget v0, Lcom/aliyun/ams/emas/push/h;->e:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/aliyun/ams/emas/push/h;->e:I

    return v0
.end method
