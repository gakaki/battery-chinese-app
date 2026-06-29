.class public interface abstract Lcom/scwang/smartrefresh/layout/listener/OnMultiPurposeListener;
.super Ljava/lang/Object;
.source "OnMultiPurposeListener.java"

# interfaces
.implements Lcom/scwang/smartrefresh/layout/listener/OnRefreshLoadmoreListener;
.implements Lcom/scwang/smartrefresh/layout/listener/OnStateChangedListener;


# virtual methods
.method public abstract onFooterFinish(Lcom/scwang/smartrefresh/layout/api/RefreshFooter;Z)V
.end method

.method public abstract onFooterPulling(Lcom/scwang/smartrefresh/layout/api/RefreshFooter;FIII)V
.end method

.method public abstract onFooterReleasing(Lcom/scwang/smartrefresh/layout/api/RefreshFooter;FIII)V
.end method

.method public abstract onFooterStartAnimator(Lcom/scwang/smartrefresh/layout/api/RefreshFooter;II)V
.end method

.method public abstract onHeaderFinish(Lcom/scwang/smartrefresh/layout/api/RefreshHeader;Z)V
.end method

.method public abstract onHeaderPulling(Lcom/scwang/smartrefresh/layout/api/RefreshHeader;FIII)V
.end method

.method public abstract onHeaderReleasing(Lcom/scwang/smartrefresh/layout/api/RefreshHeader;FIII)V
.end method

.method public abstract onHeaderStartAnimator(Lcom/scwang/smartrefresh/layout/api/RefreshHeader;II)V
.end method
