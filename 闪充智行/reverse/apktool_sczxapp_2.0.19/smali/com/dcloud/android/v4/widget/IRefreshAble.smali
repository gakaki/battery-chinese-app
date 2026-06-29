.class public interface abstract Lcom/dcloud/android/v4/widget/IRefreshAble;
.super Ljava/lang/Object;
.source "r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/dcloud/android/v4/widget/IRefreshAble$OnRefreshListener;
    }
.end annotation


# virtual methods
.method public abstract beginRefresh()V
.end method

.method public abstract endRefresh()V
.end method

.method public abstract hasRefreshOperator()Z
.end method

.method public abstract isRefreshEnable()Z
.end method

.method public abstract isRefreshing()Z
.end method

.method public abstract onInit(Landroid/view/ViewGroup;Landroid/view/View;Lcom/dcloud/android/v4/widget/IRefreshAble$OnRefreshListener;)V
.end method

.method public abstract onResize(IIF)V
.end method

.method public abstract onSelfDraw(Landroid/graphics/Canvas;)V
.end method

.method public abstract onSelfTouchEvent(Landroid/view/MotionEvent;)Z
.end method

.method public abstract parseData(Lorg/json/JSONObject;IIF)V
.end method

.method public abstract setRefreshEnable(Z)V
.end method
