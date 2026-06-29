.class Lcom/mtxny/ibms/Login_Activity$11;
.super Ljava/lang/Object;
.source "Login_Activity.java"

# interfaces
.implements Lcom/mtxny/ibms/Login_Activity$EditTextChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Login_Activity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/Login_Activity;

.field final synthetic val$mMainTv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Login_Activity;Landroid/widget/TextView;)V
    .locals 0

    .line 311
    iput-object p1, p0, Lcom/mtxny/ibms/Login_Activity$11;->this$0:Lcom/mtxny/ibms/Login_Activity;

    iput-object p2, p0, Lcom/mtxny/ibms/Login_Activity$11;->val$mMainTv:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public allHasContent(Z)V
    .locals 2

    .line 314
    iget-object v0, p0, Lcom/mtxny/ibms/Login_Activity$11;->this$0:Lcom/mtxny/ibms/Login_Activity;

    const v1, 0x7f0901c2

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/Login_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz p1, :cond_0

    const p1, 0x7f08015f

    .line 319
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    goto :goto_0

    .line 321
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$11;->val$mMainTv:Landroid/widget/TextView;

    const v0, 0x7f08015e

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    :goto_0
    return-void
.end method
