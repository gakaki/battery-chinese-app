.class Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginItemDecoration;
.super Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
.source "UniVerifyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/feature/igetui/UniVerifyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ThirdPartyLoginItemDecoration"
.end annotation


# instance fields
.field private final mItemMargin:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 806
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V

    .line 807
    iput p1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginItemDecoration;->mItemMargin:I

    return-void
.end method


# virtual methods
.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
    .locals 0

    .line 812
    iget p2, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginItemDecoration;->mItemMargin:I

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3, p3, p3}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method
