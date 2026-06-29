.class Lcom/mtxny/ibms/HomeBottomFragment2$24;
.super Ljava/lang/Object;
.source "HomeBottomFragment2.java"

# interfaces
.implements Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment2;->initPopupWindow(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment2;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V
    .locals 0

    .line 1500
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$24;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismissListener()V
    .locals 1

    .line 1503
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$24;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1000(Lcom/mtxny/ibms/HomeBottomFragment2;)Landroid/widget/PopupWindow;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    return-void
.end method
