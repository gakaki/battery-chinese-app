.class public abstract Lcom/amap/api/maps/model/animation/Animation;
.super Ljava/lang/Object;
.source "Animation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/maps/model/animation/Animation$a;,
        Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;,
        Lcom/amap/api/maps/model/animation/Animation$AnimationListener;
    }
.end annotation


# static fields
.field public static final FILL_MODE_BACKWARDS:I = 0x1

.field public static final FILL_MODE_FORWARDS:I = 0x0

.field public static final INFINITE:I = -0x1

.field public static final RESTART:I = 0x1

.field public static final REVERSE:I = 0x2


# instance fields
.field protected animationType:Ljava/lang/String;

.field private duration:J

.field private fillMode:I

.field public glAnimation:Lcom/autonavi/amap/mapcore/animation/GLAnimation;

.field private interpolator:Landroid/view/animation/Interpolator;

.field private mFillAfter:Z

.field private mFillBefore:Z

.field private mFillEnabled:Z

.field private mListener:Lcom/amap/api/maps/model/animation/Animation$AnimationListener;

.field private mRepeatCount:I

.field private mRepeatMode:I

.field private updateFlags:Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 57
    iput v0, p0, Lcom/amap/api/maps/model/animation/Animation;->fillMode:I

    const-wide/16 v1, 0x1f4

    .line 63
    iput-wide v1, p0, Lcom/amap/api/maps/model/animation/Animation;->duration:J

    const/4 v1, 0x0

    .line 69
    iput-object v1, p0, Lcom/amap/api/maps/model/animation/Animation;->interpolator:Landroid/view/animation/Interpolator;

    const-string v2, "typeAnimtionBase"

    .line 75
    iput-object v2, p0, Lcom/amap/api/maps/model/animation/Animation;->animationType:Ljava/lang/String;

    const/4 v2, 0x1

    .line 81
    iput-boolean v2, p0, Lcom/amap/api/maps/model/animation/Animation;->mFillBefore:Z

    .line 87
    iput-boolean v0, p0, Lcom/amap/api/maps/model/animation/Animation;->mFillAfter:Z

    .line 93
    iput-boolean v0, p0, Lcom/amap/api/maps/model/animation/Animation;->mFillEnabled:Z

    .line 99
    iput v0, p0, Lcom/amap/api/maps/model/animation/Animation;->mRepeatCount:I

    .line 105
    iput v2, p0, Lcom/amap/api/maps/model/animation/Animation;->mRepeatMode:I

    .line 117
    iput-object v1, p0, Lcom/amap/api/maps/model/animation/Animation;->glAnimation:Lcom/autonavi/amap/mapcore/animation/GLAnimation;

    .line 326
    new-instance v0, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;

    invoke-direct {v0}, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;-><init>()V

    iput-object v0, p0, Lcom/amap/api/maps/model/animation/Animation;->updateFlags:Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;

    .line 124
    new-instance v0, Lcom/autonavi/amap/mapcore/animation/GLAnimation;

    invoke-direct {v0}, Lcom/autonavi/amap/mapcore/animation/GLAnimation;-><init>()V

    iput-object v0, p0, Lcom/amap/api/maps/model/animation/Animation;->glAnimation:Lcom/autonavi/amap/mapcore/animation/GLAnimation;

    .line 125
    invoke-virtual {p0}, Lcom/amap/api/maps/model/animation/Animation;->getAnimationType()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/maps/model/animation/Animation;->animationType:Ljava/lang/String;

    return-void
.end method

.method private a(Z)V
    .locals 1

    .line 215
    iput-boolean p1, p0, Lcom/amap/api/maps/model/animation/Animation;->mFillEnabled:Z

    .line 216
    iget-object v0, p0, Lcom/amap/api/maps/model/animation/Animation;->glAnimation:Lcom/autonavi/amap/mapcore/animation/GLAnimation;

    if-eqz v0, :cond_0

    .line 217
    invoke-virtual {v0, p1}, Lcom/autonavi/amap/mapcore/animation/GLAnimation;->setFillEnabled(Z)V

    .line 219
    :cond_0
    iget-object p1, p0, Lcom/amap/api/maps/model/animation/Animation;->updateFlags:Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->mFillEnabledUpdate:Z

    return-void
.end method

