.class Lcom/mtxny/ibms/BindPhone$1;
.super Ljava/lang/Object;
.source "BindPhone.java"

# interfaces
.implements Lcom/mtxny/ibms/Login_Activity$EditTextChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/BindPhone;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/BindPhone;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/BindPhone;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/mtxny/ibms/BindPhone$1;->this$0:Lcom/mtxny/ibms/BindPhone;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public allHasContent(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 84
    iget-object p1, p0, Lcom/mtxny/ibms/BindPhone$1;->this$0:Lcom/mtxny/ibms/BindPhone;

    iget-object p1, p1, Lcom/mtxny/ibms/BindPhone;->tv_submit:Landroid/widget/TextView;

    const v0, 0x7f08015f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    goto :goto_0

    .line 86
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/BindPhone$1;->this$0:Lcom/mtxny/ibms/BindPhone;

    iget-object p1, p1, Lcom/mtxny/ibms/BindPhone;->tv_submit:Landroid/widget/TextView;

    const v0, 0x7f08015e

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    :goto_0
    return-void
.end method
