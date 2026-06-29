.class Lcom/mtxny/ibms/ListSearchActivity_ViewBinding$2;
.super Lbutterknife/internal/DebouncingOnClickListener;
.source "ListSearchActivity_ViewBinding.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/ListSearchActivity_ViewBinding;-><init>(Lcom/mtxny/ibms/ListSearchActivity;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/ListSearchActivity_ViewBinding;

.field final synthetic val$target:Lcom/mtxny/ibms/ListSearchActivity;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/ListSearchActivity_ViewBinding;Lcom/mtxny/ibms/ListSearchActivity;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity_ViewBinding$2;->this$0:Lcom/mtxny/ibms/ListSearchActivity_ViewBinding;

    iput-object p2, p0, Lcom/mtxny/ibms/ListSearchActivity_ViewBinding$2;->val$target:Lcom/mtxny/ibms/ListSearchActivity;

    invoke-direct {p0}, Lbutterknife/internal/DebouncingOnClickListener;-><init>()V

    return-void
.end method


# virtual methods
.method public doClick(Landroid/view/View;)V
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity_ViewBinding$2;->val$target:Lcom/mtxny/ibms/ListSearchActivity;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/ListSearchActivity;->onClick(Landroid/view/View;)V

    return-void
.end method
