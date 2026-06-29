.class Lio/dcloud/feature/ui/e$c;
.super Ljava/lang/Object;

# interfaces
.implements Lio/dcloud/nineoldandroids/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/ui/e;->a(Landroid/view/View;IILjava/lang/String;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Lio/dcloud/feature/ui/c;)Lio/dcloud/nineoldandroids/animation/ValueAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/view/View;

.field final synthetic b:Lio/dcloud/feature/ui/c;

.field final synthetic c:Lio/dcloud/common/DHInterface/IWebview;

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Ljava/lang/String;

.field final synthetic f:Lio/dcloud/feature/ui/e;


# direct methods
.method constructor <init>(Lio/dcloud/feature/ui/e;Landroid/view/View;Lio/dcloud/feature/ui/c;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/feature/ui/e$c;->f:Lio/dcloud/feature/ui/e;

    iput-object p2, p0, Lio/dcloud/feature/ui/e$c;->a:Landroid/view/View;

    iput-object p3, p0, Lio/dcloud/feature/ui/e$c;->b:Lio/dcloud/feature/ui/c;

    iput-object p4, p0, Lio/dcloud/feature/ui/e$c;->c:Lio/dcloud/common/DHInterface/IWebview;

    iput-object p5, p0, Lio/dcloud/feature/ui/e$c;->d:Ljava/lang/String;

    iput-object p6, p0, Lio/dcloud/feature/ui/e$c;->e:Ljava/lang/String;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Lio/dcloud/nineoldandroids/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationEnd(Lio/dcloud/nineoldandroids/animation/Animator;)V
    .locals 6

    iget-object p1, p0, Lio/dcloud/feature/ui/e$c;->a:Landroid/view/View;

    if-eqz p1, :cond_6

    iget-object p1, p0, Lio/dcloud/feature/ui/e$c;->b:Lio/dcloud/feature/ui/c;

    if-eqz p1, :cond_6

    .line 1
    invoke-virtual {p1}, Lio/dcloud/feature/ui/c;->r()Lio/dcloud/common/DHInterface/IWebview;

    move-result-object p1

    if-nez p1, :cond_0

    goto/16 :goto_0

    :cond_0
    iget-object p1, p0, Lio/dcloud/feature/ui/e$c;->f:Lio/dcloud/feature/ui/e;

    iget-object v0, p0, Lio/dcloud/feature/ui/e$c;->a:Landroid/view/View;

    .line 4
    invoke-static {p1, v0}, Lio/dcloud/feature/ui/e;->a(Lio/dcloud/feature/ui/e;Landroid/view/View;)I

    move-result p1

    iget-object v0, p0, Lio/dcloud/feature/ui/e$c;->a:Landroid/view/View;

    .line 5
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    iget-object v1, p0, Lio/dcloud/feature/ui/e$c;->a:Landroid/view/View;

    .line 7
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lio/dcloud/common/adapter/util/PlatformUtil;->SCREEN_WIDTH(Landroid/content/Context;)I

    move-result v1

    if-ge p1, v1, :cond_1

    neg-int v0, v0

    if-gt p1, v0, :cond_2

    :cond_1
    iget-object p1, p0, Lio/dcloud/feature/ui/e$c;->b:Lio/dcloud/feature/ui/c;

    .line 8
    iget-object p1, p1, Lio/dcloud/feature/ui/c;->z:Lio/dcloud/common/DHInterface/IFrameView;

    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IFrameView;->popFromViewStack()V

    :cond_2
    iget-object p1, p0, Lio/dcloud/feature/ui/e$c;->c:Lio/dcloud/common/DHInterface/IWebview;

    if-eqz p1, :cond_4

    iget-object p1, p0, Lio/dcloud/feature/ui/e$c;->d:Ljava/lang/String;

    .line 10
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lio/dcloud/feature/ui/e$c;->b:Lio/dcloud/feature/ui/c;

    .line 11
    invoke-virtual {p1}, Lio/dcloud/feature/ui/c;->m()Ljava/lang/String;

    move-result-object p1

    .line 12
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p1, ""

    :cond_3
    iget-object v0, p0, Lio/dcloud/feature/ui/e$c;->c:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v1, p0, Lio/dcloud/feature/ui/e$c;->d:Ljava/lang/String;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    iget-object p1, p0, Lio/dcloud/feature/ui/e$c;->b:Lio/dcloud/feature/ui/c;

    .line 15
    invoke-virtual {p1}, Lio/dcloud/feature/ui/c;->h()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x1

    aput-object p1, v2, v3

    const-string/jumbo p1, "{\"id\":\"%s\",\"target\":%s}"

    invoke-static {p1, v2}, Lio/dcloud/common/util/StringUtil;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    sget v3, Lio/dcloud/common/util/JSUtil;->OK:I

    const/4 v4, 0x1

    const/4 v5, 0x1

    invoke-static/range {v0 .. v5}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZ)V

    :cond_4
    iget-object p1, p0, Lio/dcloud/feature/ui/e$c;->e:Ljava/lang/String;

    .line 17
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_6

    iget-object p1, p0, Lio/dcloud/feature/ui/e$c;->e:Ljava/lang/String;

    const-string v0, "hide"

    .line 18
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string v1, "[null,null,null]"

    if-eqz p1, :cond_5

    iget-object p1, p0, Lio/dcloud/feature/ui/e$c;->b:Lio/dcloud/feature/ui/c;

    .line 19
    invoke-virtual {p1}, Lio/dcloud/feature/ui/c;->r()Lio/dcloud/common/DHInterface/IWebview;

    move-result-object v2

    invoke-static {v1}, Lio/dcloud/common/util/JSONUtil;->createJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {p1, v2, v0, v1}, Lio/dcloud/feature/ui/c;->a(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Lorg/json/JSONArray;)Ljava/lang/String;

    goto :goto_0

    :cond_5
    iget-object p1, p0, Lio/dcloud/feature/ui/e$c;->e:Ljava/lang/String;

    const-string v0, "close"

    .line 20
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Lio/dcloud/feature/ui/e$c;->b:Lio/dcloud/feature/ui/c;

    .line 21
    invoke-virtual {p1}, Lio/dcloud/feature/ui/c;->r()Lio/dcloud/common/DHInterface/IWebview;

    move-result-object v2

    invoke-static {v1}, Lio/dcloud/common/util/JSONUtil;->createJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {p1, v2, v0, v1}, Lio/dcloud/feature/ui/c;->a(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Lorg/json/JSONArray;)Ljava/lang/String;

    :cond_6
    :goto_0
    return-void
.end method

.method public onAnimationRepeat(Lio/dcloud/nineoldandroids/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Lio/dcloud/nineoldandroids/animation/Animator;)V
    .locals 0

    return-void
.end method