.method private b(Z)V
    .locals 1

    .line 230
    iput-boolean p1, p0, Lcom/amap/api/maps/model/animation/Animation;->mFillAfter:Z

    .line 231
    iget-object v0, p0, Lcom/amap/api/maps/model/animation/Animation;->glAnimation:Lcom/autonavi/amap/mapcore/animation/GLAnimation;

    if-eqz v0, :cond_0

    .line 232
    invoke-virtual {v0, p1}, Lcom/autonavi/amap/mapcore/animation/GLAnimation;->setFillAfter(Z)V

    .line 234
    :cond_0
    iget-object p1, p0, Lcom/amap/api/maps/model/animation/Animation;->updateFlags:Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->mFillAfterUpdate:Z

    return-void
.end method

.method private c(Z)V
    .locals 1

    .line 244
    iput-boolean p1, p0, Lcom/amap/api/maps/model/animation/Animation;->mFillBefore:Z

    .line 245
    iget-object v0, p0, Lcom/amap/api/maps/model/animation/Animation;->glAnimation:Lcom/autonavi/amap/mapcore/animation/GLAnimation;

    if-eqz v0, :cond_0

    .line 246
    invoke-virtual {v0, p1}, Lcom/autonavi/amap/mapcore/animation/GLAnimation;->setFillBefore(Z)V

    .line 248
    :cond_0
    iget-object p1, p0, Lcom/amap/api/maps/model/animation/Animation;->updateFlags:Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->mFillBeforeUpdate:Z

    return-void
.end method


# virtual methods
.method protected abstract getAnimationType()Ljava/lang/String;
.end method

.method public getFillMode()I
    .locals 1

    .line 202
    iget v0, p0, Lcom/amap/api/maps/model/animation/Animation;->fillMode:I

    return v0
.end method

.method public getRepeatCount()I
    .locals 1

    .line 299
    iget-object v0, p0, Lcom/amap/api/maps/model/animation/Animation;->glAnimation:Lcom/autonavi/amap/mapcore/animation/GLAnimation;

    if-eqz v0, :cond_0

    .line 300
    invoke-virtual {v0}, Lcom/autonavi/amap/mapcore/animation/GLAnimation;->getRepeatCount()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getRepeatMode()I
    .locals 1

    .line 285
    iget-object v0, p0, Lcom/amap/api/maps/model/animation/Animation;->glAnimation:Lcom/autonavi/amap/mapcore/animation/GLAnimation;

    if-eqz v0, :cond_0

    .line 286
    invoke-virtual {v0}, Lcom/autonavi/amap/mapcore/animation/GLAnimation;->getRepeatMode()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public getUpdateFlags()Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;
    .locals 1

    .line 342
    iget-object v0, p0, Lcom/amap/api/maps/model/animation/Animation;->updateFlags:Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;

    return-object v0
.end method

.method public resetUpdateFlags()V
    .locals 1

    .line 333
    iget-object v0, p0, Lcom/amap/api/maps/model/animation/Animation;->updateFlags:Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->reset()V

    return-void
.end method

.method public setAnimationListener(Lcom/amap/api/maps/model/animation/Animation$AnimationListener;)V
    .locals 2

    .line 139
    new-instance v0, Lcom/amap/api/maps/model/animation/Animation$a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/amap/api/maps/model/animation/Animation$a;-><init>(Lcom/amap/api/maps/model/animation/Animation;Lcom/amap/api/maps/model/animation/Animation$AnimationListener;B)V

    iput-object v0, p0, Lcom/amap/api/maps/model/animation/Animation;->mListener:Lcom/amap/api/maps/model/animation/Animation$AnimationListener;

    .line 140
    iget-object v0, p0, Lcom/amap/api/maps/model/animation/Animation;->glAnimation:Lcom/autonavi/amap/mapcore/animation/GLAnimation;

    invoke-virtual {v0, p1}, Lcom/autonavi/amap/mapcore/animation/GLAnimation;->setAnimationListener(Lcom/amap/api/maps/model/animation/Animation$AnimationListener;)V

    .line 141
    iget-object p1, p0, Lcom/amap/api/maps/model/animation/Animation;->updateFlags:Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->mListenerUpdate:Z

    return-void
.end method

