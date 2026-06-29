.class Lcom/mtxny/ibms/BMSBottomFragment2$10;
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

.field final synthetic val$text_10_3:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/BMSBottomFragment2;Landroid/widget/EditText;)V
    .locals 0

    .line 228
    iput-object p1, p0, Lcom/mtxny/ibms/BMSBottomFragment2$10;->this$0:Lcom/mtxny/ibms/BMSBottomFragment2;

    iput-object p2, p0, Lcom/mtxny/ibms/BMSBottomFragment2$10;->val$text_10_3:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 233
    iget-object p1, p0, Lcom/mtxny/ibms/BMSBottomFragment2$10;->val$text_10_3:Landroid/widget/EditText;

    const/4 p2, 0x3

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setGravity(I)V

    goto :goto_0

    .line 237
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/BMSBottomFragment2$10;->val$text_10_3:Landroid/widget/EditText;

    const/4 p2, 0x5

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setGravity(I)V

    :goto_0
    return-void
.end method
