.class public Lcom/g/gysdk/cta/a;
.super Ljava/lang/Object;


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# direct methods
.method public static a(Landroid/content/Context;F)I
    .locals 0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)I
    .locals 1

    const-string v0, "drawable"

    invoke-static {p0, v0, p1}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p2, p1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "get "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ":"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " failed, please check andResGuard whiteList"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/g/gysdk/a/ao;->c(Ljava/lang/String;)V

    :cond_0
    return p0
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;Landroid/content/Context;)Landroid/text/SpannableString;
    .locals 2

    new-instance v0, Landroid/text/SpannableString;

    invoke-direct {v0, p0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    new-instance v1, Lcom/g/gysdk/cta/a$1;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/g/gysdk/cta/a$1;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;Landroid/content/Context;)V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 p1, 0x21

    const/4 p2, 0x0

    invoke-virtual {v0, v1, p2, p0, p1}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    return-object v0
.end method

.method public static a(Landroid/app/Activity;IIIIZ)V
    .locals 3

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    int-to-float p1, p1

    invoke-static {v2, p1}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result p1

    iput p1, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    int-to-float p1, p2

    invoke-static {p0, p1}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result p0

    iput p0, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    iput p3, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    if-eqz p5, :cond_0

    const/16 p0, 0x50

    iput p0, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    goto :goto_0

    :cond_0
    iput p4, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "\u8bbe\u7f6e\u4e3b\u9898\u5931\u8d25:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/g/gysdk/a/ar;->a(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/g/gysdk/a/au;->b(Ljava/lang/String;)V

    return-void
.end method

.method public static a(Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;Landroid/content/Context;)V
    .locals 13

    :try_start_0
    invoke-virtual/range {p3 .. p3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getPrivacyClauseBaseTextViewTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v0, 0x41000000    # 8.0f

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setHighlightColor(I)V

    invoke-virtual/range {p3 .. p3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getClauseTextStrings()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    array-length v2, v1

    div-int/lit8 v2, v2, 0x4

    if-nez v2, :cond_1

    :cond_0
    invoke-virtual/range {p3 .. p3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getPrivacyTextViewTv1()Ljava/lang/String;

    move-result-object v1

    invoke-virtual/range {p3 .. p3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getClause_name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {p3 .. p3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getClause_url()Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {p3 .. p3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getPrivacyTextViewTv2()Ljava/lang/String;

    move-result-object v4

    invoke-virtual/range {p3 .. p3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getClause_name_two()Ljava/lang/String;

    move-result-object v6

    invoke-virtual/range {p3 .. p3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getClause_url_two()Ljava/lang/String;

    move-result-object v7

    invoke-virtual/range {p3 .. p3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getPrivacyTextViewTv3()Ljava/lang/String;

    move-result-object v8

    invoke-virtual/range {p3 .. p3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getClause_name_three()Ljava/lang/String;

    move-result-object v10

    invoke-virtual/range {p3 .. p3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getClause_url_three()Ljava/lang/String;

    move-result-object v11

    invoke-virtual/range {p3 .. p3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getPrivacyTextViewTv4()Ljava/lang/String;

    move-result-object v12

    const/4 v5, 0x0

    const/4 v9, 0x0

    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object v1

    :cond_1
    const/4 v2, 0x0

    :goto_0
    array-length v3, v1

    div-int/lit8 v3, v3, 0x4

    if-ge v0, v3, :cond_6

    mul-int/lit8 v3, v0, 0x4

    aget-object v4, v1, v3

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    aget-object v4, v1, v3

    invoke-virtual {p0, v4}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    :cond_2
    add-int/lit8 v4, v3, 0x1

    aget-object v5, v1, v4

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    const/4 v6, 0x1

    if-nez v5, :cond_4

    add-int/lit8 v5, v3, 0x2

    aget-object v7, v1, v5

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_4

    if-nez v2, :cond_3

    array-length v7, v1

    div-int/lit8 v7, v7, 0x4

    sub-int/2addr v7, v6

    if-ne v0, v7, :cond_3

    invoke-static/range {p1 .. p4}, Lcom/g/gysdk/cta/a;->a(Ljava/lang/String;Ljava/lang/String;Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;Landroid/content/Context;)Landroid/text/SpannableString;

    move-result-object v4

    invoke-virtual {p0, v4}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    move-object/from16 v7, p3

    move-object/from16 v8, p4

    goto :goto_1

    :cond_3
    aget-object v4, v1, v4

    aget-object v5, v1, v5

    move-object/from16 v7, p3

    move-object/from16 v8, p4

    invoke-static {v4, v5, v7, v8}, Lcom/g/gysdk/cta/a;->a(Ljava/lang/String;Ljava/lang/String;Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;Landroid/content/Context;)Landroid/text/SpannableString;

    move-result-object v4

    invoke-virtual {p0, v4}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_4
    move-object/from16 v7, p3

    move-object/from16 v8, p4

    if-nez v2, :cond_6

    invoke-static/range {p1 .. p4}, Lcom/g/gysdk/cta/a;->a(Ljava/lang/String;Ljava/lang/String;Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;Landroid/content/Context;)Landroid/text/SpannableString;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    const/4 v2, 0x1

    :goto_1
    add-int/lit8 v3, v3, 0x3

    aget-object v4, v1, v3

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_5

    aget-object v3, v1, v3

    invoke-virtual {p0, v3}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_6
    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/g/gysdk/a/au;->b(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static a(Ljava/lang/Integer;Ljava/lang/Integer;Landroid/app/Activity;)V
    .locals 3

    if-nez p0, :cond_0

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {p2}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p2

    const/high16 v0, 0x4000000

    invoke-virtual {p2, v0}, Landroid/view/Window;->clearFlags(I)V

    const/high16 v0, 0x8000000

    invoke-virtual {p2, v0}, Landroid/view/Window;->clearFlags(I)V

    const/high16 v0, -0x80000000

    invoke-virtual {p2, v0}, Landroid/view/Window;->addFlags(I)V

    invoke-virtual {p2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v0

    or-int/lit16 v1, v0, 0x100

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-nez v2, :cond_1

    or-int/lit16 v1, v0, 0x500

    :cond_1
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez v0, :cond_2

    or-int/lit16 v1, v1, 0x200

    :cond_2
    invoke-virtual {p2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {p2, p0}, Landroid/view/Window;->setStatusBarColor(I)V

    :cond_3
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {p2, p0}, Landroid/view/Window;->setNavigationBarColor(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    :goto_0
    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public static a(ZLandroid/app/Activity;)V
    .locals 2

    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_1

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v0

    if-eqz p0, :cond_0

    or-int/lit16 p0, v0, 0x2000

    goto :goto_0

    :cond_0
    and-int/lit16 p0, v0, -0x2001

    :goto_0
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setSystemUiVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
