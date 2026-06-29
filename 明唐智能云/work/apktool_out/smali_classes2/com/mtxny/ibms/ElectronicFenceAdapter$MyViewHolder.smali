.class Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "ElectronicFenceAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/ElectronicFenceAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MyViewHolder"
.end annotation


# instance fields
.field public btn_Delete:Landroid/widget/TextView;

.field public imageView25:Landroid/widget/ImageView;

.field public info:Landroid/widget/TextView;

.field public layout_content:Landroid/view/ViewGroup;

.field public name:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/mtxny/ibms/ElectronicFenceAdapter;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/ElectronicFenceAdapter;Landroid/view/View;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;->this$0:Lcom/mtxny/ibms/ElectronicFenceAdapter;

    .line 133
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    const p1, 0x7f090341

    .line 134
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;->btn_Delete:Landroid/widget/TextView;

    const p1, 0x7f0901d9

    .line 135
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;->name:Landroid/widget/TextView;

    const p1, 0x7f090153

    .line 136
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;->info:Landroid/widget/TextView;

    const p1, 0x7f09013d

    .line 137
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;->imageView25:Landroid/widget/ImageView;

    const p1, 0x7f090191

    .line 138
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;->layout_content:Landroid/view/ViewGroup;

    return-void
.end method
