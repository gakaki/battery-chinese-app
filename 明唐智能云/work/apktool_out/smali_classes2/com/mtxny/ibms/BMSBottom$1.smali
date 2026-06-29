.class Lcom/mtxny/ibms/BMSBottom$1;
.super Ljava/lang/Object;
.source "BMSBottom.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/BMSBottom;->onResume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/BMSBottom;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/BMSBottom;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lcom/mtxny/ibms/BMSBottom$1;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 109
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom$1;->this$0:Lcom/mtxny/ibms/BMSBottom;

    const-class v1, Lcom/mtxny/ibms/HomeBottom;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 110
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom$1;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/BMSBottom;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
