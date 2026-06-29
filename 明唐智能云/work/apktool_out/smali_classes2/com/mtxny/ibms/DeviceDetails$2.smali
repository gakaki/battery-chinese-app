.class Lcom/mtxny/ibms/DeviceDetails$2;
.super Ljava/lang/Object;
.source "DeviceDetails.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/DeviceDetails;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/DeviceDetails;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/DeviceDetails;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/mtxny/ibms/DeviceDetails$2;->this$0:Lcom/mtxny/ibms/DeviceDetails;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 37
    iget-object p1, p0, Lcom/mtxny/ibms/DeviceDetails$2;->this$0:Lcom/mtxny/ibms/DeviceDetails;

    invoke-virtual {p1}, Lcom/mtxny/ibms/DeviceDetails;->finish()V

    return-void
.end method
