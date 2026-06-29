.class Lcom/mtxny/ibms/Instructions$2;
.super Ljava/lang/Object;
.source "Instructions.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Instructions;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/Instructions;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Instructions;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lcom/mtxny/ibms/Instructions$2;->this$0:Lcom/mtxny/ibms/Instructions;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 41
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/mtxny/ibms/Instructions$2;->this$0:Lcom/mtxny/ibms/Instructions;

    const-class v1, Lcom/mtxny/ibms/Record;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 42
    iget-object v0, p0, Lcom/mtxny/ibms/Instructions$2;->this$0:Lcom/mtxny/ibms/Instructions;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/Instructions;->startActivity(Landroid/content/Intent;)V

    .line 43
    iget-object p1, p0, Lcom/mtxny/ibms/Instructions$2;->this$0:Lcom/mtxny/ibms/Instructions;

    invoke-virtual {p1}, Lcom/mtxny/ibms/Instructions;->finish()V

    return-void
.end method
