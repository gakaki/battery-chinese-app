.class Lcom/mtxny/ibms/ElectronicFence$1;
.super Ljava/lang/Object;
.source "ElectronicFence.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/ElectronicFence;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/ElectronicFence;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/ElectronicFence;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFence$1;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 74
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFence$1;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-virtual {p1}, Lcom/mtxny/ibms/ElectronicFence;->finish()V

    return-void
.end method
