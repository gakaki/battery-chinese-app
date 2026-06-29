.class public abstract Lio/dcloud/api/custom/type/draw/UniAdCustomDrawAd;
.super Lio/dcloud/api/custom/type/feed/UniAdCustomNativeAd;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lio/dcloud/api/custom/type/feed/UniAdCustomNativeAd;-><init>()V

    return-void
.end method


# virtual methods
.method public onVideoPlayEnd()V
    .locals 2

    .line 1
    iget-object v0, p0, Lio/dcloud/api/custom/type/feed/UniAdCustomNativeAd;->a:Lio/dcloud/h/c/c/f/b/c/b;

    instance-of v1, v0, Lio/dcloud/h/c/c/f/b/c/b$a;

    if-eqz v1, :cond_0

    .line 2
    check-cast v0, Lio/dcloud/h/c/c/f/b/c/b$a;

    invoke-interface {v0}, Lio/dcloud/h/c/c/f/b/c/b$a;->onVideoPlayEnd()V

    :cond_0
    return-void
.end method

.method public onVideoPlayError()V
    .locals 2

    .line 1
    iget-object v0, p0, Lio/dcloud/api/custom/type/feed/UniAdCustomNativeAd;->a:Lio/dcloud/h/c/c/f/b/c/b;

    instance-of v1, v0, Lio/dcloud/h/c/c/f/b/c/b$a;

    if-eqz v1, :cond_0

    .line 2
    check-cast v0, Lio/dcloud/h/c/c/f/b/c/b$a;

    invoke-interface {v0}, Lio/dcloud/h/c/c/f/b/c/b$a;->d()V

    :cond_0
    return-void
.end method

.method public onVideoPlayPause()V
    .locals 2

    .line 1
    iget-object v0, p0, Lio/dcloud/api/custom/type/feed/UniAdCustomNativeAd;->a:Lio/dcloud/h/c/c/f/b/c/b;

    instance-of v1, v0, Lio/dcloud/h/c/c/f/b/c/b$a;

    if-eqz v1, :cond_0

    .line 2
    check-cast v0, Lio/dcloud/h/c/c/f/b/c/b$a;

    invoke-interface {v0}, Lio/dcloud/h/c/c/f/b/c/b$a;->j()V

    :cond_0
    return-void
.end method

.method public onVideoPlayResume()V
    .locals 2

    .line 1
    iget-object v0, p0, Lio/dcloud/api/custom/type/feed/UniAdCustomNativeAd;->a:Lio/dcloud/h/c/c/f/b/c/b;

    instance-of v1, v0, Lio/dcloud/h/c/c/f/b/c/b$a;

    if-eqz v1, :cond_0

    .line 2
    check-cast v0, Lio/dcloud/h/c/c/f/b/c/b$a;

    invoke-interface {v0}, Lio/dcloud/h/c/c/f/b/c/b$a;->f()V

    :cond_0
    return-void
.end method

.method public onVideoPlayStart()V
    .locals 2

    .line 1
    iget-object v0, p0, Lio/dcloud/api/custom/type/feed/UniAdCustomNativeAd;->a:Lio/dcloud/h/c/c/f/b/c/b;

    instance-of v1, v0, Lio/dcloud/h/c/c/f/b/c/b$a;

    if-eqz v1, :cond_0

    .line 2
    check-cast v0, Lio/dcloud/h/c/c/f/b/c/b$a;

    invoke-interface {v0}, Lio/dcloud/h/c/c/f/b/c/b$a;->l()V

    :cond_0
    return-void
.end method
