.class public Lcom/g/gysdk/EloginActivityParam;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/g/gysdk/EloginActivityParam$UIErrorListener;
    }
.end annotation


# instance fields
.field private a:Landroid/app/Activity;

.field private b:Landroid/widget/TextView;

.field private c:Landroid/widget/TextView;

.field private d:Landroid/view/View;

.field private e:Landroid/widget/CheckBox;

.field private f:Landroid/widget/TextView;

.field private g:Landroid/view/View$OnClickListener;

.field private h:Lcom/g/gysdk/EloginActivityParam$UIErrorListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/g/gysdk/EloginActivityParam;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, Lcom/g/gysdk/EloginActivityParam;->a:Landroid/app/Activity;

    iput-object v0, p0, Lcom/g/gysdk/EloginActivityParam;->a:Landroid/app/Activity;

    iget-object v0, p1, Lcom/g/gysdk/EloginActivityParam;->b:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/g/gysdk/EloginActivityParam;->b:Landroid/widget/TextView;

    iget-object v0, p1, Lcom/g/gysdk/EloginActivityParam;->c:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/g/gysdk/EloginActivityParam;->c:Landroid/widget/TextView;

    iget-object v0, p1, Lcom/g/gysdk/EloginActivityParam;->d:Landroid/view/View;

    iput-object v0, p0, Lcom/g/gysdk/EloginActivityParam;->d:Landroid/view/View;

    iget-object v0, p1, Lcom/g/gysdk/EloginActivityParam;->e:Landroid/widget/CheckBox;

    iput-object v0, p0, Lcom/g/gysdk/EloginActivityParam;->e:Landroid/widget/CheckBox;

    iget-object v0, p1, Lcom/g/gysdk/EloginActivityParam;->f:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/g/gysdk/EloginActivityParam;->f:Landroid/widget/TextView;

    iget-object v0, p1, Lcom/g/gysdk/EloginActivityParam;->g:Landroid/view/View$OnClickListener;

    iput-object v0, p0, Lcom/g/gysdk/EloginActivityParam;->g:Landroid/view/View$OnClickListener;

    iget-object p1, p1, Lcom/g/gysdk/EloginActivityParam;->h:Lcom/g/gysdk/EloginActivityParam$UIErrorListener;

    iput-object p1, p0, Lcom/g/gysdk/EloginActivityParam;->h:Lcom/g/gysdk/EloginActivityParam$UIErrorListener;

    return-void
.end method


# virtual methods
.method public getActivity()Landroid/app/Activity;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/EloginActivityParam;->a:Landroid/app/Activity;

    return-object v0
.end method

.method public getLoginButton()Landroid/view/View;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/EloginActivityParam;->d:Landroid/view/View;

    return-object v0
.end method

.method public getLoginOnClickListener()Landroid/view/View$OnClickListener;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/EloginActivityParam;->g:Landroid/view/View$OnClickListener;

    return-object v0
.end method

.method public getNumberTextview()Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/EloginActivityParam;->b:Landroid/widget/TextView;

    return-object v0
.end method

.method public getPrivacyCheckbox()Landroid/widget/CheckBox;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/EloginActivityParam;->e:Landroid/widget/CheckBox;

    return-object v0
.end method

.method public getPrivacyTextview()Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/EloginActivityParam;->f:Landroid/widget/TextView;

    return-object v0
.end method

.method public getSloganTextview()Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/EloginActivityParam;->c:Landroid/widget/TextView;

    return-object v0
.end method

.method public getUiErrorListener()Lcom/g/gysdk/EloginActivityParam$UIErrorListener;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/EloginActivityParam;->h:Lcom/g/gysdk/EloginActivityParam$UIErrorListener;

    return-object v0
.end method

.method public isValid()Z
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/EloginActivityParam;->a:Landroid/app/Activity;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/g/gysdk/EloginActivityParam;->b:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/g/gysdk/EloginActivityParam;->c:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/g/gysdk/EloginActivityParam;->d:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/g/gysdk/EloginActivityParam;->e:Landroid/widget/CheckBox;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/g/gysdk/EloginActivityParam;->f:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public setActivity(Landroid/app/Activity;)Lcom/g/gysdk/EloginActivityParam;
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/EloginActivityParam;->a:Landroid/app/Activity;

    return-object p0
.end method

.method public setLoginButton(Landroid/view/View;)Lcom/g/gysdk/EloginActivityParam;
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/EloginActivityParam;->d:Landroid/view/View;

    return-object p0
.end method

.method public setLoginOnClickListener(Landroid/view/View$OnClickListener;)Lcom/g/gysdk/EloginActivityParam;
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/EloginActivityParam;->g:Landroid/view/View$OnClickListener;

    return-object p0
.end method

.method public setNumberTextview(Landroid/widget/TextView;)Lcom/g/gysdk/EloginActivityParam;
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/EloginActivityParam;->b:Landroid/widget/TextView;

    return-object p0
.end method

.method public setPrivacyCheckbox(Landroid/widget/CheckBox;)Lcom/g/gysdk/EloginActivityParam;
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/EloginActivityParam;->e:Landroid/widget/CheckBox;

    return-object p0
.end method

.method public setPrivacyTextview(Landroid/widget/TextView;)Lcom/g/gysdk/EloginActivityParam;
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/EloginActivityParam;->f:Landroid/widget/TextView;

    return-object p0
.end method

.method public setSloganTextview(Landroid/widget/TextView;)Lcom/g/gysdk/EloginActivityParam;
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/EloginActivityParam;->c:Landroid/widget/TextView;

    return-object p0
.end method

.method public setUiErrorListener(Lcom/g/gysdk/EloginActivityParam$UIErrorListener;)Lcom/g/gysdk/EloginActivityParam;
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/EloginActivityParam;->h:Lcom/g/gysdk/EloginActivityParam$UIErrorListener;

    return-object p0
.end method
