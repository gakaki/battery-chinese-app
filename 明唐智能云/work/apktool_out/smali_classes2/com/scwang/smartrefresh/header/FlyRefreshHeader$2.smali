.class Lcom/scwang/smartrefresh/header/FlyRefreshHeader$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "FlyRefreshHeader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->finishRefresh(Landroid/animation/AnimatorListenerAdapter;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/scwang/smartrefresh/header/FlyRefreshHeader;


# direct methods
.method constructor <init>(Lcom/scwang/smartrefresh/header/FlyRefreshHeader;)V
    .locals 0

    .line 236
    iput-object p1, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader$2;->this$0:Lcom/scwang/smartrefresh/header/FlyRefreshHeader;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 239
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader$2;->this$0:Lcom/scwang/smartrefresh/header/FlyRefreshHeader;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->access$000(Lcom/scwang/smartrefresh/header/FlyRefreshHeader;)Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 240
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader$2;->this$0:Lcom/scwang/smartrefresh/header/FlyRefreshHeader;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->access$000(Lcom/scwang/smartrefresh/header/FlyRefreshHeader;)Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    move-result-object p1

    const/high16 v0, 0x43340000    # 180.0f

    invoke-virtual {p1, v0}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->setRotationY(F)V

    :cond_0
    return-void
.end method
