.class Lcom/mtxny/ibms/BindPhone_ViewBinding$5;
.super Lbutterknife/internal/DebouncingOnClickListener;
.source "BindPhone_ViewBinding.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/BindPhone_ViewBinding;-><init>(Lcom/mtxny/ibms/BindPhone;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/BindPhone_ViewBinding;

.field final synthetic val$target:Lcom/mtxny/ibms/BindPhone;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/BindPhone_ViewBinding;Lcom/mtxny/ibms/BindPhone;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/mtxny/ibms/BindPhone_ViewBinding$5;->this$0:Lcom/mtxny/ibms/BindPhone_ViewBinding;

    iput-object p2, p0, Lcom/mtxny/ibms/BindPhone_ViewBinding$5;->val$target:Lcom/mtxny/ibms/BindPhone;

    invoke-direct {p0}, Lbutterknife/internal/DebouncingOnClickListener;-><init>()V

    return-void
.end method


# virtual methods
.method public doClick(Landroid/view/View;)V
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/mtxny/ibms/BindPhone_ViewBinding$5;->val$target:Lcom/mtxny/ibms/BindPhone;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/BindPhone;->onViewClick(Landroid/view/View;)V

    return-void
.end method
