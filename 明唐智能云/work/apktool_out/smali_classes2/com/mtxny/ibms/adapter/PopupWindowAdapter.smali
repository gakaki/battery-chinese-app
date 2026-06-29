.class public Lcom/mtxny/ibms/adapter/PopupWindowAdapter;
.super Landroid/widget/BaseAdapter;
.source "PopupWindowAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDelitemListener;,
        Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDismissListener;,
        Lcom/mtxny/ibms/adapter/PopupWindowAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private delitemListener:Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDelitemListener;

.field private dismissListener:Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDismissListener;

.field private list:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/ArrayList;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;->mContext:Landroid/content/Context;

    .line 23
    iput-object p2, p0, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;->list:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/adapter/PopupWindowAdapter;)Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDelitemListener;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;->delitemListener:Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDelitemListener;

    return-object p0
.end method

.method static synthetic access$100(Lcom/mtxny/ibms/adapter/PopupWindowAdapter;)Ljava/util/ArrayList;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;->list:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$200(Lcom/mtxny/ibms/adapter/PopupWindowAdapter;)Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDismissListener;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;->dismissListener:Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDismissListener;

    return-object p0
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;->list:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;->list:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    if-nez p2, :cond_0

    .line 45
    new-instance p2, Lcom/mtxny/ibms/adapter/PopupWindowAdapter$ViewHolder;

    invoke-direct {p2}, Lcom/mtxny/ibms/adapter/PopupWindowAdapter$ViewHolder;-><init>()V

    .line 46
    iget-object p3, p0, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;->mContext:Landroid/content/Context;

    invoke-static {p3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p3

    const v0, 0x7f0c007f

    const/4 v1, 0x0

    invoke-virtual {p3, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    const v0, 0x7f090209

    .line 47
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/mtxny/ibms/adapter/PopupWindowAdapter$ViewHolder;->tv:Landroid/widget/TextView;

    const v0, 0x7f09020a

    .line 48
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p2, Lcom/mtxny/ibms/adapter/PopupWindowAdapter$ViewHolder;->iv:Landroid/widget/ImageView;

    .line 49
    invoke-virtual {p3, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 51
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/mtxny/ibms/adapter/PopupWindowAdapter$ViewHolder;

    move-object v2, p3

    move-object p3, p2

    move-object p2, v2

    .line 54
    :goto_0
    iget-object v0, p2, Lcom/mtxny/ibms/adapter/PopupWindowAdapter$ViewHolder;->tv:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;->list:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 55
    iget-object p2, p2, Lcom/mtxny/ibms/adapter/PopupWindowAdapter$ViewHolder;->iv:Landroid/widget/ImageView;

    new-instance v0, Lcom/mtxny/ibms/adapter/PopupWindowAdapter$1;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/adapter/PopupWindowAdapter$1;-><init>(Lcom/mtxny/ibms/adapter/PopupWindowAdapter;I)V

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p3
.end method

.method public setDelitemListener(Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDelitemListener;)V
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;->delitemListener:Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDelitemListener;

    return-void
.end method

.method public setDismissListener(Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDismissListener;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;->dismissListener:Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDismissListener;

    return-void
.end method
