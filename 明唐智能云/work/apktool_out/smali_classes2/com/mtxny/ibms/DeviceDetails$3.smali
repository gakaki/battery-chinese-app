.class Lcom/mtxny/ibms/DeviceDetails$3;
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

    .line 42
    iput-object p1, p0, Lcom/mtxny/ibms/DeviceDetails$3;->this$0:Lcom/mtxny/ibms/DeviceDetails;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 45
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/mtxny/ibms/DeviceDetails$3;->this$0:Lcom/mtxny/ibms/DeviceDetails;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 46
    invoke-static {}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0c008f

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 47
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    .line 48
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const v1, 0x7f0902f6

    .line 49
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 50
    new-instance v1, Lcom/mtxny/ibms/DeviceDetails$3$1;

    invoke-direct {v1, p0, p1}, Lcom/mtxny/ibms/DeviceDetails$3$1;-><init>(Lcom/mtxny/ibms/DeviceDetails$3;Landroid/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 57
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method
