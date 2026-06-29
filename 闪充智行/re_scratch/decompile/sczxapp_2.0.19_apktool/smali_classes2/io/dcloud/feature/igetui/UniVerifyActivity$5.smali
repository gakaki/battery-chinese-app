.class Lio/dcloud/feature/igetui/UniVerifyActivity$5;
.super Ljava/lang/Object;
.source "UniVerifyActivity.java"

# interfaces
.implements Lcom/g/gysdk/EloginActivityParam$UIErrorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/igetui/UniVerifyActivity;->startLogin()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/igetui/UniVerifyActivity;


# direct methods
.method constructor <init>(Lio/dcloud/feature/igetui/UniVerifyActivity;)V
    .locals 0

    .line 618
    iput-object p1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$5;->this$0:Lio/dcloud/feature/igetui/UniVerifyActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 2

    .line 622
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ui error -> "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "oauth-univerify"

    invoke-static {v0, p1}, Lio/dcloud/common/adapter/util/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
