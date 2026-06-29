.class Lcom/mtxny/ibms/LanguageSettings$4;
.super Ljava/lang/Object;
.source "LanguageSettings.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/LanguageSettings;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/LanguageSettings;

.field final synthetic val$language1:Landroid/widget/TextView;

.field final synthetic val$language2:Landroid/widget/TextView;

.field final synthetic val$language3:Landroid/widget/TextView;

.field final synthetic val$language4:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/LanguageSettings;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0

    .line 89
    iput-object p1, p0, Lcom/mtxny/ibms/LanguageSettings$4;->this$0:Lcom/mtxny/ibms/LanguageSettings;

    iput-object p2, p0, Lcom/mtxny/ibms/LanguageSettings$4;->val$language1:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/mtxny/ibms/LanguageSettings$4;->val$language2:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/mtxny/ibms/LanguageSettings$4;->val$language3:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/mtxny/ibms/LanguageSettings$4;->val$language4:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 93
    iget-object p1, p0, Lcom/mtxny/ibms/LanguageSettings$4;->val$language1:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/mtxny/ibms/LanguageSettings$4;->this$0:Lcom/mtxny/ibms/LanguageSettings;

    invoke-virtual {v0}, Lcom/mtxny/ibms/LanguageSettings;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060063

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 94
    iget-object p1, p0, Lcom/mtxny/ibms/LanguageSettings$4;->val$language2:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 95
    iget-object p1, p0, Lcom/mtxny/ibms/LanguageSettings$4;->val$language3:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/mtxny/ibms/LanguageSettings$4;->this$0:Lcom/mtxny/ibms/LanguageSettings;

    invoke-virtual {v0}, Lcom/mtxny/ibms/LanguageSettings;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060062

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 96
    iget-object p1, p0, Lcom/mtxny/ibms/LanguageSettings$4;->val$language4:Landroid/widget/TextView;

    const v0, 0x7f080092

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    const-string p1, "en_US"

    .line 98
    invoke-static {p1}, Lcom/mtxny/ibms/util/CommonUtils;->saveLanguage(Ljava/lang/String;)V

    .line 99
    iget-object p1, p0, Lcom/mtxny/ibms/LanguageSettings$4;->this$0:Lcom/mtxny/ibms/LanguageSettings;

    invoke-static {p1}, Lcom/mtxny/ibms/util/CommonUtils;->switchLanguage(Landroid/content/Context;)V

    .line 100
    iget-object p1, p0, Lcom/mtxny/ibms/LanguageSettings$4;->this$0:Lcom/mtxny/ibms/LanguageSettings;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/LanguageSettings;->onCreate(Landroid/os/Bundle;)V

    .line 103
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/mtxny/ibms/LanguageSettings$4;->this$0:Lcom/mtxny/ibms/LanguageSettings;

    const-class v1, Lcom/mtxny/ibms/HomeBottom;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "id"

    const/16 v1, 0xa

    .line 104
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const v0, 0x10008000

    .line 106
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 107
    iget-object v0, p0, Lcom/mtxny/ibms/LanguageSettings$4;->this$0:Lcom/mtxny/ibms/LanguageSettings;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/LanguageSettings;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
