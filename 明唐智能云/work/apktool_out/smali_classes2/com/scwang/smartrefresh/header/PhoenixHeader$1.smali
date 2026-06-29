.class Lcom/scwang/smartrefresh/header/PhoenixHeader$1;
.super Landroid/view/animation/Animation;
.source "PhoenixHeader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scwang/smartrefresh/header/PhoenixHeader;->setupAnimation()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/scwang/smartrefresh/header/PhoenixHeader;


# direct methods
.method constructor <init>(Lcom/scwang/smartrefresh/header/PhoenixHeader;)V
    .locals 0

    .line 165
    iput-object p1, p0, Lcom/scwang/smartrefresh/header/PhoenixHeader$1;->this$0:Lcom/scwang/smartrefresh/header/PhoenixHeader;

    invoke-direct {p0}, Landroid/view/animation/Animation;-><init>()V

    return-void
.end method


# virtual methods
.method public applyTransformation(FLandroid/view/animation/Transformation;)V
    .locals 0

    .line 168
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/PhoenixHeader$1;->this$0:Lcom/scwang/smartrefresh/header/PhoenixHeader;

    invoke-static {p2, p1}, Lcom/scwang/smartrefresh/header/PhoenixHeader;->access$002(Lcom/scwang/smartrefresh/header/PhoenixHeader;F)F

    .line 169
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/PhoenixHeader$1;->this$0:Lcom/scwang/smartrefresh/header/PhoenixHeader;

    invoke-virtual {p1}, Lcom/scwang/smartrefresh/header/PhoenixHeader;->invalidate()V

    return-void
.end method
