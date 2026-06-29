.class Lcom/mtxny/ibms/LanguageSettings$2;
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

    .line 38
    iput-object p1, p0, Lcom/mtxny/ibms/LanguageSettings$2;->this$0:Lcom/mtxny/ibms/LanguageSettings;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 41
    iget-object p1, p0, Lcom/mtxny/ibms/LanguageSettings$2;->this$0:Lcom/mtxny/ibms/LanguageSettings;

    invoke-virtual {p1}, Lcom/mtxny/ibms/LanguageSettings;->finish()V

    return-void
.end method
