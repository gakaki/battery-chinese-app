.class Lcom/scwang/smartrefresh/header/WaterDropHeader$2;
.super Ljava/lang/Object;
.source "WaterDropHeader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scwang/smartrefresh/header/WaterDropHeader;->onStartAnimator(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/scwang/smartrefresh/header/WaterDropHeader;

.field final synthetic val$layout:Lcom/scwang/smartrefresh/layout/api/RefreshLayout;


# direct methods
.method constructor <init>(Lcom/scwang/smartrefresh/header/WaterDropHeader;Lcom/scwang/smartrefresh/layout/api/RefreshLayout;)V
    .locals 0

    .line 229
    iput-object p1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader$2;->this$0:Lcom/scwang/smartrefresh/header/WaterDropHeader;

    iput-object p2, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader$2;->val$layout:Lcom/scwang/smartrefresh/layout/api/RefreshLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 232
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader$2;->this$0:Lcom/scwang/smartrefresh/header/WaterDropHeader;

    invoke-static {v0}, Lcom/scwang/smartrefresh/header/WaterDropHeader;->access$100(Lcom/scwang/smartrefresh/header/WaterDropHeader;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1e

    rem-int/lit16 v1, v1, 0x168

    invoke-static {v0, v1}, Lcom/scwang/smartrefresh/header/WaterDropHeader;->access$102(Lcom/scwang/smartrefresh/header/WaterDropHeader;I)I

    .line 233
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader$2;->this$0:Lcom/scwang/smartrefresh/header/WaterDropHeader;

    invoke-virtual {v0}, Lcom/scwang/smartrefresh/header/WaterDropHeader;->invalidate()V

    .line 234
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader$2;->this$0:Lcom/scwang/smartrefresh/header/WaterDropHeader;

    invoke-static {v0}, Lcom/scwang/smartrefresh/header/WaterDropHeader;->access$200(Lcom/scwang/smartrefresh/header/WaterDropHeader;)Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    move-result-object v0

    sget-object v1, Lcom/scwang/smartrefresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    if-ne v0, v1, :cond_0

    .line 235
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader$2;->val$layout:Lcom/scwang/smartrefresh/layout/api/RefreshLayout;

    invoke-interface {v0}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->getLayout()Landroid/view/ViewGroup;

    move-result-object v0

    const-wide/16 v1, 0x64

    invoke-virtual {v0, p0, v1, v2}, Landroid/view/ViewGroup;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method
