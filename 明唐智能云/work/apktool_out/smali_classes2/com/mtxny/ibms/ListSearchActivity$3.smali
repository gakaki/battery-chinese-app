.class Lcom/mtxny/ibms/ListSearchActivity$3;
.super Ljava/lang/Object;
.source "ListSearchActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/ListSearchActivity;->initEditSearch()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/ListSearchActivity;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/ListSearchActivity;)V
    .locals 0

    .line 185
    iput-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity$3;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 193
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_0

    if-lez p3, :cond_0

    .line 194
    iget-object p2, p0, Lcom/mtxny/ibms/ListSearchActivity$3;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    invoke-virtual {p2}, Lcom/mtxny/ibms/ListSearchActivity;->clearList()V

    .line 195
    iget-object p2, p0, Lcom/mtxny/ibms/ListSearchActivity$3;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    iget-object p2, p2, Lcom/mtxny/ibms/ListSearchActivity;->iv_lsf_del:Landroid/widget/ImageView;

    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 198
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_1

    .line 199
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity$3;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    iget-object p1, p1, Lcom/mtxny/ibms/ListSearchActivity;->iv_lsf_del:Landroid/widget/ImageView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_1
    return-void
.end method
