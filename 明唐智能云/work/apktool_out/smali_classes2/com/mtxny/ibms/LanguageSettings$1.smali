.class Lcom/mtxny/ibms/LanguageSettings$1;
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


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/LanguageSettings;)V
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mtxny/ibms/LanguageSettings$1;->this$0:Lcom/mtxny/ibms/LanguageSettings;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 30
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/mtxny/ibms/LanguageSettings$1;->this$0:Lcom/mtxny/ibms/LanguageSettings;

    const-class v1, Lcom/mtxny/ibms/HomeBottom;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "id"

    const/4 v1, 0x6

    .line 31
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 32
    iget-object v0, p0, Lcom/mtxny/ibms/LanguageSettings$1;->this$0:Lcom/mtxny/ibms/LanguageSettings;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/LanguageSettings;->startActivity(Landroid/content/Intent;)V

    .line 33
    iget-object p1, p0, Lcom/mtxny/ibms/LanguageSettings$1;->this$0:Lcom/mtxny/ibms/LanguageSettings;

    invoke-virtual {p1}, Lcom/mtxny/ibms/LanguageSettings;->finish()V

    return-void
.end method
