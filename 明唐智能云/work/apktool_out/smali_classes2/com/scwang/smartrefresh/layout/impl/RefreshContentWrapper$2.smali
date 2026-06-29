.class Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$2;
.super Ljava/lang/Object;
.source "RefreshContentWrapper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->wrapperViewPager(Landroidx/viewpager/widget/ViewPager;Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field count:I

.field mAdapter:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;

.field final synthetic this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

.field final synthetic val$primaryAdapter:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;

.field final synthetic val$viewPager:Landroidx/viewpager/widget/ViewPager;


# direct methods
.method constructor <init>(Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;Landroidx/viewpager/widget/ViewPager;)V
    .locals 0

    .line 130
    iput-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$2;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iput-object p2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$2;->val$primaryAdapter:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;

    iput-object p3, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$2;->val$viewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 131
    iput p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$2;->count:I

    .line 132
    iget-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$2;->val$primaryAdapter:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;

    iput-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$2;->mAdapter:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 135
    iget v0, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$2;->count:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$2;->count:I

    .line 136
    iget-object v0, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$2;->val$viewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    const/16 v3, 0xa

    if-eqz v0, :cond_2

    .line 138
    instance-of v4, v0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;

    if-eqz v4, :cond_0

    .line 139
    iget-object v4, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$2;->val$primaryAdapter:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;

    if-ne v0, v4, :cond_3

    iget v0, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$2;->count:I

    if-ge v0, v3, :cond_3

    .line 140
    iget-object v0, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$2;->val$viewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0, p0, v1, v2}, Landroidx/viewpager/widget/ViewPager;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    .line 143
    :cond_0
    iget-object v1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$2;->mAdapter:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;

    if-nez v1, :cond_1

    .line 144
    new-instance v1, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;

    iget-object v2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$2;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    invoke-direct {v1, v2, v0}, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;-><init>(Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;Landroidx/viewpager/widget/PagerAdapter;)V

    iput-object v1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$2;->mAdapter:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;

    goto :goto_0

    .line 146
    :cond_1
    invoke-virtual {v1, v0}, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;->wrapper(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 148
    :goto_0
    iget-object v0, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$2;->mAdapter:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;

    iget-object v1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$2;->val$viewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0, v1}, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;->attachViewPager(Landroidx/viewpager/widget/ViewPager;)V

    goto :goto_1

    .line 150
    :cond_2
    iget v0, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$2;->count:I

    if-ge v0, v3, :cond_3

    .line 151
    iget-object v0, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$2;->val$viewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0, p0, v1, v2}, Landroidx/viewpager/widget/ViewPager;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_3
    :goto_1
    return-void
.end method
