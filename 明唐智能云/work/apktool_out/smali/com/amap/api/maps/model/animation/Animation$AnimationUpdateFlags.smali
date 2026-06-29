.class public Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;
.super Lcom/amap/api/maps/model/BaseOptions$BaseUpdateFlags;
.source "Animation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/maps/model/animation/Animation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "AnimationUpdateFlags"
.end annotation


# instance fields
.field protected durationUpdate:Z

.field protected fillModeUpdate:Z

.field protected interpolatorUpdate:Z

.field protected mFillAfterUpdate:Z

.field protected mFillBeforeUpdate:Z

.field protected mFillEnabledUpdate:Z

.field protected mListenerUpdate:Z

.field protected mRepeatCountUpdate:Z

.field protected mRepeatModeUpdate:Z


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 350
    invoke-direct {p0}, Lcom/amap/api/maps/model/BaseOptions$BaseUpdateFlags;-><init>()V

    const/4 v0, 0x0

    .line 351
    iput-boolean v0, p0, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->mListenerUpdate:Z

    .line 352
    iput-boolean v0, p0, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->durationUpdate:Z

    .line 353
    iput-boolean v0, p0, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->interpolatorUpdate:Z

    .line 354
    iput-boolean v0, p0, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->fillModeUpdate:Z

    .line 355
    iput-boolean v0, p0, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->mFillEnabledUpdate:Z

    .line 356
    iput-boolean v0, p0, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->mFillAfterUpdate:Z

    .line 357
    iput-boolean v0, p0, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->mFillBeforeUpdate:Z

    .line 358
    iput-boolean v0, p0, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->mRepeatCountUpdate:Z

    .line 359
    iput-boolean v0, p0, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->mRepeatModeUpdate:Z

    return-void
.end method


# virtual methods
.method public reset()V
    .locals 1

    .line 363
    invoke-super {p0}, Lcom/amap/api/maps/model/BaseOptions$BaseUpdateFlags;->reset()V

    const/4 v0, 0x0

    .line 364
    iput-boolean v0, p0, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->mListenerUpdate:Z

    .line 365
    iput-boolean v0, p0, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->durationUpdate:Z

    .line 366
    iput-boolean v0, p0, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->interpolatorUpdate:Z

    .line 367
    iput-boolean v0, p0, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->fillModeUpdate:Z

    .line 368
    iput-boolean v0, p0, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->mFillEnabledUpdate:Z

    .line 369
    iput-boolean v0, p0, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->mFillAfterUpdate:Z

    .line 370
    iput-boolean v0, p0, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->mFillBeforeUpdate:Z

    .line 371
    iput-boolean v0, p0, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->mRepeatCountUpdate:Z

    .line 372
    iput-boolean v0, p0, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->mRepeatModeUpdate:Z

    return-void
.end method
