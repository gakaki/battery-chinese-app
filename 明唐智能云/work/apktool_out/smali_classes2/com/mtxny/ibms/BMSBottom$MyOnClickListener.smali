.class public Lcom/mtxny/ibms/BMSBottom$MyOnClickListener;
.super Ljava/lang/Object;
.source "BMSBottom.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/BMSBottom;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MyOnClickListener"
.end annotation


# instance fields
.field private index:I

.field final synthetic this$0:Lcom/mtxny/ibms/BMSBottom;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/BMSBottom;I)V
    .locals 0

    .line 247
    iput-object p1, p0, Lcom/mtxny/ibms/BMSBottom$MyOnClickListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 245
    iput p1, p0, Lcom/mtxny/ibms/BMSBottom$MyOnClickListener;->index:I

    .line 248
    iput p2, p0, Lcom/mtxny/ibms/BMSBottom$MyOnClickListener;->index:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 253
    iget-object p1, p0, Lcom/mtxny/ibms/BMSBottom$MyOnClickListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {p1}, Lcom/mtxny/ibms/BMSBottom;->access$000(Lcom/mtxny/ibms/BMSBottom;)Landroidx/viewpager/widget/ViewPager;

    move-result-object p1

    iget v0, p0, Lcom/mtxny/ibms/BMSBottom$MyOnClickListener;->index:I

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    return-void
.end method
