.class Lcom/mtxny/ibms/HomeBottomFragment4$4;
.super Ljava/lang/Object;
.source "HomeBottomFragment4.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment4;->showGpsDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

.field final synthetic val$mIosDialog:Lcom/mtxny/ibms/widget/IosDialog;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment4;Lcom/mtxny/ibms/widget/IosDialog;)V
    .locals 0

    .line 257
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4$4;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    iput-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment4$4;->val$mIosDialog:Lcom/mtxny/ibms/widget/IosDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 260
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4$4;->val$mIosDialog:Lcom/mtxny/ibms/widget/IosDialog;

    invoke-virtual {p1}, Lcom/mtxny/ibms/widget/IosDialog;->dismiss()V

    .line 261
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.LOCATION_SOURCE_SETTINGS"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 262
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4$4;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/mtxny/ibms/HomeBottomFragment4;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method
