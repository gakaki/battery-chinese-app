.class public Lio/dcloud/feature/gallery/imageedit/b;
.super Landroid/app/Dialog;

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/RadioGroup$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/dcloud/feature/gallery/imageedit/b$a;
    }
.end annotation


# instance fields
.field private a:Landroid/widget/EditText;

.field private b:Lio/dcloud/feature/gallery/imageedit/b$a;

.field private c:Lio/dcloud/feature/gallery/imageedit/c/d;

.field private d:Lio/dcloud/feature/gallery/imageedit/view/IMGColorGroup;

.field private e:I

.field private f:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lio/dcloud/feature/gallery/imageedit/b$a;)V
    .locals 1

    .line 1
    sget v0, Lio/dcloud/base/R$style;->ImageTextDialog:I

    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 p1, -0x1

    iput p1, p0, Lio/dcloud/feature/gallery/imageedit/b;->e:I

    .line 8
    sget v0, Lio/dcloud/base/R$layout;->image_text_dialog:I

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setContentView(I)V

    iput-object p2, p0, Lio/dcloud/feature/gallery/imageedit/b;->b:Lio/dcloud/feature/gallery/imageedit/b$a;

    .line 10
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 12
    invoke-virtual {p2, p1, p1}, Landroid/view/Window;->setLayout(II)V

    :cond_0
    return-void
.end method

.method private a()V
    .locals 5

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/b;->a:Landroid/widget/EditText;

    .line 2
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/b;->b:Lio/dcloud/feature/gallery/imageedit/b$a;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/b;->f:Landroid/widget/TextView;

    .line 5
    invoke-virtual {v1}, Landroid/widget/TextView;->isSelected()Z

    move-result v1

    if-eqz v1, :cond_0

    iget v1, p0, Lio/dcloud/feature/gallery/imageedit/b;->e:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1

    const/high16 v2, -0x1000000

    goto :goto_0

    :cond_0
    iget v2, p0, Lio/dcloud/feature/gallery/imageedit/b;->e:I

    const/4 v1, 0x0

    :cond_1
    :goto_0
    iget-object v3, p0, Lio/dcloud/feature/gallery/imageedit/b;->b:Lio/dcloud/feature/gallery/imageedit/b$a;

    .line 15
    new-instance v4, Lio/dcloud/feature/gallery/imageedit/c/d;

    invoke-direct {v4, v0, v2, v1}, Lio/dcloud/feature/gallery/imageedit/c/d;-><init>(Ljava/lang/String;II)V

    invoke-interface {v3, v4}, Lio/dcloud/feature/gallery/imageedit/b$a;->a(Lio/dcloud/feature/gallery/imageedit/c/d;)V

    .line 17
    :cond_2
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method private b()V
    .locals 3

    .line 1
    :try_start_0
    const-class v0, Landroid/widget/TextView;

    const-string v1, "mCursorDrawableRes"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    .line 2
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/b;->a:Landroid/widget/EditText;

    .line 3
    sget v2, Lio/dcloud/base/R$drawable;->image_edit_cursor:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 5
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method


