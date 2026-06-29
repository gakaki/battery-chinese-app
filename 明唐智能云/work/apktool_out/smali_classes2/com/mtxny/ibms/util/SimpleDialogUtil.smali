.class public Lcom/mtxny/ibms/util/SimpleDialogUtil;
.super Ljava/lang/Object;
.source "SimpleDialogUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/util/SimpleDialogUtil$OnDialogListener;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static showBaseDialog(Ljava/lang/String;Landroid/content/Context;Lcom/mtxny/ibms/util/SimpleDialogUtil$OnDialogListener;)V
    .locals 6

    const-string v1, ""

    const-string v2, ""

    const-string v3, ""

    move-object v0, p0

    move-object v4, p1

    move-object v5, p2

    .line 20
    invoke-static/range {v0 .. v5}, Lcom/mtxny/ibms/util/SimpleDialogUtil;->showBaseDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Lcom/mtxny/ibms/util/SimpleDialogUtil$OnDialogListener;)V

    return-void
.end method

.method public static showBaseDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Lcom/mtxny/ibms/util/SimpleDialogUtil$OnDialogListener;)V
    .locals 9

    .line 35
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x7f100213

    invoke-direct {v0, p4, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    const-string v1, "layout_inflater"

    .line 36
    invoke-virtual {p4, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/view/LayoutInflater;

    const v1, 0x7f0c003a

    const/4 v2, 0x0

    .line 38
    invoke-virtual {p4, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p4

    check-cast p4, Landroid/widget/LinearLayout;

    .line 39
    invoke-virtual {v0, p4}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    .line 40
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 42
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p4

    const/16 v2, 0x11

    .line 43
    invoke-virtual {p4, v2}, Landroid/view/Window;->setGravity(I)V

    .line 45
    invoke-virtual {p4, v1}, Landroid/view/Window;->setContentView(I)V

    const v1, 0x7f09033f

    .line 47
    invoke-virtual {p4, v1}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v2, 0x7f09033d

    .line 48
    invoke-virtual {p4, v2}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    const v4, 0x7f09033e

    .line 49
    invoke-virtual {p4, v4}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    const-string v6, "-1"

    .line 51
    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/16 v8, 0x8

    if-eqz v7, :cond_0

    .line 52
    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 53
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_1

    .line 54
    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 56
    :cond_1
    :goto_0
    invoke-virtual {p2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 57
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 58
    :cond_2
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    .line 59
    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 62
    :cond_3
    :goto_1
    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 64
    invoke-virtual {p4, v4}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object p0

    new-instance p1, Lcom/mtxny/ibms/util/SimpleDialogUtil$1;

    invoke-direct {p1, v0, p5, p3}, Lcom/mtxny/ibms/util/SimpleDialogUtil$1;-><init>(Landroid/app/AlertDialog;Lcom/mtxny/ibms/util/SimpleDialogUtil$OnDialogListener;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 75
    invoke-virtual {p4, v2}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object p0

    new-instance p1, Lcom/mtxny/ibms/util/SimpleDialogUtil$2;

    invoke-direct {p1, v0, p5, p3}, Lcom/mtxny/ibms/util/SimpleDialogUtil$2;-><init>(Landroid/app/AlertDialog;Lcom/mtxny/ibms/util/SimpleDialogUtil$OnDialogListener;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
