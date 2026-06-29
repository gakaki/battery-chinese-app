.class Lcom/mtxny/ibms/loading/BaseDialog$3;
.super Ljava/lang/Object;
.source "BaseDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/loading/BaseDialog;->show(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/loading/BaseDialog;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/loading/BaseDialog;)V
    .locals 0

    .line 239
    iput-object p1, p0, Lcom/mtxny/ibms/loading/BaseDialog$3;->this$0:Lcom/mtxny/ibms/loading/BaseDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 242
    iget-object v0, p0, Lcom/mtxny/ibms/loading/BaseDialog$3;->this$0:Lcom/mtxny/ibms/loading/BaseDialog;

    invoke-virtual {v0}, Lcom/mtxny/ibms/loading/BaseDialog;->dismiss()V

    return-void
.end method
