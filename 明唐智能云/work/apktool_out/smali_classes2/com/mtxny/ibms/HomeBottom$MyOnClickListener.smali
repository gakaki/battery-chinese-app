.class public Lcom/mtxny/ibms/HomeBottom$MyOnClickListener;
.super Ljava/lang/Object;
.source "HomeBottom.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/HomeBottom;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MyOnClickListener"
.end annotation


# instance fields
.field private index:I

.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottom;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/HomeBottom;I)V
    .locals 0

    .line 262
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottom$MyOnClickListener;->this$0:Lcom/mtxny/ibms/HomeBottom;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 260
    iput p1, p0, Lcom/mtxny/ibms/HomeBottom$MyOnClickListener;->index:I

    .line 263
    iput p2, p0, Lcom/mtxny/ibms/HomeBottom$MyOnClickListener;->index:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 268
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottom$MyOnClickListener;->this$0:Lcom/mtxny/ibms/HomeBottom;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottom;->mViewPager:Lcom/mtxny/ibms/widget/NoSlidingViewPager;

    iget v0, p0, Lcom/mtxny/ibms/HomeBottom$MyOnClickListener;->index:I

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/widget/NoSlidingViewPager;->setCurrentItem(I)V

    return-void
.end method
