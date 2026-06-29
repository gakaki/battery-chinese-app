.class Lcom/mtxny/ibms/HomeBottomFragment3_ViewBinding$1;
.super Lbutterknife/internal/DebouncingOnClickListener;
.source "HomeBottomFragment3_ViewBinding.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment3_ViewBinding;-><init>(Lcom/mtxny/ibms/HomeBottomFragment3;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment3_ViewBinding;

.field final synthetic val$target:Lcom/mtxny/ibms/HomeBottomFragment3;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment3_ViewBinding;Lcom/mtxny/ibms/HomeBottomFragment3;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment3_ViewBinding$1;->this$0:Lcom/mtxny/ibms/HomeBottomFragment3_ViewBinding;

    iput-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment3_ViewBinding$1;->val$target:Lcom/mtxny/ibms/HomeBottomFragment3;

    invoke-direct {p0}, Lbutterknife/internal/DebouncingOnClickListener;-><init>()V

    return-void
.end method


# virtual methods
.method public doClick(Landroid/view/View;)V
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment3_ViewBinding$1;->val$target:Lcom/mtxny/ibms/HomeBottomFragment3;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/HomeBottomFragment3;->onClick(Landroid/view/View;)V

    return-void
.end method
