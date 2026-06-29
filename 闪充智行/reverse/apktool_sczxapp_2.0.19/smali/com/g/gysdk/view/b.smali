.class public final Lcom/g/gysdk/view/b;
.super Ljava/lang/Object;


# instance fields
.field private final a:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private b:Lcom/g/gysdk/EloginActivityParam;

.field private c:I

.field private d:Lcom/g/gysdk/a;

.field private e:Z

.field private f:Z

.field private g:Z

.field private h:Ljava/lang/String;

.field private final i:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/g/gysdk/view/b;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/g/gysdk/view/b;->b:Lcom/g/gysdk/EloginActivityParam;

    iput-boolean v1, p0, Lcom/g/gysdk/view/b;->e:Z

    iput-boolean v1, p0, Lcom/g/gysdk/view/b;->f:Z

    iput-boolean v1, p0, Lcom/g/gysdk/view/b;->g:Z

    const-string v0, ""

    iput-object v0, p0, Lcom/g/gysdk/view/b;->h:Ljava/lang/String;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/g/gysdk/view/b;->i:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method private a(Landroid/view/View;Landroid/view/ViewGroup;)I
    .locals 2

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-ne v1, p1, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return v0
.end method

.method static synthetic a(Lcom/g/gysdk/view/b;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/view/b;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method private a(Landroid/view/View;Ljava/lang/String;Z)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x1

    if-eqz p3, :cond_2

    move-object p3, p1

    check-cast p3, Landroid/widget/TextView;

    invoke-virtual {p3}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result p3

    const/high16 v1, -0x1000000

    and-int/2addr v1, p3

    shr-int/lit8 v1, v1, 0x18

    and-int/lit16 v1, v1, 0xff

    int-to-double v2, v1

    const-wide v4, 0x406fe00000000000L    # 255.0

    div-double/2addr v2, v4

    const-wide v4, 0x3fb99999a0000000L    # 0.10000000149011612

    const/4 v6, 0x0

    cmpl-double v7, v2, v4

    if-ltz v7, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u989c\u8272 ctc:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    new-array v4, v0, [Ljava/lang/Object;

    aput-object p3, v4, v6

    const-string p3, "#%08X"

    invoke-static {p3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " ctcAlpha:"

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " ctcAlphaOK:"

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p3, " view.alpha:"

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/View;->getAlpha()F

    move-result p3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getAlpha()F

    move-result p3

    const v1, 0x3dcccccd    # 0.1f

    cmpg-float p3, p3, v1

    if-ltz p3, :cond_1

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "\u989c\u8272\u53ef\u89c1\u5ea6\u592a\u4f4e "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    :goto_1
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p3

    const/16 v1, 0xa

    if-lt p3, v1, :cond_5

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p3

    if-lt p3, v1, :cond_5

    invoke-virtual {p1}, Landroid/view/View;->isShown()Z

    move-result p3

    if-eqz p3, :cond_4

    invoke-direct {p0, p1, v0}, Lcom/g/gysdk/view/b;->a(Landroid/view/View;Z)Z

    move-result p1

    if-nez p1, :cond_3

    return-void

    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "\u4e0d\u5f97\u906e\u6321\u5fc5\u8981\u5143\u7d20 "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "\u4e0d\u5f97\u9690\u85cf\u5fc5\u8981\u5143\u7d20 "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "\u5fc5\u8981\u5143\u7d20\u5c3a\u5bf8\u592a\u5c0f "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static a(Lcom/g/gysdk/EloginActivityParam;ILcom/g/gysdk/a;)V
    .locals 4

    const-string v0, "eLogin"

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/g/gysdk/EloginActivityParam;->isValid()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object v1

    invoke-virtual {v1}, Lcom/g/gysdk/a/t;->e()Z

    move-result v1

    if-nez v1, :cond_1

    const-string p0, "login, \u65e0\u6548\u7684\u9884\u767b\u5f55"

    invoke-static {p0}, Lcom/g/gysdk/a/ao;->c(Ljava/lang/String;)V

    new-instance p0, Lcom/g/gysdk/b;

    sget-object p1, Lcom/g/gysdk/GyCode;->LOGIN_ERROR:Lcom/g/gysdk/GyCode;

    sget-object v1, Lcom/g/gysdk/GyErrorCode;->INVALID_PRELOGIN:Lcom/g/gysdk/GyErrorCode;

    const-string v2, "\u65e0\u6548\u7684\u9884\u767b\u5f55"

    invoke-direct {p0, p1, v1, v2}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    :goto_0
    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object p1

    invoke-virtual {p1}, Lcom/g/gysdk/a/t;->f()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/b;

    move-result-object p0

    invoke-static {p2, p0}, Lcom/g/gysdk/a;->a(Lcom/g/gysdk/a;Lcom/g/gysdk/b;)V

    return-void

    :cond_1
    new-instance v1, Lcom/g/gysdk/view/b;

    invoke-direct {v1}, Lcom/g/gysdk/view/b;-><init>()V

    invoke-static {}, Lcom/g/gysdk/view/c;->a()Lcom/g/gysdk/view/c;

    move-result-object v2

    invoke-virtual {p0}, Lcom/g/gysdk/EloginActivityParam;->getActivity()Landroid/app/Activity;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Lcom/g/gysdk/view/c;->a(Landroid/app/Activity;Lcom/g/gysdk/view/b;)V

    :try_start_0
    invoke-direct {v1, p0, p1, p2}, Lcom/g/gysdk/view/b;->b(Lcom/g/gysdk/EloginActivityParam;ILcom/g/gysdk/a;)V

    const-string p0, "login, \u7b49\u5f85\u7528\u6237\u70b9\u51fb\u767b\u5f55\u6309\u94ae"

    invoke-static {p0}, Lcom/g/gysdk/a/ao;->a(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    const-string p1, "login, UIHelper init error"

    invoke-static {p1, p0}, Lcom/g/gysdk/a/ao;->a(Ljava/lang/String;Ljava/lang/Throwable;)V

    new-instance p0, Lcom/g/gysdk/b;

    sget-object p1, Lcom/g/gysdk/GyCode;->LOGIN_ERROR:Lcom/g/gysdk/GyCode;

    sget-object v1, Lcom/g/gysdk/GyErrorCode;->UNKNOWN_ERROR:Lcom/g/gysdk/GyErrorCode;

    const-string v2, "UIHelper init error"

    invoke-direct {p0, p1, v1, v2}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    :goto_1
    const-string p0, "login, \u65e0\u6548\u7684eloginParams"

    invoke-static {p0}, Lcom/g/gysdk/a/ao;->c(Ljava/lang/String;)V

    new-instance p0, Lcom/g/gysdk/b;

    sget-object p1, Lcom/g/gysdk/GyCode;->LOGIN_ERROR:Lcom/g/gysdk/GyCode;

    sget-object v1, Lcom/g/gysdk/GyErrorCode;->PARAM_ERROR:Lcom/g/gysdk/GyErrorCode;

    const-string v2, "\u65e0\u6548\u7684eloginParams"

    invoke-direct {p0, p1, v1, v2}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    goto :goto_0
.end method

.method static synthetic a(Lcom/g/gysdk/view/b;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/g/gysdk/view/b;->a(Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .locals 2

    const-string v0, "login, UiErrorListener.onError:"

    if-nez p1, :cond_0

    const-string p1, "unknown error"

    :cond_0
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->c(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/g/gysdk/view/b;->b:Lcom/g/gysdk/EloginActivityParam;

    invoke-virtual {v0}, Lcom/g/gysdk/EloginActivityParam;->getUiErrorListener()Lcom/g/gysdk/EloginActivityParam$UIErrorListener;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/g/gysdk/view/b;->b:Lcom/g/gysdk/EloginActivityParam;

    invoke-virtual {v0}, Lcom/g/gysdk/EloginActivityParam;->getUiErrorListener()Lcom/g/gysdk/EloginActivityParam$UIErrorListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/g/gysdk/EloginActivityParam$UIErrorListener;->onError(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-void

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/Throwable;)V

    return-void
.end method

.method private a(Landroid/view/View;)Z
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/view/b;->b:Lcom/g/gysdk/EloginActivityParam;

    invoke-virtual {v0}, Lcom/g/gysdk/EloginActivityParam;->getLoginOnClickListener()Landroid/view/View$OnClickListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/g/gysdk/view/b;->b:Lcom/g/gysdk/EloginActivityParam;

    invoke-virtual {v0}, Lcom/g/gysdk/EloginActivityParam;->getLoginOnClickListener()Landroid/view/View$OnClickListener;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return p1
.end method

.method private a(Landroid/view/View;Z)Z
    .locals 7

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p1, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v1

    iget v2, v0, Landroid/graphics/Rect;->bottom:I

    iget v3, v0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v2, v3

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-lt v2, v3, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    iget v3, v0, Landroid/graphics/Rect;->right:I

    iget v6, v0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v3, v6

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v6

    if-lt v3, v6, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    if-eqz v1, :cond_8

    if-eqz v2, :cond_8

    if-eqz v3, :cond_8

    :goto_2
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_7

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getVisibility()I

    move-result v2

    if-eqz v2, :cond_2

    return v5

    :cond_2
    if-eqz p2, :cond_3

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v1, p1}, Landroid/view/ViewGroup;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    invoke-virtual {p1, v0}, Landroid/graphics/Rect;->contains(Landroid/graphics/Rect;)Z

    move-result p1

    if-nez p1, :cond_6

    return v5

    :cond_3
    invoke-direct {p0, p1, v1}, Lcom/g/gysdk/view/b;->a(Landroid/view/View;Landroid/view/ViewGroup;)I

    move-result p1

    add-int/2addr p1, v5

    :goto_3
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge p1, v2, :cond_6

    invoke-virtual {v1, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_4

    :cond_4
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v2, v3}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    invoke-static {v0, v3}, Landroid/graphics/Rect;->intersects(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v2

    if-eqz v2, :cond_5

    return v5

    :cond_5
    :goto_4
    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    :cond_6
    move-object p1, v1

    goto :goto_2

    :cond_7
    return v4

    :cond_8
    return v5
.end method

.method static synthetic a(Lcom/g/gysdk/view/b;Landroid/view/View;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/g/gysdk/view/b;->a(Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method static synthetic a(Lcom/g/gysdk/view/b;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/g/gysdk/view/b;->e:Z

    return p1
.end method

.method static synthetic b(Lcom/g/gysdk/view/b;)Lcom/g/gysdk/a;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/view/b;->d:Lcom/g/gysdk/a;

    return-object p0
.end method

.method public static b()V
    .locals 5

    :try_start_0
    invoke-static {}, Lcom/g/gysdk/a/h;->a()Lcom/g/gysdk/a/i;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/g/gysdk/a/i;->a(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance v0, Lcom/g/gysdk/a/a;

    invoke-direct {v0}, Lcom/g/gysdk/a/a;-><init>()V

    const-string v3, "t"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lcom/g/gysdk/a/a;->b(J)V

    const-string v3, "d"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/g/gysdk/a/a;->a(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/g/gysdk/a/b;->a(Lcom/g/gysdk/a/a;)V

    invoke-static {}, Lcom/g/gysdk/a/h;->a()Lcom/g/gysdk/a/i;

    move-result-object v0

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/g/gysdk/a/i;->a(ILjava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/Throwable;)V

    return-void
.end method

.method private b(Lcom/g/gysdk/EloginActivityParam;ILcom/g/gysdk/a;)V
    .locals 1

    new-instance v0, Lcom/g/gysdk/EloginActivityParam;

    invoke-direct {v0, p1}, Lcom/g/gysdk/EloginActivityParam;-><init>(Lcom/g/gysdk/EloginActivityParam;)V

    iput-object v0, p0, Lcom/g/gysdk/view/b;->b:Lcom/g/gysdk/EloginActivityParam;

    iput p2, p0, Lcom/g/gysdk/view/b;->c:I

    iput-object p3, p0, Lcom/g/gysdk/view/b;->d:Lcom/g/gysdk/a;

    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object p1

    invoke-virtual {p1}, Lcom/g/gysdk/a/t;->f()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/g/gysdk/view/b;->h:Ljava/lang/String;

    invoke-direct {p0}, Lcom/g/gysdk/view/b;->c()V

    sget-object p1, Lcom/g/gysdk/GyErrorCode;->SUCCESS:Lcom/g/gysdk/GyErrorCode;

    iget-object p2, p0, Lcom/g/gysdk/view/b;->h:Ljava/lang/String;

    const-string p3, "onCreate"

    const-string v0, "openAuthPage"

    invoke-static {v0, p1, p2, p3}, Lcom/g/gysdk/a/b;->a(Ljava/lang/String;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/g/gysdk/view/b;->e()V

    invoke-direct {p0}, Lcom/g/gysdk/view/b;->f()V

    return-void
.end method

.method static synthetic b(Lcom/g/gysdk/view/b;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/g/gysdk/view/b;->f:Z

    return p1
.end method

.method static synthetic c(Lcom/g/gysdk/view/b;)Lcom/g/gysdk/EloginActivityParam;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/view/b;->b:Lcom/g/gysdk/EloginActivityParam;

    return-object p0
.end method

.method private c()V
    .locals 5

    invoke-static {}, Lcom/g/gysdk/view/b;->b()V

    :try_start_0
    sget-object v0, Lcom/g/gysdk/GyErrorCode;->LOGIN_PAGE_DISMISSED:Lcom/g/gysdk/GyErrorCode;

    iget v0, v0, Lcom/g/gysdk/GyErrorCode;->value:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "eLogin"

    iget-object v2, p0, Lcom/g/gysdk/view/b;->h:Ljava/lang/String;

    const-string v3, "ELoginActivity \u975e\u6b63\u5e38\u9000\u51fa\u3001onCreate\u65f6\u521b\u5efa"

    const/4 v4, 0x0

    invoke-static {v1, v4, v0, v2, v3}, Lcom/g/gysdk/a/b;->a(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/a/a;

    move-result-object v0

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "t"

    invoke-virtual {v0}, Lcom/g/gysdk/a/a;->b()J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v2, "d"

    invoke-virtual {v0}, Lcom/g/gysdk/a/a;->d()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcom/g/gysdk/a/h;->a()Lcom/g/gysdk/a/i;

    move-result-object v0

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {v0, v2, v1}, Lcom/g/gysdk/a/i;->a(ILjava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "save new log buf error"

    invoke-static {v1, v0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic c(Lcom/g/gysdk/view/b;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/g/gysdk/view/b;->g:Z

    return p1
.end method

.method static synthetic d(Lcom/g/gysdk/view/b;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0}, Lcom/g/gysdk/view/b;->g()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private d()V
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/g/gysdk/a/h;->a()Lcom/g/gysdk/a/i;

    move-result-object v0

    const-string v1, ""

    const/4 v2, 0x3

    invoke-virtual {v0, v2, v1}, Lcom/g/gysdk/a/i;->a(ILjava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "clearLogBuf"

    invoke-static {v1, v0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic e(Lcom/g/gysdk/view/b;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/view/b;->h:Ljava/lang/String;

    return-object p0
.end method

.method private e()V
    .locals 2

    iget-object v0, p0, Lcom/g/gysdk/view/b;->b:Lcom/g/gysdk/EloginActivityParam;

    invoke-virtual {v0}, Lcom/g/gysdk/EloginActivityParam;->getNumberTextview()Landroid/widget/TextView;

    move-result-object v0

    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object v1

    invoke-virtual {v1}, Lcom/g/gysdk/a/t;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/g/gysdk/view/b;->b:Lcom/g/gysdk/EloginActivityParam;

    invoke-virtual {v0}, Lcom/g/gysdk/EloginActivityParam;->getSloganTextview()Landroid/widget/TextView;

    move-result-object v0

    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object v1

    invoke-virtual {v1}, Lcom/g/gysdk/a/t;->h()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic f(Lcom/g/gysdk/view/b;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/view/b;->i:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method private f()V
    .locals 2

    iget-object v0, p0, Lcom/g/gysdk/view/b;->b:Lcom/g/gysdk/EloginActivityParam;

    invoke-virtual {v0}, Lcom/g/gysdk/EloginActivityParam;->getNumberTextview()Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Lcom/g/gysdk/view/b$1;

    invoke-direct {v1, p0}, Lcom/g/gysdk/view/b$1;-><init>(Lcom/g/gysdk/view/b;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    iget-object v0, p0, Lcom/g/gysdk/view/b;->b:Lcom/g/gysdk/EloginActivityParam;

    invoke-virtual {v0}, Lcom/g/gysdk/EloginActivityParam;->getSloganTextview()Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Lcom/g/gysdk/view/b$2;

    invoke-direct {v1, p0}, Lcom/g/gysdk/view/b$2;-><init>(Lcom/g/gysdk/view/b;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    iget-object v0, p0, Lcom/g/gysdk/view/b;->b:Lcom/g/gysdk/EloginActivityParam;

    invoke-virtual {v0}, Lcom/g/gysdk/EloginActivityParam;->getPrivacyTextview()Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Lcom/g/gysdk/view/b$3;

    invoke-direct {v1, p0}, Lcom/g/gysdk/view/b$3;-><init>(Lcom/g/gysdk/view/b;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    iget-object v0, p0, Lcom/g/gysdk/view/b;->b:Lcom/g/gysdk/EloginActivityParam;

    invoke-virtual {v0}, Lcom/g/gysdk/EloginActivityParam;->getLoginButton()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/g/gysdk/view/b$4;

    invoke-direct {v1, p0}, Lcom/g/gysdk/view/b$4;-><init>(Lcom/g/gysdk/view/b;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic g(Lcom/g/gysdk/view/b;)I
    .locals 0

    iget p0, p0, Lcom/g/gysdk/view/b;->c:I

    return p0
.end method

.method private g()Ljava/lang/String;
    .locals 4

    :try_start_0
    invoke-static {}, Lcom/g/gysdk/view/c;->a()Lcom/g/gysdk/view/c;

    move-result-object v0

    iget-object v1, p0, Lcom/g/gysdk/view/b;->b:Lcom/g/gysdk/EloginActivityParam;

    invoke-virtual {v1}, Lcom/g/gysdk/EloginActivityParam;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/g/gysdk/view/c;->a(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/g/gysdk/view/b;->e:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/g/gysdk/view/b;->b:Lcom/g/gysdk/EloginActivityParam;

    invoke-virtual {v0}, Lcom/g/gysdk/EloginActivityParam;->getNumberTextview()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object v1

    invoke-virtual {v1}, Lcom/g/gysdk/a/t;->g()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/g/gysdk/view/b;->f:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/g/gysdk/view/b;->b:Lcom/g/gysdk/EloginActivityParam;

    invoke-virtual {v0}, Lcom/g/gysdk/EloginActivityParam;->getSloganTextview()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object v1

    invoke-virtual {v1}, Lcom/g/gysdk/a/t;->h()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/t;->i()[Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/g/gysdk/view/b;->b:Lcom/g/gysdk/EloginActivityParam;

    invoke-virtual {v1}, Lcom/g/gysdk/EloginActivityParam;->getPrivacyTextview()Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v0, v0, v2

    invoke-static {v1, v0}, Landroid/text/TextUtils;->indexOf(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/g/gysdk/view/b;->b:Lcom/g/gysdk/EloginActivityParam;

    invoke-virtual {v0}, Lcom/g/gysdk/EloginActivityParam;->getNumberTextview()Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "NumberTextview"

    const/4 v3, 0x1

    invoke-direct {p0, v0, v1, v3}, Lcom/g/gysdk/view/b;->a(Landroid/view/View;Ljava/lang/String;Z)V

    iget-object v0, p0, Lcom/g/gysdk/view/b;->b:Lcom/g/gysdk/EloginActivityParam;

    invoke-virtual {v0}, Lcom/g/gysdk/EloginActivityParam;->getSloganTextview()Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "SloganTextview"

    invoke-direct {p0, v0, v1, v3}, Lcom/g/gysdk/view/b;->a(Landroid/view/View;Ljava/lang/String;Z)V

    iget-object v0, p0, Lcom/g/gysdk/view/b;->b:Lcom/g/gysdk/EloginActivityParam;

    invoke-virtual {v0}, Lcom/g/gysdk/EloginActivityParam;->getLoginButton()Landroid/view/View;

    move-result-object v0

    const-string v1, "LoginButton"

    invoke-direct {p0, v0, v1, v2}, Lcom/g/gysdk/view/b;->a(Landroid/view/View;Ljava/lang/String;Z)V

    iget-object v0, p0, Lcom/g/gysdk/view/b;->b:Lcom/g/gysdk/EloginActivityParam;

    invoke-virtual {v0}, Lcom/g/gysdk/EloginActivityParam;->getPrivacyCheckbox()Landroid/widget/CheckBox;

    move-result-object v0

    const-string v1, "PrivacyCheckbox"

    invoke-direct {p0, v0, v1, v2}, Lcom/g/gysdk/view/b;->a(Landroid/view/View;Ljava/lang/String;Z)V

    iget-object v0, p0, Lcom/g/gysdk/view/b;->b:Lcom/g/gysdk/EloginActivityParam;

    invoke-virtual {v0}, Lcom/g/gysdk/EloginActivityParam;->getPrivacyTextview()Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "PrivacyTextview"

    invoke-direct {p0, v0, v1, v3}, Lcom/g/gysdk/view/b;->a(Landroid/view/View;Ljava/lang/String;Z)V

    const/4 v0, 0x0

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "\u4e0d\u5f97\u4fee\u6539\u5fc5\u8981\u5143\u7d20\u5185\u5bb9 PrivacyTextview"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "\u4e0d\u5f97\u4fee\u6539\u5fc5\u8981\u5143\u7d20\u5185\u5bb9 SloganTextview"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "\u4e0d\u5f97\u4fee\u6539\u5fc5\u8981\u5143\u7d20\u5185\u5bb9 NumberTextview"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "\u4e0d\u5f97\u906e\u6321 activity"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    const-string v1, "checkLoginState exception:"

    invoke-static {v1, v0}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {v0}, Lcom/g/gysdk/a/ar;->a(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic h(Lcom/g/gysdk/view/b;)V
    .locals 0

    invoke-direct {p0}, Lcom/g/gysdk/view/b;->d()V

    return-void
.end method


# virtual methods
.method protected a()V
    .locals 5

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/view/b;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "onDestroy already before"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/Throwable;)V

    return-void

    :cond_0
    invoke-static {}, Lcom/g/gysdk/view/c;->a()Lcom/g/gysdk/view/c;

    move-result-object v0

    iget-object v1, p0, Lcom/g/gysdk/view/b;->b:Lcom/g/gysdk/EloginActivityParam;

    invoke-virtual {v1}, Lcom/g/gysdk/EloginActivityParam;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Lcom/g/gysdk/view/c;->a(Landroid/app/Activity;Z)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/g/gysdk/view/b;->b:Lcom/g/gysdk/EloginActivityParam;

    new-instance v1, Lcom/g/gysdk/b;

    sget-object v2, Lcom/g/gysdk/GyCode;->LOGIN_ERROR:Lcom/g/gysdk/GyCode;

    sget-object v3, Lcom/g/gysdk/GyErrorCode;->LOGIN_PAGE_DISMISSED:Lcom/g/gysdk/GyErrorCode;

    const-string v4, "\u754c\u9762\u9000\u51fa"

    invoke-direct {v1, v2, v3, v4}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    const-string v2, "eLogin"

    iget-object v3, p0, Lcom/g/gysdk/view/b;->h:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/b;

    move-result-object v1

    iget-object v2, p0, Lcom/g/gysdk/view/b;->d:Lcom/g/gysdk/a;

    invoke-static {v2, v1}, Lcom/g/gysdk/a;->a(Lcom/g/gysdk/a;Lcom/g/gysdk/b;)V

    iput-object v0, p0, Lcom/g/gysdk/view/b;->d:Lcom/g/gysdk/a;

    invoke-direct {p0}, Lcom/g/gysdk/view/b;->d()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "onDestroy exception"

    invoke-static {v1, v0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
