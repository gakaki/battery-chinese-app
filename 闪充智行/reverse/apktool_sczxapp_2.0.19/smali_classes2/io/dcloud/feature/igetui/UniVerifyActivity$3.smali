.class Lio/dcloud/feature/igetui/UniVerifyActivity$3;
.super Landroid/text/style/ClickableSpan;
.source "UniVerifyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/igetui/UniVerifyActivity;->appendHrefTerms(Landroid/text/SpannableStringBuilder;Ljava/lang/String;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/igetui/UniVerifyActivity;

.field final synthetic val$privacyUrl:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/dcloud/feature/igetui/UniVerifyActivity;Ljava/lang/String;)V
    .locals 0

    .line 524
    iput-object p1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$3;->this$0:Lio/dcloud/feature/igetui/UniVerifyActivity;

    iput-object p2, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$3;->val$privacyUrl:Ljava/lang/String;

    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 527
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$3;->this$0:Lio/dcloud/feature/igetui/UniVerifyActivity;

    const-class v1, Lio/dcloud/WebviewActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 528
    const-string v0, "url"

    iget-object v1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$3;->val$privacyUrl:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 529
    iget-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$3;->val$privacyUrl:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 530
    const-string v0, "android.intent.action.VIEW"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 531
    iget-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$3;->this$0:Lio/dcloud/feature/igetui/UniVerifyActivity;

    invoke-virtual {v0, p1}, Lio/dcloud/feature/igetui/UniVerifyActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .locals 1

    const/4 v0, 0x0

    .line 536
    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setUnderlineText(Z)V

    return-void
.end method
