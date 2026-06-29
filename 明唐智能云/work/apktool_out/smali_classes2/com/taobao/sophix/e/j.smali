.class public Lcom/taobao/sophix/e/j;
.super Ljava/lang/Object;
.source "Sophix"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/taobao/sophix/e/j$a;
    }
.end annotation


# static fields
.field private static a:Z = false

.field private static b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/taobao/sophix/e/j$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/taobao/sophix/e/j;->b:Ljava/util/List;

    return-void
.end method

.method public static a(Ljava/lang/String;I)V
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "modelName"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    aput-object p0, v0, v1

    const/4 v1, 0x2

    const-string v2, "sdkVersion"

    aput-object v2, v0, v1

    .line 23
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    const-string v1, "SupportUtils"

    const-string v2, "addModelToBlackList"

    invoke-static {v1, v2, v0}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 24
    new-instance v0, Lcom/taobao/sophix/e/j$a;

    invoke-direct {v0, p0, p1}, Lcom/taobao/sophix/e/j$a;-><init>(Ljava/lang/String;I)V

    .line 25
    sget-object p0, Lcom/taobao/sophix/e/j;->b:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static a()Z
    .locals 1

    .line 29
    sget-boolean v0, Lcom/taobao/sophix/e/j;->a:Z

    if-nez v0, :cond_1

    invoke-static {}, Lcom/taobao/sophix/e/j;->b()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private static b()Z
    .locals 9

    .line 33
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 34
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v2, "isInBlackList"

    const-string v3, "SupportUtils"

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/16 v6, 0xe

    if-ge v1, v6, :cond_0

    new-array v0, v5, [Ljava/lang/Object;

    .line 36
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "don\'t support sdk "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v4

    invoke-static {v3, v2, v0}, Lcom/taobao/sophix/e/d;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return v5

    .line 39
    :cond_0
    sget-object v6, Lcom/taobao/sophix/e/j;->b:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/taobao/sophix/e/j$a;

    .line 40
    iget v8, v7, Lcom/taobao/sophix/e/j$a;->b:I

    if-eq v1, v8, :cond_2

    iget v8, v7, Lcom/taobao/sophix/e/j$a;->b:I

    if-nez v8, :cond_1

    :cond_2
    iget-object v7, v7, Lcom/taobao/sophix/e/j$a;->a:Ljava/lang/String;

    .line 41
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    return v5

    :cond_3
    :try_start_0
    const-string v0, "android.os.SystemProperties"

    .line 47
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "get"

    new-array v6, v5, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    aput-object v7, v6, v4

    invoke-static {v0, v1, v6}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v5, [Ljava/lang/Object;

    const-string v6, "ro.yunos.version"

    aput-object v6, v1, v4

    const/4 v6, 0x0

    .line 48
    invoke-virtual {v0, v6, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 49
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_4

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    const-string v8, "yun os version"

    aput-object v8, v7, v4

    aput-object v1, v7, v5

    .line 50
    invoke-static {v3, v2, v7}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 51
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x15

    if-ge v1, v7, :cond_4

    new-array v0, v5, [Ljava/lang/Object;

    const-string v1, "don\'t support this yun os device"

    aput-object v1, v0, v4

    .line 52
    invoke-static {v3, v2, v0}, Lcom/taobao/sophix/e/d;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return v5

    .line 57
    :cond_4
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x17

    if-ne v1, v7, :cond_5

    sget-boolean v1, Lcom/taobao/sophix/b/b;->f:Z

    if-nez v1, :cond_5

    new-array v1, v5, [Ljava/lang/Object;

    const-string v7, "dalvik.vm.usejit"

    aput-object v7, v1, v4

    .line 58
    invoke-virtual {v0, v6, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 60
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    new-array v0, v5, [Ljava/lang/Object;

    const-string v1, "don\'t support art device with jit enabled of low version"

    aput-object v1, v0, v4

    .line 61
    invoke-static {v3, v2, v0}, Lcom/taobao/sophix/e/d;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v5

    :catch_0
    move-exception v0

    new-array v1, v4, [Ljava/lang/Object;

    .line 66
    invoke-static {v3, v2, v0, v1}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    :cond_5
    return v4
.end method
