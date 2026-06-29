.class Lcom/lxj/easyadapter/CommonAdapter$1;
.super Ljava/lang/Object;
.source "CommonAdapter.java"

# interfaces
.implements Lcom/lxj/easyadapter/ItemViewDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/easyadapter/CommonAdapter;-><init>(ILjava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/lxj/easyadapter/ItemViewDelegate<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/easyadapter/CommonAdapter;

.field final synthetic val$layoutId:I


# direct methods
.method constructor <init>(Lcom/lxj/easyadapter/CommonAdapter;I)V
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/lxj/easyadapter/CommonAdapter$1;->this$0:Lcom/lxj/easyadapter/CommonAdapter;

    iput p2, p0, Lcom/lxj/easyadapter/CommonAdapter$1;->val$layoutId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bind(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lxj/easyadapter/ViewHolder;",
            "TT;I)V"
        }
    .end annotation

    .line 34
    iget-object v0, p0, Lcom/lxj/easyadapter/CommonAdapter$1;->this$0:Lcom/lxj/easyadapter/CommonAdapter;

    invoke-virtual {v0, p1, p2, p3}, Lcom/lxj/easyadapter/CommonAdapter;->bind(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;I)V

    return-void
.end method

.method public getLayoutId()I
    .locals 1

    .line 24
    iget v0, p0, Lcom/lxj/easyadapter/CommonAdapter$1;->val$layoutId:I

    return v0
.end method

.method public isForViewType(Ljava/lang/Object;I)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I)Z"
        }
    .end annotation

    const/4 p1, 0x1

    return p1
.end method
