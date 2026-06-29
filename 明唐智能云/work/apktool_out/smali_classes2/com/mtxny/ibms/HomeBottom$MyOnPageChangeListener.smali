.class public Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;
.super Ljava/lang/Object;
.source "HomeBottom.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/HomeBottom;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MyOnPageChangeListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottom;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/HomeBottom;)V
    .locals 0

    .line 278
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/HomeBottom;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private setfragment1()V
    .locals 3

    .line 309
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/HomeBottom;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottom;->access$300(Lcom/mtxny/ibms/HomeBottom;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/HomeBottom;

    invoke-virtual {v1}, Lcom/mtxny/ibms/HomeBottom;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060069

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 310
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/HomeBottom;

    iget-object v0, v0, Lcom/mtxny/ibms/HomeBottom;->ivBottom1:Landroid/widget/ImageView;

    const v1, 0x7f080118

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method private setfragment2()V
    .locals 3

    .line 314
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/HomeBottom;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottom;->access$400(Lcom/mtxny/ibms/HomeBottom;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/HomeBottom;

    invoke-virtual {v1}, Lcom/mtxny/ibms/HomeBottom;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060069

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 315
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/HomeBottom;

    iget-object v0, v0, Lcom/mtxny/ibms/HomeBottom;->ivBottom2:Landroid/widget/ImageView;

    const v1, 0x7f080116

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method private setfragment3()V
    .locals 3

    .line 319
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/HomeBottom;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottom;->access$500(Lcom/mtxny/ibms/HomeBottom;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/HomeBottom;

    invoke-virtual {v1}, Lcom/mtxny/ibms/HomeBottom;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060069

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 320
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/HomeBottom;

    iget-object v0, v0, Lcom/mtxny/ibms/HomeBottom;->ivBottom3:Landroid/widget/ImageView;

    const v1, 0x7f08011e

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method private setfragment4()V
    .locals 3

    .line 324
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/HomeBottom;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottom;->access$600(Lcom/mtxny/ibms/HomeBottom;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/HomeBottom;

    invoke-virtual {v1}, Lcom/mtxny/ibms/HomeBottom;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060069

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 325
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/HomeBottom;

    iget-object v0, v0, Lcom/mtxny/ibms/HomeBottom;->ivBottom4:Landroid/widget/ImageView;

    const v1, 0x7f08011c

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method private setfragment5()V
    .locals 3

    .line 329
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/HomeBottom;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottom;->access$700(Lcom/mtxny/ibms/HomeBottom;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/HomeBottom;

    invoke-virtual {v1}, Lcom/mtxny/ibms/HomeBottom;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060069

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 330
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/HomeBottom;

    iget-object v0, v0, Lcom/mtxny/ibms/HomeBottom;->ivBottom5:Landroid/widget/ImageView;

    const v1, 0x7f08011a

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 0

    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 0

    return-void
.end method

.method public onPageSelected(I)V
    .locals 1

    .line 281
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/HomeBottom;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottom;->access$000(Lcom/mtxny/ibms/HomeBottom;)V

    .line 282
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/HomeBottom;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottom;->access$100(Lcom/mtxny/ibms/HomeBottom;)V

    if-eqz p1, :cond_4

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 302
    :cond_0
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;->setfragment5()V

    goto :goto_0

    .line 298
    :cond_1
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;->setfragment4()V

    goto :goto_0

    .line 294
    :cond_2
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;->setfragment3()V

    goto :goto_0

    .line 290
    :cond_3
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;->setfragment2()V

    goto :goto_0

    .line 286
    :cond_4
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;->setfragment1()V

    .line 305
    :goto_0
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/HomeBottom;

    invoke-static {v0, p1}, Lcom/mtxny/ibms/HomeBottom;->access$202(Lcom/mtxny/ibms/HomeBottom;I)I

    return-void
.end method
