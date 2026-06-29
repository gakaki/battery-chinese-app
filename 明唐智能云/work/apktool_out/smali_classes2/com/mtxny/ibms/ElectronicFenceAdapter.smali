.class public Lcom/mtxny/ibms/ElectronicFenceAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "ElectronicFenceAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;,
        Lcom/mtxny/ibms/ElectronicFenceAdapter$OnItemClickListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field public address:Ljava/lang/String;

.field private lContext:Landroid/content/Context;

.field public mList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;",
            ">;"
        }
    .end annotation
.end field

.field public now_user_id:Ljava/lang/String;

.field private onItemClickListener:Lcom/mtxny/ibms/ElectronicFenceAdapter$OnItemClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/mtxny/ibms/ElectronicFenceAdapter$OnItemClickListener;)V
    .locals 1

    .line 42
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    const-string v0, ""

    .line 36
    iput-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter;->address:Ljava/lang/String;

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter;->mList:Ljava/util/List;

    .line 44
    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter;->lContext:Landroid/content/Context;

    .line 45
    iput-object p2, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter;->onItemClickListener:Lcom/mtxny/ibms/ElectronicFenceAdapter$OnItemClickListener;

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/ElectronicFenceAdapter;)Lcom/mtxny/ibms/ElectronicFenceAdapter$OnItemClickListener;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter;->onItemClickListener:Lcom/mtxny/ibms/ElectronicFenceAdapter$OnItemClickListener;

    return-object p0
.end method

.method static synthetic access$100(Lcom/mtxny/ibms/ElectronicFenceAdapter;)Landroid/content/Context;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter;->lContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$200(Lcom/mtxny/ibms/ElectronicFenceAdapter;Ljava/lang/String;I)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2}, Lcom/mtxny/ibms/ElectronicFenceAdapter;->delectElefence(Ljava/lang/String;I)V

    return-void
.end method

.method private delectElefence(Ljava/lang/String;I)V
    .locals 2

    .line 162
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "number"

    .line 163
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 165
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "token"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    new-instance p1, Lcom/mtxny/ibms/ElectronicFenceAdapter$3;

    invoke-direct {p1, p0, p2}, Lcom/mtxny/ibms/ElectronicFenceAdapter$3;-><init>(Lcom/mtxny/ibms/ElectronicFenceAdapter;I)V

    const-string p2, "https://app.mtbms.com:883/index.php/app/v1.0/elefence/delElement"

    invoke-static {p2, v0, p1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter;->mList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 34
    check-cast p1, Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/mtxny/ibms/ElectronicFenceAdapter;->onBindViewHolder(Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;I)V
    .locals 2

    .line 63
    iget-object v0, p1, Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;->name:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter;->mList:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;->getNumber()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 65
    iget-object v0, p1, Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;->info:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter;->address:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 67
    iget-object v0, p1, Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;->layout_content:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter;->lContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/mtxny/ibms/ElectronicFenceUtils;->getScreenWidth(Landroid/content/Context;)I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 70
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter;->mList:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;->getIsapp()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter;->mList:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;->getUser_id()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter;->now_user_id:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 71
    iget-object v0, p1, Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;->btn_Delete:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 73
    :cond_0
    iget-object v0, p1, Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;->btn_Delete:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 76
    :goto_0
    iget-object v0, p1, Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;->layout_content:Landroid/view/ViewGroup;

    new-instance v1, Lcom/mtxny/ibms/ElectronicFenceAdapter$1;

    invoke-direct {v1, p0, p2}, Lcom/mtxny/ibms/ElectronicFenceAdapter$1;-><init>(Lcom/mtxny/ibms/ElectronicFenceAdapter;I)V

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 86
    iget-object p2, p1, Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;->btn_Delete:Landroid/widget/TextView;

    new-instance v0, Lcom/mtxny/ibms/ElectronicFenceAdapter$2;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/ElectronicFenceAdapter$2;-><init>(Lcom/mtxny/ibms/ElectronicFenceAdapter;Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;)V

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 34
    invoke-virtual {p0, p1, p2}, Lcom/mtxny/ibms/ElectronicFenceAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;
    .locals 2

    .line 112
    iget-object p2, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter;->lContext:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c003f

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 113
    new-instance p2, Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;

    invoke-direct {p2, p0, p1}, Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;-><init>(Lcom/mtxny/ibms/ElectronicFenceAdapter;Landroid/view/View;)V

    return-object p2
.end method

.method public removeData(I)V
    .locals 1

    .line 147
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter;->mList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 148
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/ElectronicFenceAdapter;->notifyItemRemoved(I)V

    .line 150
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter;->lContext:Landroid/content/Context;

    check-cast v0, Lcom/mtxny/ibms/ElectronicFence;

    .line 151
    iget-object v0, v0, Lcom/mtxny/ibms/ElectronicFence;->existNums:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    return-void
.end method
