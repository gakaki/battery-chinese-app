.class Lcom/mtxny/ibms/Login_Activity$7;
.super Ljava/lang/Object;
.source "Login_Activity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Login_Activity;)V
    .locals 0

    .line 238
    iput-object p1, p0, Lcom/mtxny/ibms/Login_Activity$7;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 241
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x17

    if-lt p1, v0, :cond_1

    .line 242
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$7;->this$0:Lcom/mtxny/ibms/Login_Activity;

    const-string v0, "android.permission.CAMERA"

    invoke-static {p1, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    .line 244
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$7;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-virtual {p1}, Lcom/mtxny/ibms/Login_Activity;->gotoScan()V

    goto :goto_0

    .line 247
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$7;->this$0:Lcom/mtxny/ibms/Login_Activity;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x64

    invoke-static {p1, v0, v1}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    goto :goto_0

    .line 250
    :cond_1
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$7;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-virtual {p1}, Lcom/mtxny/ibms/Login_Activity;->gotoScan()V

    :goto_0
    return-void
.end method
