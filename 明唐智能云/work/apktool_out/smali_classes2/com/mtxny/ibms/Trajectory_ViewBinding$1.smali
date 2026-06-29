.class Lcom/mtxny/ibms/Trajectory_ViewBinding$1;
.super Lbutterknife/internal/DebouncingOnClickListener;
.source "Trajectory_ViewBinding.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Trajectory_ViewBinding;-><init>(Lcom/mtxny/ibms/Trajectory;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/Trajectory_ViewBinding;

.field final synthetic val$target:Lcom/mtxny/ibms/Trajectory;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Trajectory_ViewBinding;Lcom/mtxny/ibms/Trajectory;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/mtxny/ibms/Trajectory_ViewBinding$1;->this$0:Lcom/mtxny/ibms/Trajectory_ViewBinding;

    iput-object p2, p0, Lcom/mtxny/ibms/Trajectory_ViewBinding$1;->val$target:Lcom/mtxny/ibms/Trajectory;

    invoke-direct {p0}, Lbutterknife/internal/DebouncingOnClickListener;-><init>()V

    return-void
.end method


# virtual methods
.method public doClick(Landroid/view/View;)V
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory_ViewBinding$1;->val$target:Lcom/mtxny/ibms/Trajectory;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/Trajectory;->onPlayClick(Landroid/view/View;)V

    return-void
.end method
