.class Lcom/mtxny/ibms/Record$1;
.super Ljava/lang/Object;
.source "Record.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Record;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/Record;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Record;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/mtxny/ibms/Record$1;->this$0:Lcom/mtxny/ibms/Record;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 35
    iget-object p1, p0, Lcom/mtxny/ibms/Record$1;->this$0:Lcom/mtxny/ibms/Record;

    invoke-virtual {p1}, Lcom/mtxny/ibms/Record;->finish()V

    return-void
.end method
