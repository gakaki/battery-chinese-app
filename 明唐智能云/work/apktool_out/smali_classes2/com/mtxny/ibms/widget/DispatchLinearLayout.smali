.class public Lcom/mtxny/ibms/widget/DispatchLinearLayout;
.super Landroid/widget/LinearLayout;
.source "DispatchLinearLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/widget/DispatchLinearLayout$DispatchTouchListener;
    }
.end annotation


# instance fields
.field private listener:Lcom/mtxny/ibms/widget/DispatchLinearLayout$DispatchTouchListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 27
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public addDispatchTouchListener(Lcom/mtxny/ibms/widget/DispatchLinearLayout$DispatchTouchListener;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lcom/mtxny/ibms/widget/DispatchLinearLayout;->listener:Lcom/mtxny/ibms/widget/DispatchLinearLayout$DispatchTouchListener;

    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/mtxny/ibms/widget/DispatchLinearLayout;->listener:Lcom/mtxny/ibms/widget/DispatchLinearLayout$DispatchTouchListener;

    if-eqz v0, :cond_0

    .line 44
    invoke-interface {v0, p1}, Lcom/mtxny/ibms/widget/DispatchLinearLayout$DispatchTouchListener;->call(Landroid/view/MotionEvent;)V

    .line 46
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
