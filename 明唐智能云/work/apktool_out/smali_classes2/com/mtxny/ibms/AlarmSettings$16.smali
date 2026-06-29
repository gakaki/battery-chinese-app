.class Lcom/mtxny/ibms/AlarmSettings$16;
.super Ljava/lang/Object;
.source "AlarmSettings.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/AlarmSettings;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/AlarmSettings;

.field final synthetic val$image16:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/AlarmSettings;Landroid/widget/TextView;)V
    .locals 0

    .line 194
    iput-object p1, p0, Lcom/mtxny/ibms/AlarmSettings$16;->this$0:Lcom/mtxny/ibms/AlarmSettings;

    iput-object p2, p0, Lcom/mtxny/ibms/AlarmSettings$16;->val$image16:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 197
    iget-object p1, p0, Lcom/mtxny/ibms/AlarmSettings$16;->val$image16:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p1

    iget-object v0, p0, Lcom/mtxny/ibms/AlarmSettings$16;->this$0:Lcom/mtxny/ibms/AlarmSettings;

    invoke-virtual {v0}, Lcom/mtxny/ibms/AlarmSettings;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0800f8

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    const v0, 0x7f0800f6

    const/4 v2, 0x1

    if-ne p1, v2, :cond_0

    .line 198
    iget-object p1, p0, Lcom/mtxny/ibms/AlarmSettings$16;->val$image16:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    goto :goto_0

    .line 199
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/AlarmSettings$16;->val$image16:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p1

    iget-object v3, p0, Lcom/mtxny/ibms/AlarmSettings$16;->this$0:Lcom/mtxny/ibms/AlarmSettings;

    invoke-virtual {v3}, Lcom/mtxny/ibms/AlarmSettings;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-ne p1, v2, :cond_1

    .line 200
    iget-object p1, p0, Lcom/mtxny/ibms/AlarmSettings$16;->val$image16:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    :cond_1
    :goto_0
    return-void
.end method
