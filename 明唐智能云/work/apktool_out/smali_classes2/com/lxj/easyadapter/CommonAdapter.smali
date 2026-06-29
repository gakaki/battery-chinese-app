.class public abstract Lcom/lxj/easyadapter/CommonAdapter;
.super Lcom/lxj/easyadapter/MultiItemTypeAdapter;
.source "CommonAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/lxj/easyadapter/MultiItemTypeAdapter<",
        "TT;>;"
    }
.end annotation


# instance fields
.field protected mLayoutId:I


# direct methods
.method public constructor <init>(ILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    .line 17
    invoke-direct {p0, p2}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;-><init>(Ljava/util/List;)V

    .line 18
    iput p1, p0, Lcom/lxj/easyadapter/CommonAdapter;->mLayoutId:I

    .line 19
    iput-object p2, p0, Lcom/lxj/easyadapter/CommonAdapter;->mDatas:Ljava/util/List;

    .line 21
    new-instance p2, Lcom/lxj/easyadapter/CommonAdapter$1;

    invoke-direct {p2, p0, p1}, Lcom/lxj/easyadapter/CommonAdapter$1;-><init>(Lcom/lxj/easyadapter/CommonAdapter;I)V

    invoke-virtual {p0, p2}, Lcom/lxj/easyadapter/CommonAdapter;->addItemViewDelegate(Lcom/lxj/easyadapter/ItemViewDelegate;)Lcom/lxj/easyadapter/MultiItemTypeAdapter;

    return-void
.end method


# virtual methods
.method protected abstract bind(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;I)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lxj/easyadapter/ViewHolder;",
            "TT;I)V"
        }
    .end annotation
.end method
