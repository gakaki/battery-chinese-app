.class public Luts/sdk/modules/utsProgressNotification/TransparentActivity;
.super Landroid/app/Activity;
.source "index.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0016\u0018\u00002\u00020\u0001B\t\u0008\u0016\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0012\u0010\u0004\u001a\u00020\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0014J\u0010\u0010\u0008\u001a\u00020\u00052\u0006\u0010\t\u001a\u00020\u0001H\u0002\u00a8\u0006\n"
    }
    d2 = {
        "Luts/sdk/modules/utsProgressNotification/TransparentActivity;",
        "Landroid/app/Activity;",
        "<init>",
        "()V",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "fullScreen",
        "activity",
        "uts-progressNotification_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static synthetic $r8$lambda$BVVhotSpIihmn9yozc5UkwuGrgE()Lkotlin/Unit;
    .locals 1

    invoke-static {}, Luts/sdk/modules/utsProgressNotification/TransparentActivity;->onCreate$lambda$1$lambda$0()Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$FvGcfMXj8rzlPOzqv9CDDdIzGrw()Lkotlin/Unit;
    .locals 1

    invoke-static {}, Luts/sdk/modules/utsProgressNotification/TransparentActivity;->onCreate$lambda$3()Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$Kpvrw6_bt8hjHG0O7Ohrz6QNuFE()Lkotlin/Unit;
    .locals 1

    invoke-static {}, Luts/sdk/modules/utsProgressNotification/TransparentActivity;->onCreate$lambda$3$lambda$2()Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$QmMPh6hwWYlqPOz95Q77EeuRYgY()Lkotlin/Unit;
    .locals 1

    invoke-static {}, Luts/sdk/modules/utsProgressNotification/TransparentActivity;->onCreate$lambda$1()Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$dqRZLa6TNBVi581QrGecjDhS8rY(Luts/sdk/modules/utsProgressNotification/TransparentActivity;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Luts/sdk/modules/utsProgressNotification/TransparentActivity;->onCreate$lambda$4(Luts/sdk/modules/utsProgressNotification/TransparentActivity;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .locals 0

    .line 62
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private final fullScreen(Landroid/app/Activity;)V
    .locals 2

    .line 93
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 94
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const-string v1, "getDecorView(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v1, 0x500

    .line 96
    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    const/high16 v0, -0x80000000

    .line 97
    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const/4 v0, 0x0

    .line 98
    invoke-virtual {p1, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    return-void
.end method

.method private static final onCreate$lambda$1()Lkotlin/Unit;
    .locals 1

    .line 70
    invoke-static {}, Luts/sdk/modules/utsProgressNotification/IndexKt;->getGlobalNotificationProgressFinishCallBack()Lkotlin/jvm/functions/Function0;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    :cond_0
    new-instance v0, Luts/sdk/modules/utsProgressNotification/TransparentActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Luts/sdk/modules/utsProgressNotification/TransparentActivity$$ExternalSyntheticLambda4;-><init>()V

    .line 71
    invoke-static {v0}, Luts/sdk/modules/utsProgressNotification/IndexKt;->setGlobalNotificationProgressFinishCallBack(Lkotlin/jvm/functions/Function0;)V

    .line 72
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final onCreate$lambda$1$lambda$0()Lkotlin/Unit;
    .locals 1

    .line 71
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final onCreate$lambda$3()Lkotlin/Unit;
    .locals 1

    .line 78
    invoke-static {}, Luts/sdk/modules/utsProgressNotification/IndexKt;->getGlobalNotificationProgressCallBack()Lkotlin/jvm/functions/Function0;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    :cond_0
    new-instance v0, Luts/sdk/modules/utsProgressNotification/TransparentActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Luts/sdk/modules/utsProgressNotification/TransparentActivity$$ExternalSyntheticLambda3;-><init>()V

    .line 79
    invoke-static {v0}, Luts/sdk/modules/utsProgressNotification/IndexKt;->setGlobalNotificationProgressCallBack(Lkotlin/jvm/functions/Function0;)V

    .line 80
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final onCreate$lambda$3$lambda$2()Lkotlin/Unit;
    .locals 1

    .line 79
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final onCreate$lambda$4(Luts/sdk/modules/utsProgressNotification/TransparentActivity;)Lkotlin/Unit;
    .locals 0

    .line 85
    invoke-virtual {p0}, Luts/sdk/modules/utsProgressNotification/TransparentActivity;->finish()V

    .line 86
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 65
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 66
    move-object p1, p0

    check-cast p1, Landroid/app/Activity;

    invoke-direct {p0, p1}, Luts/sdk/modules/utsProgressNotification/TransparentActivity;->fullScreen(Landroid/app/Activity;)V

    .line 67
    invoke-virtual {p0}, Luts/sdk/modules/utsProgressNotification/TransparentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 68
    invoke-static {}, Luts/sdk/modules/utsProgressNotification/IndexKt;->getACTION_DOWNLOAD_FINISH()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0x64

    .line 73
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 68
    new-instance v0, Luts/sdk/modules/utsProgressNotification/TransparentActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Luts/sdk/modules/utsProgressNotification/TransparentActivity$$ExternalSyntheticLambda0;-><init>()V

    .line 73
    move-object v3, v1

    check-cast v3, Ljava/lang/Number;

    .line 69
    invoke-static {v0, v3}, Lio/dcloud/uts/UTSTimerKt;->setTimeout(Lkotlin/jvm/functions/Function0;Ljava/lang/Number;)Ljava/lang/Number;

    .line 74
    invoke-virtual {p0, v2, v2}, Luts/sdk/modules/utsProgressNotification/TransparentActivity;->overridePendingTransition(II)V

    .line 76
    :cond_0
    invoke-static {}, Luts/sdk/modules/utsProgressNotification/IndexKt;->getACTION_DOWNLOAD_PROGRESS()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p1, Luts/sdk/modules/utsProgressNotification/TransparentActivity$$ExternalSyntheticLambda1;

    invoke-direct {p1}, Luts/sdk/modules/utsProgressNotification/TransparentActivity$$ExternalSyntheticLambda1;-><init>()V

    .line 81
    check-cast v1, Ljava/lang/Number;

    .line 77
    invoke-static {p1, v1}, Lio/dcloud/uts/UTSTimerKt;->setTimeout(Lkotlin/jvm/functions/Function0;Ljava/lang/Number;)Ljava/lang/Number;

    .line 82
    invoke-virtual {p0, v2, v2}, Luts/sdk/modules/utsProgressNotification/TransparentActivity;->overridePendingTransition(II)V

    .line 84
    :cond_1
    new-instance p1, Luts/sdk/modules/utsProgressNotification/TransparentActivity$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Luts/sdk/modules/utsProgressNotification/TransparentActivity$$ExternalSyntheticLambda2;-><init>(Luts/sdk/modules/utsProgressNotification/TransparentActivity;)V

    const/16 v0, 0x14

    .line 87
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    .line 84
    invoke-static {p1, v0}, Lio/dcloud/uts/UTSTimerKt;->setTimeout(Lkotlin/jvm/functions/Function0;Ljava/lang/Number;)Ljava/lang/Number;

    return-void
.end method
