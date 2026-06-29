.class public Lcom/alibaba/sdk/android/man/crashreporter/handler/c/b;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/lang/String;II)V
    .locals 7

    const/4 v0, 0x2

    const/4 v1, 0x1

    const-string v2, ""

    if-nez p1, :cond_0

    :try_start_0
    const-string p1, "CRASH_HANDLE"

    goto :goto_0

    :catch_0
    move-exception p0

    goto :goto_2

    :cond_0
    if-ne p1, v1, :cond_1

    const-string p1, "NATIVE_CRASH_HANDLE"

    goto :goto_0

    :cond_1
    if-ne p1, v0, :cond_2

    const-string p1, "ANR_HANDLE"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_2
    move-object p1, v2

    :goto_0
    const/4 v3, 0x0

    :try_start_1
    const-string v4, "com.taobao.statistis.TBS$Ext"

    .line 35
    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_1
    nop

    :goto_1
    if-nez v3, :cond_3

    :try_start_2
    const-string p0, "com.taobao.stdatistis.TBS.Ext is null"

    .line 40
    invoke-static {p0}, Lcom/alibaba/sdk/android/man/crashreporter/b/a;->e(Ljava/lang/String;)V

    return-void

    :cond_3
    const-string v4, "commitEvent"

    const/4 v5, 0x4

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v2, v5, v6

    .line 43
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v5, v1

    aput-object p0, v5, v0

    const/4 p0, 0x3

    aput-object p1, v5, p0

    new-array p0, v6, [Ljava/lang/Class;

    invoke-static {v3, v4, v5, p0}, Lcom/alibaba/sdk/android/man/crashreporter/e/h;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;[Ljava/lang/Class;)Ljava/lang/Object;

    const-string p0, "commitEvent call succ"

    .line 45
    invoke-static {p0}, Lcom/alibaba/sdk/android/man/crashreporter/b/a;->e(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_3

    :goto_2
    const-string p1, "watchDog error."

    .line 48
    invoke-static {p1, p0}, Lcom/alibaba/sdk/android/man/crashreporter/b/a;->d(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_3
    return-void
.end method
