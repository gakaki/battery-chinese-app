.class Lcom/mtxny/ibms/Login_Activity$14;
.super Ljava/lang/Object;
.source "Login_Activity.java"

# interfaces
.implements Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Login_Activity;->initPopupWindow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/Login_Activity;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Login_Activity;)V
    .locals 0

    .line 367
    iput-object p1, p0, Lcom/mtxny/ibms/Login_Activity$14;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismissListener()V
    .locals 1

    .line 370
    iget-object v0, p0, Lcom/mtxny/ibms/Login_Activity$14;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-static {v0}, Lcom/mtxny/ibms/Login_Activity;->access$200(Lcom/mtxny/ibms/Login_Activity;)Landroid/widget/PopupWindow;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    return-void
.end method
