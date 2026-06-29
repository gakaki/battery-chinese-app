.class Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;
.super Ljava/lang/Object;
.source "StoreHouseHeader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/scwang/smartrefresh/header/StoreHouseHeader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AniController"
.end annotation


# instance fields
.field private mCountPerSeg:I

.field private mInterval:I

.field private mRunning:Z

.field private mSegCount:I

.field private mTick:I

.field final synthetic this$0:Lcom/scwang/smartrefresh/header/StoreHouseHeader;


# direct methods
.method private constructor <init>(Lcom/scwang/smartrefresh/header/StoreHouseHeader;)V
    .locals 0

    .line 412
    iput-object p1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->this$0:Lcom/scwang/smartrefresh/header/StoreHouseHeader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 414
    iput p1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->mTick:I

    .line 415
    iput p1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->mCountPerSeg:I

    .line 416
    iput p1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->mSegCount:I

    .line 417
    iput p1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->mInterval:I

    const/4 p1, 0x1

    .line 418
    iput-boolean p1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->mRunning:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/scwang/smartrefresh/header/StoreHouseHeader;Lcom/scwang/smartrefresh/header/StoreHouseHeader$1;)V
    .locals 0

    .line 412
    invoke-direct {p0, p1}, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;-><init>(Lcom/scwang/smartrefresh/header/StoreHouseHeader;)V

    return-void
.end method

.method static synthetic access$100(Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;)V
    .locals 0

    .line 412
    invoke-direct {p0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->start()V

    return-void
.end method

.method static synthetic access$200(Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;)V
    .locals 0

    .line 412
    invoke-direct {p0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->stop()V

    return-void
.end method

.method private start()V
    .locals 3

    const/4 v0, 0x1

    .line 421
    iput-boolean v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->mRunning:Z

    const/4 v1, 0x0

    .line 422
    iput v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->mTick:I

    .line 424
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->this$0:Lcom/scwang/smartrefresh/header/StoreHouseHeader;

    invoke-static {v1}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->access$300(Lcom/scwang/smartrefresh/header/StoreHouseHeader;)I

    move-result v1

    iget-object v2, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->this$0:Lcom/scwang/smartrefresh/header/StoreHouseHeader;

    iget-object v2, v2, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mItemList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    div-int/2addr v1, v2

    iput v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->mInterval:I

    .line 425
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->this$0:Lcom/scwang/smartrefresh/header/StoreHouseHeader;

    invoke-static {v1}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->access$400(Lcom/scwang/smartrefresh/header/StoreHouseHeader;)I

    move-result v1

    iget v2, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->mInterval:I

    div-int/2addr v1, v2

    iput v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->mCountPerSeg:I

    .line 426
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->this$0:Lcom/scwang/smartrefresh/header/StoreHouseHeader;

    iget-object v1, v1, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mItemList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    iget v2, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->mCountPerSeg:I

    div-int/2addr v1, v2

    add-int/2addr v1, v0

    iput v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->mSegCount:I

    .line 427
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->run()V

    return-void
.end method

.method private stop()V
    .locals 1

    const/4 v0, 0x0

    .line 458
    iput-boolean v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->mRunning:Z

    .line 459
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->this$0:Lcom/scwang/smartrefresh/header/StoreHouseHeader;

    invoke-virtual {v0, p0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->removeCallbacks(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 433
    iget v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->mTick:I

    iget v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->mCountPerSeg:I

    rem-int/2addr v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 434
    :goto_0
    iget v3, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->mSegCount:I

    const/4 v4, 0x1

    if-ge v2, v3, :cond_1

    .line 436
    iget v3, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->mCountPerSeg:I

    mul-int v3, v3, v2

    add-int/2addr v3, v0

    .line 437
    iget v5, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->mTick:I

    if-le v3, v5, :cond_0

    goto :goto_1

    .line 441
    :cond_0
    iget-object v5, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->this$0:Lcom/scwang/smartrefresh/header/StoreHouseHeader;

    iget-object v5, v5, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mItemList:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    rem-int/2addr v3, v5

    .line 442
    iget-object v5, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->this$0:Lcom/scwang/smartrefresh/header/StoreHouseHeader;

    iget-object v5, v5, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mItemList:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/scwang/smartrefresh/header/storehouse/StoreHouseBarItem;

    .line 444
    invoke-virtual {v3, v1}, Lcom/scwang/smartrefresh/header/storehouse/StoreHouseBarItem;->setFillAfter(Z)V

    .line 445
    invoke-virtual {v3, v4}, Lcom/scwang/smartrefresh/header/storehouse/StoreHouseBarItem;->setFillEnabled(Z)V

    .line 446
    invoke-virtual {v3, v1}, Lcom/scwang/smartrefresh/header/storehouse/StoreHouseBarItem;->setFillBefore(Z)V

    const-wide/16 v4, 0x190

    .line 447
    invoke-virtual {v3, v4, v5}, Lcom/scwang/smartrefresh/header/storehouse/StoreHouseBarItem;->setDuration(J)V

    const/high16 v4, 0x3f800000    # 1.0f

    const v5, 0x3ecccccd    # 0.4f

    .line 448
    invoke-virtual {v3, v4, v5}, Lcom/scwang/smartrefresh/header/storehouse/StoreHouseBarItem;->start(FF)V

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 451
    :cond_1
    iget v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->mTick:I

    add-int/2addr v0, v4

    iput v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->mTick:I

    .line 452
    iget-boolean v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->mRunning:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->this$0:Lcom/scwang/smartrefresh/header/StoreHouseHeader;

    invoke-static {v0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->access$500(Lcom/scwang/smartrefresh/header/StoreHouseHeader;)Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 453
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->this$0:Lcom/scwang/smartrefresh/header/StoreHouseHeader;

    invoke-static {v0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->access$500(Lcom/scwang/smartrefresh/header/StoreHouseHeader;)Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    move-result-object v0

    invoke-interface {v0}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->getRefreshLayout()Lcom/scwang/smartrefresh/layout/api/RefreshLayout;

    move-result-object v0

    invoke-interface {v0}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->getLayout()Landroid/view/ViewGroup;

    move-result-object v0

    iget v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->mInterval:I

    int-to-long v1, v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/view/ViewGroup;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    return-void
.end method
