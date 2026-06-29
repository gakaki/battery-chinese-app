.class public Lcom/mtxny/ibms/ListBottomFragment$TopSmoothScroller;
.super Landroidx/recyclerview/widget/LinearSmoothScroller;
.source "ListBottomFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/ListBottomFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "TopSmoothScroller"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/ListBottomFragment;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/ListBottomFragment;Landroid/content/Context;)V
    .locals 0

    .line 393
    iput-object p1, p0, Lcom/mtxny/ibms/ListBottomFragment$TopSmoothScroller;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    .line 394
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/LinearSmoothScroller;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected getHorizontalSnapPreference()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method protected getVerticalSnapPreference()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method
