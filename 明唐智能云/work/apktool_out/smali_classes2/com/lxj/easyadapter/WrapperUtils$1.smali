.class final Lcom/lxj/easyadapter/WrapperUtils$1;
.super Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;
.source "WrapperUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/easyadapter/WrapperUtils;->onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;Lcom/lxj/easyadapter/WrapperUtils$SpanSizeCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$callback:Lcom/lxj/easyadapter/WrapperUtils$SpanSizeCallback;

.field final synthetic val$gridLayoutManager:Landroidx/recyclerview/widget/GridLayoutManager;

.field final synthetic val$spanSizeLookup:Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;


# direct methods
.method constructor <init>(Lcom/lxj/easyadapter/WrapperUtils$SpanSizeCallback;Landroidx/recyclerview/widget/GridLayoutManager;Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/lxj/easyadapter/WrapperUtils$1;->val$callback:Lcom/lxj/easyadapter/WrapperUtils$SpanSizeCallback;

    iput-object p2, p0, Lcom/lxj/easyadapter/WrapperUtils$1;->val$gridLayoutManager:Landroidx/recyclerview/widget/GridLayoutManager;

    iput-object p3, p0, Lcom/lxj/easyadapter/WrapperUtils$1;->val$spanSizeLookup:Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;

    invoke-direct {p0}, Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;-><init>()V

    return-void
.end method


# virtual methods
.method public getSpanSize(I)I
    .locals 3

    .line 32
    iget-object v0, p0, Lcom/lxj/easyadapter/WrapperUtils$1;->val$callback:Lcom/lxj/easyadapter/WrapperUtils$SpanSizeCallback;

    iget-object v1, p0, Lcom/lxj/easyadapter/WrapperUtils$1;->val$gridLayoutManager:Landroidx/recyclerview/widget/GridLayoutManager;

    iget-object v2, p0, Lcom/lxj/easyadapter/WrapperUtils$1;->val$spanSizeLookup:Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;

    invoke-interface {v0, v1, v2, p1}, Lcom/lxj/easyadapter/WrapperUtils$SpanSizeCallback;->getSpanSize(Landroidx/recyclerview/widget/GridLayoutManager;Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;I)I

    move-result p1

    return p1
.end method