# virtual methods
.method public a(Lio/dcloud/feature/gallery/imageedit/c/d;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/feature/gallery/imageedit/b;->c:Lio/dcloud/feature/gallery/imageedit/c/d;

    return-void
.end method

.method public onCheckedChanged(Landroid/widget/RadioGroup;I)V
    .locals 0

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/b;->d:Lio/dcloud/feature/gallery/imageedit/view/IMGColorGroup;

    .line 1
    invoke-virtual {p1}, Lio/dcloud/feature/gallery/imageedit/view/IMGColorGroup;->getCheckColor()I

    move-result p1

    iput p1, p0, Lio/dcloud/feature/gallery/imageedit/b;->e:I

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/b;->f:Landroid/widget/TextView;

    .line 2
    invoke-virtual {p1}, Landroid/widget/TextView;->isSelected()Z

    move-result p1

    if-eqz p1, :cond_1

    iget p1, p0, Lio/dcloud/feature/gallery/imageedit/b;->e:I

    const/4 p2, -0x1

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/b;->a:Landroid/widget/EditText;

    const/high16 p2, -0x1000000

    .line 4
    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setTextColor(I)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/b;->a:Landroid/widget/EditText;

    .line 6
    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setTextColor(I)V

    :goto_0
    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/b;->a:Landroid/widget/EditText;

    iget p2, p0, Lio/dcloud/feature/gallery/imageedit/b;->e:I

    .line 8
    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setBackgroundColor(I)V

    goto :goto_1

    :cond_1
    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/b;->a:Landroid/widget/EditText;

    iget p2, p0, Lio/dcloud/feature/gallery/imageedit/b;->e:I

    .line 10
    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setTextColor(I)V

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/b;->a:Landroid/widget/EditText;

    const/4 p2, 0x0

    .line 11
    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setBackgroundColor(I)V

    :goto_1
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 1
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    .line 2
    sget v1, Lio/dcloud/base/R$id;->tv_done:I

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-ne v0, v1, :cond_0

    .line 3
    invoke-direct {p0}, Lio/dcloud/feature/gallery/imageedit/b;->a()V

    iput v3, p0, Lio/dcloud/feature/gallery/imageedit/b;->e:I

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/b;->a:Landroid/widget/EditText;

    .line 5
    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setBackgroundColor(I)V

    goto :goto_1

    .line 6
    :cond_0
    sget v1, Lio/dcloud/base/R$id;->tv_cancel:I

    if-ne v0, v1, :cond_1

    .line 7
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    iput v3, p0, Lio/dcloud/feature/gallery/imageedit/b;->e:I

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/b;->a:Landroid/widget/EditText;

    .line 9
    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setBackgroundColor(I)V

    goto :goto_1

    .line 10
    :cond_1
    sget v1, Lio/dcloud/base/R$id;->textview_1:I

    if-ne v0, v1, :cond_4

    .line 11
    invoke-virtual {p1}, Landroid/view/View;->isSelected()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setSelected(Z)V

    .line 12
    invoke-virtual {p1}, Landroid/view/View;->isSelected()Z

    move-result p1

    if-eqz p1, :cond_3

    iget p1, p0, Lio/dcloud/feature/gallery/imageedit/b;->e:I

    if-ne p1, v3, :cond_2

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/b;->a:Landroid/widget/EditText;

    const/high16 v0, -0x1000000

    .line 14
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTextColor(I)V

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/b;->a:Landroid/widget/EditText;

    .line 16
    invoke-virtual {p1, v3}, Landroid/widget/EditText;->setTextColor(I)V

    :goto_0
    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/b;->a:Landroid/widget/EditText;

    iget v0, p0, Lio/dcloud/feature/gallery/imageedit/b;->e:I

    .line 18
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setBackgroundColor(I)V

    goto :goto_1

    :cond_3
    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/b;->a:Landroid/widget/EditText;

    iget v0, p0, Lio/dcloud/feature/gallery/imageedit/b;->e:I

    .line 20
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTextColor(I)V

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/b;->a:Landroid/widget/EditText;

    .line 21
    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setBackgroundColor(I)V

    :cond_4
    :goto_1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    .line 3
    sget p1, Lio/dcloud/base/R$id;->cg_colors:I

    invoke-virtual {p0, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lio/dcloud/feature/gallery/imageedit/view/IMGColorGroup;

    iput-object p1, p0, Lio/dcloud/feature/gallery/imageedit/b;->d:Lio/dcloud/feature/gallery/imageedit/view/IMGColorGroup;

    .line 4
    invoke-virtual {p1, p0}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 5
    sget p1, Lio/dcloud/base/R$id;->et_text:I

    invoke-virtual {p0, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lio/dcloud/feature/gallery/imageedit/b;->a:Landroid/widget/EditText;

    .line 7
    sget p1, Lio/dcloud/base/R$id;->tv_cancel:I

    invoke-virtual {p0, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 8
    sget p1, Lio/dcloud/base/R$id;->tv_done:I

    invoke-virtual {p0, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 9
    sget p1, Lio/dcloud/base/R$id;->textview_1:I

    invoke-virtual {p0, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lio/dcloud/feature/gallery/imageedit/b;->f:Landroid/widget/TextView;

    .line 10
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/b;->f:Landroid/widget/TextView;

    const/4 v0, 0x0

    .line 11
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setSelected(Z)V

    return-void
.end method

.method protected onStart()V
    .locals 3

    .line 1
    invoke-super {p0}, Landroid/app/Dialog;->onStart()V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/b;->a:Landroid/widget/EditText;

    const/16 v1, 0x1e

    .line 2
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/EditText;->setPadding(IIII)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/b;->c:Lio/dcloud/feature/gallery/imageedit/c/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/b;->a:Landroid/widget/EditText;

    .line 4
    invoke-virtual {v0}, Lio/dcloud/feature/gallery/imageedit/c/d;->c()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/b;->c:Lio/dcloud/feature/gallery/imageedit/c/d;

    .line 5
    invoke-virtual {v0}, Lio/dcloud/feature/gallery/imageedit/c/d;->b()I

    move-result v0

    iput v0, p0, Lio/dcloud/feature/gallery/imageedit/b;->e:I

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/b;->a:Landroid/widget/EditText;

    .line 6
    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setTextColor(I)V

    .line 7
    invoke-direct {p0}, Lio/dcloud/feature/gallery/imageedit/b;->b()V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/b;->c:Lio/dcloud/feature/gallery/imageedit/c/d;

    .line 8
    invoke-virtual {v0}, Lio/dcloud/feature/gallery/imageedit/c/d;->a()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/b;->f:Landroid/widget/TextView;

    .line 10
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSelected(Z)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/b;->a:Landroid/widget/EditText;

    .line 11
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setBackgroundColor(I)V

    goto :goto_0

    :cond_0
    iput v0, p0, Lio/dcloud/feature/gallery/imageedit/b;->e:I

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/b;->a:Landroid/widget/EditText;

    .line 14
    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setBackgroundColor(I)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/b;->f:Landroid/widget/TextView;

    const/4 v1, 0x1

    .line 15
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSelected(Z)V

    :goto_0
    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/b;->c:Lio/dcloud/feature/gallery/imageedit/c/d;

    .line 18
    invoke-virtual {v0}, Lio/dcloud/feature/gallery/imageedit/c/d;->d()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/b;->a:Landroid/widget/EditText;

    .line 19
    invoke-virtual {v0}, Landroid/widget/EditText;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/feature/gallery/imageedit/b;->c:Lio/dcloud/feature/gallery/imageedit/c/d;

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/b;->a:Landroid/widget/EditText;

    const-string v2, ""

    .line 23
    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/b;->f:Landroid/widget/TextView;

    .line 24
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 28
    :goto_1
    invoke-virtual {p0}, Landroid/app/Dialog;->getCurrentFocus()Landroid/view/View;

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/b;->d:Lio/dcloud/feature/gallery/imageedit/view/IMGColorGroup;

    iget v1, p0, Lio/dcloud/feature/gallery/imageedit/b;->e:I

    .line 29
    invoke-virtual {v0, v1}, Lio/dcloud/feature/gallery/imageedit/view/IMGColorGroup;->setCheckColor(I)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/b;->a:Landroid/widget/EditText;

    .line 30
    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    return-void
.end method
