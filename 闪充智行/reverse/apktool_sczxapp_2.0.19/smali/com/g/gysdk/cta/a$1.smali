.class final Lcom/g/gysdk/cta/a$1;
.super Landroid/text/style/ClickableSpan;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/cta/a;->a(Ljava/lang/String;Ljava/lang/String;Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;Landroid/content/Context;)Landroid/text/SpannableString;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

.field final synthetic d:Landroid/content/Context;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/cta/a$1;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/g/gysdk/cta/a$1;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/g/gysdk/cta/a$1;->c:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    iput-object p4, p0, Lcom/g/gysdk/cta/a$1;->d:Landroid/content/Context;

    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    invoke-static {}, Lcom/g/gysdk/cta/b;->a()Lcom/g/gysdk/cta/b;

    move-result-object p1

    iget-object v0, p0, Lcom/g/gysdk/cta/a$1;->a:Ljava/lang/String;

    iget-object v1, p0, Lcom/g/gysdk/cta/a$1;->b:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/g/gysdk/cta/b;->onPrivacyClick(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/g/gysdk/cta/a$1;->c:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {p1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->isUseNormalWebActivity()Z

    move-result p1

    if-eqz p1, :cond_0

    :try_start_0
    iget-object p1, p0, Lcom/g/gysdk/cta/a$1;->d:Landroid/content/Context;

    iget-object v0, p0, Lcom/g/gysdk/cta/a$1;->b:Ljava/lang/String;

    iget-object v1, p0, Lcom/g/gysdk/cta/a$1;->a:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lcom/g/gysdk/view/ELoginWebActivity;->start(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/au;->b(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/cta/a$1;->c:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getClauseColor()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setUnderlineText(Z)V

    iget-object v0, p0, Lcom/g/gysdk/cta/a$1;->c:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getPrivacyClauseTextViewTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    return-void
.end method
