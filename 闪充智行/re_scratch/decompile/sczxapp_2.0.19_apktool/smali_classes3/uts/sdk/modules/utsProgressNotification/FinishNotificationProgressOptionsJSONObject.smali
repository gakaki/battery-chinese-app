.class public Luts/sdk/modules/utsProgressNotification/FinishNotificationProgressOptionsJSONObject;
.super Lio/dcloud/uts/UTSJSONObject;
.source "index.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0008\u0016\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u001c\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\tR\u001a\u0010\n\u001a\u00020\u0005X\u0096.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000b\u0010\u0007\"\u0004\u0008\u000c\u0010\tR\u001a\u0010\r\u001a\u00020\u000eX\u0096.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012\u00a8\u0006\u0013"
    }
    d2 = {
        "Luts/sdk/modules/utsProgressNotification/FinishNotificationProgressOptionsJSONObject;",
        "Lio/dcloud/uts/UTSJSONObject;",
        "<init>",
        "()V",
        "title",
        "",
        "getTitle",
        "()Ljava/lang/String;",
        "setTitle",
        "(Ljava/lang/String;)V",
        "content",
        "getContent",
        "setContent",
        "onClick",
        "Lio/dcloud/uts/UTSCallback;",
        "getOnClick",
        "()Lio/dcloud/uts/UTSCallback;",
        "setOnClick",
        "(Lio/dcloud/uts/UTSCallback;)V",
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


# instance fields
.field public content:Ljava/lang/String;

.field public onClick:Lio/dcloud/uts/UTSCallback;

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 232
    invoke-direct {p0}, Lio/dcloud/uts/UTSJSONObject;-><init>()V

    return-void
.end method


# virtual methods
.method public getContent()Ljava/lang/String;
    .locals 1

    .line 234
    iget-object v0, p0, Luts/sdk/modules/utsProgressNotification/FinishNotificationProgressOptionsJSONObject;->content:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const-string v0, "content"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public getOnClick()Lio/dcloud/uts/UTSCallback;
    .locals 1

    .line 235
    iget-object v0, p0, Luts/sdk/modules/utsProgressNotification/FinishNotificationProgressOptionsJSONObject;->onClick:Lio/dcloud/uts/UTSCallback;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const-string v0, "onClick"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 233
    iget-object v0, p0, Luts/sdk/modules/utsProgressNotification/FinishNotificationProgressOptionsJSONObject;->title:Ljava/lang/String;

    return-object v0
.end method

.method public setContent(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 234
    iput-object p1, p0, Luts/sdk/modules/utsProgressNotification/FinishNotificationProgressOptionsJSONObject;->content:Ljava/lang/String;

    return-void
.end method

.method public setOnClick(Lio/dcloud/uts/UTSCallback;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 235
    iput-object p1, p0, Luts/sdk/modules/utsProgressNotification/FinishNotificationProgressOptionsJSONObject;->onClick:Lio/dcloud/uts/UTSCallback;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 233
    iput-object p1, p0, Luts/sdk/modules/utsProgressNotification/FinishNotificationProgressOptionsJSONObject;->title:Ljava/lang/String;

    return-void
.end method
