.class public Lcom/mtxny/ibms/LanguageSettings;
.super Lcom/mtxny/ibms/base/BaseAct;
.source "LanguageSettings.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseAct;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 11

    .line 19
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseAct;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0050

    .line 20
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/LanguageSettings;->setContentView(I)V

    .line 22
    invoke-virtual {p0, p0}, Lcom/mtxny/ibms/LanguageSettings;->addActivity(Landroid/app/Activity;)V

    const p1, 0x7f0900a1

    .line 24
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/LanguageSettings;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 25
    new-instance v0, Lcom/mtxny/ibms/LanguageSettings$1;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/LanguageSettings$1;-><init>(Lcom/mtxny/ibms/LanguageSettings;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090114

    .line 38
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/LanguageSettings;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/mtxny/ibms/LanguageSettings$2;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/LanguageSettings$2;-><init>(Lcom/mtxny/ibms/LanguageSettings;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09018a

    .line 46
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/LanguageSettings;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f09018b

    .line 47
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/LanguageSettings;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/widget/TextView;

    const v0, 0x7f09018c

    .line 48
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/LanguageSettings;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/widget/TextView;

    const v0, 0x7f09018d

    .line 49
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/LanguageSettings;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/widget/TextView;

    .line 51
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->isZH_CN()Z

    move-result v0

    const v1, 0x7f080092

    const v2, 0x7f060062

    const/4 v3, 0x0

    const v4, 0x7f060063

    if-eqz v0, :cond_0

    .line 52
    invoke-virtual {p0}, Lcom/mtxny/ibms/LanguageSettings;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 53
    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 54
    invoke-virtual {p0}, Lcom/mtxny/ibms/LanguageSettings;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 55
    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setBackgroundResource(I)V

    goto :goto_0

    .line 57
    :cond_0
    invoke-virtual {p0}, Lcom/mtxny/ibms/LanguageSettings;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 58
    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 59
    invoke-virtual {p0}, Lcom/mtxny/ibms/LanguageSettings;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 60
    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    :goto_0
    const v0, 0x7f090188

    .line 63
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/LanguageSettings;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroid/widget/RelativeLayout;

    .line 64
    new-instance v10, Lcom/mtxny/ibms/LanguageSettings$3;

    move-object v0, v10

    move-object v1, p0

    move-object v2, p1

    move-object v3, v6

    move-object v4, v7

    move-object v5, v8

    invoke-direct/range {v0 .. v5}, Lcom/mtxny/ibms/LanguageSettings$3;-><init>(Lcom/mtxny/ibms/LanguageSettings;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v9, v10}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090189

    .line 88
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/LanguageSettings;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroid/widget/RelativeLayout;

    .line 89
    new-instance v10, Lcom/mtxny/ibms/LanguageSettings$4;

    move-object v0, v10

    invoke-direct/range {v0 .. v5}, Lcom/mtxny/ibms/LanguageSettings$4;-><init>(Lcom/mtxny/ibms/LanguageSettings;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v9, v10}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
