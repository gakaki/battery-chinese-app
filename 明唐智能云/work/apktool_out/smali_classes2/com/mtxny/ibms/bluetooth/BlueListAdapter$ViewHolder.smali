.class public final Lcom/mtxny/ibms/bluetooth/BlueListAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "BlueListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bluetooth/BlueListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "ViewHolder"
.end annotation


# instance fields
.field public device_type_img:Landroid/widget/ImageView;

.field final synthetic this$0:Lcom/mtxny/ibms/bluetooth/BlueListAdapter;

.field public tv_blue_address:Landroid/widget/TextView;

.field public tv_blue_name:Landroid/widget/TextView;

.field public tv_blue_state:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/bluetooth/BlueListAdapter;)V
    .locals 0

    .line 183
    iput-object p1, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$ViewHolder;->this$0:Lcom/mtxny/ibms/bluetooth/BlueListAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
