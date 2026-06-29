.class Lcom/mtxny/ibms/Login_Activity$3;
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

    .line 198
    iput-object p1, p0, Lcom/mtxny/ibms/Login_Activity$3;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 201
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$3;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-virtual {p1}, Lcom/mtxny/ibms/Login_Activity;->show()V

    return-void
.end method
