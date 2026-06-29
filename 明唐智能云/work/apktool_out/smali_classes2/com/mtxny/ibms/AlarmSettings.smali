.class public Lcom/mtxny/ibms/AlarmSettings;
.super Lcom/mtxny/ibms/base/BaseAct;
.source "AlarmSettings.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseAct;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 17
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseAct;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0022

    .line 18
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/AlarmSettings;->setContentView(I)V

    .line 19
    invoke-virtual {p0, p0}, Lcom/mtxny/ibms/AlarmSettings;->addActivity(Landroid/app/Activity;)V

    const p1, 0x7f090061

    .line 21
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/AlarmSettings;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 22
    new-instance v0, Lcom/mtxny/ibms/AlarmSettings$1;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/AlarmSettings$1;-><init>(Lcom/mtxny/ibms/AlarmSettings;Landroid/widget/TextView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09006a

    .line 32
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/AlarmSettings;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 33
    new-instance v0, Lcom/mtxny/ibms/AlarmSettings$2;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/AlarmSettings$2;-><init>(Lcom/mtxny/ibms/AlarmSettings;Landroid/widget/TextView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09006b

    .line 44
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/AlarmSettings;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 45
    new-instance v0, Lcom/mtxny/ibms/AlarmSettings$3;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/AlarmSettings$3;-><init>(Lcom/mtxny/ibms/AlarmSettings;Landroid/widget/TextView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09006c

    .line 55
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/AlarmSettings;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 56
    new-instance v0, Lcom/mtxny/ibms/AlarmSettings$4;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/AlarmSettings$4;-><init>(Lcom/mtxny/ibms/AlarmSettings;Landroid/widget/TextView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09006d

    .line 66
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/AlarmSettings;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 67
    new-instance v0, Lcom/mtxny/ibms/AlarmSettings$5;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/AlarmSettings$5;-><init>(Lcom/mtxny/ibms/AlarmSettings;Landroid/widget/TextView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09006e

    .line 76
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/AlarmSettings;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 77
    new-instance v0, Lcom/mtxny/ibms/AlarmSettings$6;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/AlarmSettings$6;-><init>(Lcom/mtxny/ibms/AlarmSettings;Landroid/widget/TextView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09006f

    .line 88
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/AlarmSettings;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 89
    new-instance v0, Lcom/mtxny/ibms/AlarmSettings$7;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/AlarmSettings$7;-><init>(Lcom/mtxny/ibms/AlarmSettings;Landroid/widget/TextView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090070

    .line 100
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/AlarmSettings;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 101
    new-instance v0, Lcom/mtxny/ibms/AlarmSettings$8;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/AlarmSettings$8;-><init>(Lcom/mtxny/ibms/AlarmSettings;Landroid/widget/TextView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090071

    .line 112
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/AlarmSettings;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 113
    new-instance v0, Lcom/mtxny/ibms/AlarmSettings$9;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/AlarmSettings$9;-><init>(Lcom/mtxny/ibms/AlarmSettings;Landroid/widget/TextView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090062

    .line 124
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/AlarmSettings;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 125
    new-instance v0, Lcom/mtxny/ibms/AlarmSettings$10;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/AlarmSettings$10;-><init>(Lcom/mtxny/ibms/AlarmSettings;Landroid/widget/TextView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090063

    .line 135
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/AlarmSettings;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 136
    new-instance v0, Lcom/mtxny/ibms/AlarmSettings$11;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/AlarmSettings$11;-><init>(Lcom/mtxny/ibms/AlarmSettings;Landroid/widget/TextView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090064

    .line 147
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/AlarmSettings;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 148
    new-instance v0, Lcom/mtxny/ibms/AlarmSettings$12;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/AlarmSettings$12;-><init>(Lcom/mtxny/ibms/AlarmSettings;Landroid/widget/TextView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090065

    .line 159
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/AlarmSettings;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 160
    new-instance v0, Lcom/mtxny/ibms/AlarmSettings$13;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/AlarmSettings$13;-><init>(Lcom/mtxny/ibms/AlarmSettings;Landroid/widget/TextView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090066

    .line 169
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/AlarmSettings;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 170
    new-instance v0, Lcom/mtxny/ibms/AlarmSettings$14;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/AlarmSettings$14;-><init>(Lcom/mtxny/ibms/AlarmSettings;Landroid/widget/TextView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090067

    .line 181
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/AlarmSettings;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 182
    new-instance v0, Lcom/mtxny/ibms/AlarmSettings$15;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/AlarmSettings$15;-><init>(Lcom/mtxny/ibms/AlarmSettings;Landroid/widget/TextView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090068

    .line 193
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/AlarmSettings;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 194
    new-instance v0, Lcom/mtxny/ibms/AlarmSettings$16;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/AlarmSettings$16;-><init>(Lcom/mtxny/ibms/AlarmSettings;Landroid/widget/TextView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090069

    .line 205
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/AlarmSettings;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 206
    new-instance v0, Lcom/mtxny/ibms/AlarmSettings$17;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/AlarmSettings$17;-><init>(Lcom/mtxny/ibms/AlarmSettings;Landroid/widget/TextView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090092

    .line 217
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/AlarmSettings;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 218
    new-instance v0, Lcom/mtxny/ibms/AlarmSettings$18;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/AlarmSettings$18;-><init>(Lcom/mtxny/ibms/AlarmSettings;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
