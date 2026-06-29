.class Lcom/mtxny/ibms/BMSBottomFragment2$2;
.super Ljava/lang/Object;
.source "BMSBottomFragment2.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/BMSBottomFragment2;->onActivityCreated(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/BMSBottomFragment2;

.field final synthetic val$text_2_3:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/BMSBottomFragment2;Landroid/widget/EditText;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/mtxny/ibms/BMSBottomFragment2$2;->this$0:Lcom/mtxny/ibms/BMSBottomFragment2;

    iput-object p2, p0, Lcom/mtxny/ibms/BMSBottomFragment2$2;->val$text_2_3:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 104
    iget-object p1, p0, Lcom/mtxny/ibms/BMSBottomFragment2$2;->val$text_2_3:Landroid/widget/EditText;

    const/4 p2, 0x3

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setGravity(I)V

    goto :goto_0

    .line 108
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/BMSBottomFragment2$2;->val$text_2_3:Landroid/widget/EditText;

    const/4 p2, 0x5

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setGravity(I)V

    :goto_0
    return-void
.end method
