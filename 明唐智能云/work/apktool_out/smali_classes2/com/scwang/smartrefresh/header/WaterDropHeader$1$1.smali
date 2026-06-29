.class Lcom/scwang/smartrefresh/header/WaterDropHeader$1$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "WaterDropHeader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scwang/smartrefresh/header/WaterDropHeader$1;->onAnimationEnd(Landroid/animation/Animator;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/scwang/smartrefresh/header/WaterDropHeader$1;


# direct methods
.method constructor <init>(Lcom/scwang/smartrefresh/header/WaterDropHeader$1;)V
    .locals 0

    .line 220
    iput-object p1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader$1$1;->this$1:Lcom/scwang/smartrefresh/header/WaterDropHeader$1;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 222
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader$1$1;->this$1:Lcom/scwang/smartrefresh/header/WaterDropHeader$1;

    iget-object p1, p1, Lcom/scwang/smartrefresh/header/WaterDropHeader$1;->this$0:Lcom/scwang/smartrefresh/header/WaterDropHeader;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/WaterDropHeader;->access$000(Lcom/scwang/smartrefresh/header/WaterDropHeader;)Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;->setVisibility(I)V

    .line 223
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader$1$1;->this$1:Lcom/scwang/smartrefresh/header/WaterDropHeader$1;

    iget-object p1, p1, Lcom/scwang/smartrefresh/header/WaterDropHeader$1;->this$0:Lcom/scwang/smartrefresh/header/WaterDropHeader;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/WaterDropHeader;->access$000(Lcom/scwang/smartrefresh/header/WaterDropHeader;)Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;->setAlpha(F)V

    return-void
.end method
