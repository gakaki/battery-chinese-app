.class Lcom/mtxny/ibms/RepairListBottom$1;
.super Ljava/lang/Object;
.source "RepairListBottom.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/RepairListBottom;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/RepairListBottom;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/RepairListBottom;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lcom/mtxny/ibms/RepairListBottom$1;->this$0:Lcom/mtxny/ibms/RepairListBottom;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 82
    iget-object p1, p0, Lcom/mtxny/ibms/RepairListBottom$1;->this$0:Lcom/mtxny/ibms/RepairListBottom;

    invoke-virtual {p1}, Lcom/mtxny/ibms/RepairListBottom;->finish()V

    return-void
.end method