.method public setDuration(J)V
    .locals 1

    .line 150
    iput-wide p1, p0, Lcom/amap/api/maps/model/animation/Animation;->duration:J

    .line 151
    iget-object v0, p0, Lcom/amap/api/maps/model/animation/Animation;->glAnimation:Lcom/autonavi/amap/mapcore/animation/GLAnimation;

    if-eqz v0, :cond_0

    .line 152
    invoke-virtual {v0, p1, p2}, Lcom/autonavi/amap/mapcore/animation/GLAnimation;->setDuration(J)V

    .line 154
    :cond_0
    iget-object p1, p0, Lcom/amap/api/maps/model/animation/Animation;->updateFlags:Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->durationUpdate:Z

    return-void
.end method

.method public setFillMode(I)V
    .locals 2

    .line 178
    iput p1, p0, Lcom/amap/api/maps/model/animation/Animation;->fillMode:I

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_0

    .line 181
    invoke-direct {p0, v1}, Lcom/amap/api/maps/model/animation/Animation;->b(Z)V

    .line 183
    invoke-direct {p0, v0}, Lcom/amap/api/maps/model/animation/Animation;->c(Z)V

    .line 184
    invoke-direct {p0, v0}, Lcom/amap/api/maps/model/animation/Animation;->a(Z)V

    goto :goto_0

    .line 187
    :cond_0
    invoke-direct {p0, v0}, Lcom/amap/api/maps/model/animation/Animation;->b(Z)V

    .line 189
    invoke-direct {p0, v1}, Lcom/amap/api/maps/model/animation/Animation;->a(Z)V

    .line 190
    invoke-direct {p0, v1}, Lcom/amap/api/maps/model/animation/Animation;->c(Z)V

    .line 192
    :goto_0
    iget-object p1, p0, Lcom/amap/api/maps/model/animation/Animation;->updateFlags:Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;

    iput-boolean v1, p1, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->fillModeUpdate:Z

    return-void
.end method

.method public setInterpolator(Landroid/view/animation/Interpolator;)V
    .locals 1

    .line 164
    iput-object p1, p0, Lcom/amap/api/maps/model/animation/Animation;->interpolator:Landroid/view/animation/Interpolator;

    .line 165
    iget-object v0, p0, Lcom/amap/api/maps/model/animation/Animation;->glAnimation:Lcom/autonavi/amap/mapcore/animation/GLAnimation;

    if-eqz v0, :cond_0

    .line 166
    invoke-virtual {v0, p1}, Lcom/autonavi/amap/mapcore/animation/GLAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 168
    :cond_0
    iget-object p1, p0, Lcom/amap/api/maps/model/animation/Animation;->updateFlags:Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->interpolatorUpdate:Z

    return-void
.end method

.method public setRepeatCount(I)V
    .locals 1

    .line 258
    iput p1, p0, Lcom/amap/api/maps/model/animation/Animation;->mRepeatCount:I

    .line 259
    iget-object v0, p0, Lcom/amap/api/maps/model/animation/Animation;->glAnimation:Lcom/autonavi/amap/mapcore/animation/GLAnimation;

    if-eqz v0, :cond_0

    .line 260
    invoke-virtual {v0, p1}, Lcom/autonavi/amap/mapcore/animation/GLAnimation;->setRepeatCount(I)V

    .line 262
    :cond_0
    iget-object p1, p0, Lcom/amap/api/maps/model/animation/Animation;->updateFlags:Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->mRepeatCountUpdate:Z

    return-void
.end method

.method public setRepeatMode(I)V
    .locals 1

    .line 271
    iput p1, p0, Lcom/amap/api/maps/model/animation/Animation;->mRepeatMode:I

    .line 272
    iget-object v0, p0, Lcom/amap/api/maps/model/animation/Animation;->glAnimation:Lcom/autonavi/amap/mapcore/animation/GLAnimation;

    if-eqz v0, :cond_0

    .line 273
    invoke-virtual {v0, p1}, Lcom/autonavi/amap/mapcore/animation/GLAnimation;->setRepeatMode(I)V

    .line 275
    :cond_0
    iget-object p1, p0, Lcom/amap/api/maps/model/animation/Animation;->updateFlags:Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/amap/api/maps/model/animation/Animation$AnimationUpdateFlags;->mRepeatModeUpdate:Z

    return-void
.end method
