.class Lcom/mtxny/ibms/BMSBottomFragment3$3;
.super Ljava/lang/Object;
.source "BMSBottomFragment3.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/BMSBottomFragment3;->onActivityCreated(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/BMSBottomFragment3;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/BMSBottomFragment3;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/mtxny/ibms/BMSBottomFragment3$3;->this$0:Lcom/mtxny/ibms/BMSBottomFragment3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 84
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottomFragment3$3;->this$0:Lcom/mtxny/ibms/BMSBottomFragment3;

    invoke-virtual {v0}, Lcom/mtxny/ibms/BMSBottomFragment3;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 85
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottomFragment3$3;->this$0:Lcom/mtxny/ibms/BMSBottomFragment3;

    invoke-virtual {v0}, Lcom/mtxny/ibms/BMSBottomFragment3;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0c0091

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 86
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    .line 87
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const v1, 0x7f0902ee

    .line 90
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 92
    new-instance v2, Lcom/mtxny/ibms/BMSBottomFragment3$3$1;

    invoke-direct {v2, p0, p1}, Lcom/mtxny/ibms/BMSBottomFragment3$3$1;-><init>(Lcom/mtxny/ibms/BMSBottomFragment3$3;Landroid/app/AlertDialog;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0902f8

    .line 100
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 102
    new-instance v1, Lcom/mtxny/ibms/BMSBottomFragment3$3$2;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/BMSBottomFragment3$3$2;-><init>(Lcom/mtxny/ibms/BMSBottomFragment3$3;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 113
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method
