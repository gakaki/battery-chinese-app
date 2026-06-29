.class Lcom/mtxny/ibms/ListSearchActivity$6;
.super Ljava/lang/Object;
.source "ListSearchActivity.java"

# interfaces
.implements Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/ListSearchActivity;->initPopupWindow(II)V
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

    .line 275
    iput-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity$6;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismissListener()V
    .locals 1

    .line 278
    iget-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity$6;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    invoke-static {v0}, Lcom/mtxny/ibms/ListSearchActivity;->access$100(Lcom/mtxny/ibms/ListSearchActivity;)Landroid/widget/PopupWindow;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    return-void
.end method
