.class public Lcom/ali/telescope/internal/plugins/systemcompoment/g;
.super Ljava/lang/Object;
.source "MessageConstants.java"


# static fields
.field public static aA:I = 0x0

.field public static aB:I = 0x0

.field public static aC:I = 0x0

.field public static aD:I = 0x0

.field public static aE:I = 0x0

.field public static aF:I = 0x0

.field public static aG:I = 0x0

.field public static aH:I = 0x0

.field public static aI:I = 0x4567

.field public static aJ:I

.field public static av:I

.field public static aw:I

.field public static ax:I

.field public static ay:I

.field public static az:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x4567

    add-int/lit8 v0, v0, 0x1

    .line 28
    sput v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aJ:I

    :try_start_0
    const-string v0, "android.app.ActivityThread$H"

    .line 32
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "LAUNCH_ACTIVITY"

    .line 33
    invoke-static {v0, v1}, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->a(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->av:I

    const-string v1, "PAUSE_ACTIVITY"

    .line 34
    invoke-static {v0, v1}, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->a(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aw:I

    const-string v1, "PAUSE_ACTIVITY_FINISHING"

    .line 35
    invoke-static {v0, v1}, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->a(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->ax:I

    const-string v1, "STOP_ACTIVITY_SHOW"

    .line 36
    invoke-static {v0, v1}, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->a(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->ay:I

    const-string v1, "STOP_ACTIVITY_HIDE"

    .line 37
    invoke-static {v0, v1}, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->a(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->az:I

    const-string v1, "RESUME_ACTIVITY"

    .line 38
    invoke-static {v0, v1}, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->a(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aA:I

    const-string v1, "DESTROY_ACTIVITY"

    .line 39
    invoke-static {v0, v1}, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->a(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aB:I

    const-string v1, "RECEIVER"

    .line 40
    invoke-static {v0, v1}, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->a(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aC:I

    const-string v1, "CREATE_SERVICE"

    .line 41
    invoke-static {v0, v1}, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->a(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aD:I

    const-string v1, "SERVICE_ARGS"

    .line 42
    invoke-static {v0, v1}, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->a(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aE:I

    const-string v1, "BIND_SERVICE"

    .line 43
    invoke-static {v0, v1}, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->a(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aF:I

    const-string v1, "UNBIND_SERVICE"

    .line 44
    invoke-static {v0, v1}, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->a(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aG:I

    const-string v1, "STOP_SERVICE"

    .line 45
    invoke-static {v0, v1}, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->a(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aH:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 47
    invoke-static {v0}, Lcom/ali/telescope/util/StrictRuntime;->onHandle(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method private static a(Ljava/lang/Class;Ljava/lang/String;)I
    .locals 0

    .line 53
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 p1, 0x0

    .line 54
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    .line 56
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p0, -0x1

    return p0
.end method

.method public static a(I)Ljava/lang/String;
    .locals 1

    .line 62
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->av:I

    if-ne p0, v0, :cond_0

    const-string p0, "LAUNCH_ACTIVITY"

    return-object p0

    .line 64
    :cond_0
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aw:I

    if-ne p0, v0, :cond_1

    const-string p0, "PAUSE_ACTIVITY"

    return-object p0

    .line 66
    :cond_1
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->ax:I

    if-ne p0, v0, :cond_2

    const-string p0, "PAUSE_ACTIVITY_FINISHING"

    return-object p0

    .line 68
    :cond_2
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->ay:I

    if-ne p0, v0, :cond_3

    const-string p0, "STOP_ACTIVITY_SHOW"

    return-object p0

    .line 70
    :cond_3
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->az:I

    if-ne p0, v0, :cond_4

    const-string p0, "STOP_ACTIVITY_HIDE"

    return-object p0

    .line 72
    :cond_4
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aA:I

    if-ne p0, v0, :cond_5

    const-string p0, "RESUME_ACTIVITY"

    return-object p0

    .line 74
    :cond_5
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aB:I

    if-ne p0, v0, :cond_6

    const-string p0, "DESTROY_ACTIVITY"

    return-object p0

    .line 76
    :cond_6
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aC:I

    if-ne p0, v0, :cond_7

    const-string p0, "RECEIVER"

    return-object p0

    .line 78
    :cond_7
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aD:I

    if-ne p0, v0, :cond_8

    const-string p0, "CREATE_SERVICE"

    return-object p0

    .line 80
    :cond_8
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aE:I

    if-ne p0, v0, :cond_9

    const-string p0, "SERVICE_ARGS"

    return-object p0

    .line 82
    :cond_9
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aF:I

    if-ne p0, v0, :cond_a

    const-string p0, "BIND_SERVICE"

    return-object p0

    .line 84
    :cond_a
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aG:I

    if-ne p0, v0, :cond_b

    const-string p0, "UNBIND_SERVICE"

    return-object p0

    .line 86
    :cond_b
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aH:I

    if-ne p0, v0, :cond_c

    const-string p0, "STOP_SERVICE"

    return-object p0

    .line 88
    :cond_c
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aI:I

    if-ne p0, v0, :cond_d

    const-string p0, "DYNAMICAL_RECEIVE"

    return-object p0

    .line 90
    :cond_d
    sget v0, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aJ:I

    if-ne p0, v0, :cond_e

    const-string p0, "CALL_BACK_SERVICE_CONNECTION"

    return-object p0

    :cond_e
    const-string p0, "OTHER"

    return-object p0
.end method
