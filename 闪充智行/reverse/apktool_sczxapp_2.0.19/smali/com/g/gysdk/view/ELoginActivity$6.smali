.class Lcom/g/gysdk/view/ELoginActivity$6;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/view/ELoginActivity;->c()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/g/gysdk/view/ELoginActivity;


# direct methods
.method constructor <init>(Lcom/g/gysdk/view/ELoginActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/view/ELoginActivity$6;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    iget-object p1, p0, Lcom/g/gysdk/view/ELoginActivity$6;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-static {p1}, Lcom/g/gysdk/view/ELoginActivity;->c(Lcom/g/gysdk/view/ELoginActivity;)Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    move-result-object p1

    if-eqz p2, :cond_1

    invoke-virtual {p1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getCheckedDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/g/gysdk/view/ELoginActivity$6;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-static {p1}, Lcom/g/gysdk/view/ELoginActivity;->b(Lcom/g/gysdk/view/ELoginActivity;)Landroid/widget/CheckBox;

    move-result-object p1

    iget-object p2, p0, Lcom/g/gysdk/view/ELoginActivity$6;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-static {p2}, Lcom/g/gysdk/view/ELoginActivity;->c(Lcom/g/gysdk/view/ELoginActivity;)Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    move-result-object p2

    invoke-virtual {p2}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getCheckedDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void

    :cond_0
    iget-object p1, p0, Lcom/g/gysdk/view/ELoginActivity$6;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-static {p1}, Lcom/g/gysdk/view/ELoginActivity;->b(Lcom/g/gysdk/view/ELoginActivity;)Landroid/widget/CheckBox;

    move-result-object p1

    iget-object p2, p0, Lcom/g/gysdk/view/ELoginActivity$6;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-virtual {p2}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity$6;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-static {v0}, Lcom/g/gysdk/view/ELoginActivity;->c(Lcom/g/gysdk/view/ELoginActivity;)Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getCheckedImgPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setBackgroundResource(I)V

    return-void

    :cond_1
    invoke-virtual {p1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getUnCheckedDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/g/gysdk/view/ELoginActivity$6;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-static {p1}, Lcom/g/gysdk/view/ELoginActivity;->b(Lcom/g/gysdk/view/ELoginActivity;)Landroid/widget/CheckBox;

    move-result-object p1

    iget-object p2, p0, Lcom/g/gysdk/view/ELoginActivity$6;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-static {p2}, Lcom/g/gysdk/view/ELoginActivity;->c(Lcom/g/gysdk/view/ELoginActivity;)Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    move-result-object p2

    invoke-virtual {p2}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getUnCheckedDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void

    :cond_2
    iget-object p1, p0, Lcom/g/gysdk/view/ELoginActivity$6;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-static {p1}, Lcom/g/gysdk/view/ELoginActivity;->b(Lcom/g/gysdk/view/ELoginActivity;)Landroid/widget/CheckBox;

    move-result-object p1

    iget-object p2, p0, Lcom/g/gysdk/view/ELoginActivity$6;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-virtual {p2}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity$6;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-static {v0}, Lcom/g/gysdk/view/ELoginActivity;->c(Lcom/g/gysdk/view/ELoginActivity;)Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getUnCheckedImgPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setBackgroundResource(I)V

    return-void
.end method
