.class Lcom/mtxny/ibms/Repair_details$1;
.super Ljava/lang/Object;
.source "Repair_details.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Repair_details;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/Repair_details;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Repair_details;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/mtxny/ibms/Repair_details$1;->this$0:Lcom/mtxny/ibms/Repair_details;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 62
    iget-object p1, p0, Lcom/mtxny/ibms/Repair_details$1;->this$0:Lcom/mtxny/ibms/Repair_details;

    invoke-virtual {p1}, Lcom/mtxny/ibms/Repair_details;->finish()V

    return-void
.end method
