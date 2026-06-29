.class public Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;
.super Ljava/lang/Object;
.source "BMSBottom.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/BMSBottom;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MyOnPageChangeListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/BMSBottom;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/BMSBottom;)V
    .locals 0

    .line 263
    iput-object p1, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private setfragment1()V
    .locals 2

    .line 339
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v0}, Lcom/mtxny/ibms/BMSBottom;->access$800(Lcom/mtxny/ibms/BMSBottom;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 340
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v0}, Lcom/mtxny/ibms/BMSBottom;->access$800(Lcom/mtxny/ibms/BMSBottom;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "#FF333333"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 341
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    const v1, 0x7f0902ae

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/BMSBottom;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    .line 342
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private setfragment2()V
    .locals 2

    .line 349
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v0}, Lcom/mtxny/ibms/BMSBottom;->access$900(Lcom/mtxny/ibms/BMSBottom;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 350
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v0}, Lcom/mtxny/ibms/BMSBottom;->access$900(Lcom/mtxny/ibms/BMSBottom;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "#FF333333"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 351
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    const v1, 0x7f0902af

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/BMSBottom;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    .line 352
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private setfragment3()V
    .locals 2

    .line 356
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v0}, Lcom/mtxny/ibms/BMSBottom;->access$1000(Lcom/mtxny/ibms/BMSBottom;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 357
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v0}, Lcom/mtxny/ibms/BMSBottom;->access$1000(Lcom/mtxny/ibms/BMSBottom;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "#FF333333"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 358
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    const v1, 0x7f0902b0

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/BMSBottom;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    .line 359
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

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
    .locals 5

    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_4

    if-eq p1, v1, :cond_2

    if-eq p1, v0, :cond_0

    goto/16 :goto_0

    .line 313
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v0}, Lcom/mtxny/ibms/BMSBottom;->access$100(Lcom/mtxny/ibms/BMSBottom;)I

    move-result v0

    if-nez v0, :cond_1

    .line 314
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    iget-object v3, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v3}, Lcom/mtxny/ibms/BMSBottom;->access$600(Lcom/mtxny/ibms/BMSBottom;)I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v4}, Lcom/mtxny/ibms/BMSBottom;->access$500(Lcom/mtxny/ibms/BMSBottom;)I

    move-result v4

    int-to-float v4, v4

    invoke-direct {v0, v3, v4, v2, v2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 315
    iget-object v2, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v2}, Lcom/mtxny/ibms/BMSBottom;->access$300(Lcom/mtxny/ibms/BMSBottom;)V

    .line 316
    iget-object v2, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v2}, Lcom/mtxny/ibms/BMSBottom;->access$400(Lcom/mtxny/ibms/BMSBottom;)V

    .line 317
    invoke-direct {p0}, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->setfragment3()V

    goto/16 :goto_1

    .line 318
    :cond_1
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v0}, Lcom/mtxny/ibms/BMSBottom;->access$100(Lcom/mtxny/ibms/BMSBottom;)I

    move-result v0

    if-ne v0, v1, :cond_6

    .line 319
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    iget-object v3, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v3}, Lcom/mtxny/ibms/BMSBottom;->access$200(Lcom/mtxny/ibms/BMSBottom;)I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v4}, Lcom/mtxny/ibms/BMSBottom;->access$500(Lcom/mtxny/ibms/BMSBottom;)I

    move-result v4

    int-to-float v4, v4

    invoke-direct {v0, v3, v4, v2, v2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 320
    iget-object v2, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v2}, Lcom/mtxny/ibms/BMSBottom;->access$300(Lcom/mtxny/ibms/BMSBottom;)V

    .line 321
    iget-object v2, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v2}, Lcom/mtxny/ibms/BMSBottom;->access$400(Lcom/mtxny/ibms/BMSBottom;)V

    .line 322
    invoke-direct {p0}, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->setfragment3()V

    goto/16 :goto_1

    .line 294
    :cond_2
    iget-object v3, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v3}, Lcom/mtxny/ibms/BMSBottom;->access$100(Lcom/mtxny/ibms/BMSBottom;)I

    move-result v3

    if-nez v3, :cond_3

    .line 295
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    iget-object v3, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v3}, Lcom/mtxny/ibms/BMSBottom;->access$600(Lcom/mtxny/ibms/BMSBottom;)I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v4}, Lcom/mtxny/ibms/BMSBottom;->access$200(Lcom/mtxny/ibms/BMSBottom;)I

    move-result v4

    int-to-float v4, v4

    invoke-direct {v0, v3, v4, v2, v2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 296
    iget-object v2, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v2}, Lcom/mtxny/ibms/BMSBottom;->access$300(Lcom/mtxny/ibms/BMSBottom;)V

    .line 297
    iget-object v2, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v2}, Lcom/mtxny/ibms/BMSBottom;->access$400(Lcom/mtxny/ibms/BMSBottom;)V

    .line 298
    invoke-direct {p0}, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->setfragment2()V

    goto :goto_1

    .line 300
    :cond_3
    iget-object v3, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v3}, Lcom/mtxny/ibms/BMSBottom;->access$100(Lcom/mtxny/ibms/BMSBottom;)I

    move-result v3

    if-ne v3, v0, :cond_6

    .line 301
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    iget-object v3, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v3}, Lcom/mtxny/ibms/BMSBottom;->access$500(Lcom/mtxny/ibms/BMSBottom;)I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v4}, Lcom/mtxny/ibms/BMSBottom;->access$200(Lcom/mtxny/ibms/BMSBottom;)I

    move-result v4

    int-to-float v4, v4

    invoke-direct {v0, v3, v4, v2, v2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 302
    iget-object v2, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v2}, Lcom/mtxny/ibms/BMSBottom;->access$300(Lcom/mtxny/ibms/BMSBottom;)V

    .line 303
    iget-object v2, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v2}, Lcom/mtxny/ibms/BMSBottom;->access$400(Lcom/mtxny/ibms/BMSBottom;)V

    .line 304
    invoke-direct {p0}, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->setfragment2()V

    goto :goto_1

    .line 273
    :cond_4
    iget-object v3, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v3}, Lcom/mtxny/ibms/BMSBottom;->access$100(Lcom/mtxny/ibms/BMSBottom;)I

    move-result v3

    if-ne v3, v1, :cond_5

    .line 274
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    iget-object v3, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v3}, Lcom/mtxny/ibms/BMSBottom;->access$200(Lcom/mtxny/ibms/BMSBottom;)I

    move-result v3

    int-to-float v3, v3

    invoke-direct {v0, v3, v2, v2, v2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 275
    iget-object v2, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v2}, Lcom/mtxny/ibms/BMSBottom;->access$300(Lcom/mtxny/ibms/BMSBottom;)V

    .line 276
    iget-object v2, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v2}, Lcom/mtxny/ibms/BMSBottom;->access$400(Lcom/mtxny/ibms/BMSBottom;)V

    .line 277
    invoke-direct {p0}, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->setfragment1()V

    goto :goto_1

    .line 280
    :cond_5
    iget-object v3, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v3}, Lcom/mtxny/ibms/BMSBottom;->access$100(Lcom/mtxny/ibms/BMSBottom;)I

    move-result v3

    if-ne v3, v0, :cond_6

    .line 281
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    iget-object v3, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v3}, Lcom/mtxny/ibms/BMSBottom;->access$500(Lcom/mtxny/ibms/BMSBottom;)I

    move-result v3

    int-to-float v3, v3

    invoke-direct {v0, v3, v2, v2, v2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 282
    iget-object v2, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v2}, Lcom/mtxny/ibms/BMSBottom;->access$300(Lcom/mtxny/ibms/BMSBottom;)V

    .line 283
    iget-object v2, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v2}, Lcom/mtxny/ibms/BMSBottom;->access$400(Lcom/mtxny/ibms/BMSBottom;)V

    .line 284
    invoke-direct {p0}, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->setfragment1()V

    goto :goto_1

    :cond_6
    :goto_0
    const/4 v0, 0x0

    .line 330
    :goto_1
    iget-object v2, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {v2, p1}, Lcom/mtxny/ibms/BMSBottom;->access$102(Lcom/mtxny/ibms/BMSBottom;I)I

    .line 331
    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    const-wide/16 v1, 0x12c

    .line 332
    invoke-virtual {v0, v1, v2}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 333
    iget-object p1, p0, Lcom/mtxny/ibms/BMSBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/BMSBottom;

    invoke-static {p1}, Lcom/mtxny/ibms/BMSBottom;->access$700(Lcom/mtxny/ibms/BMSBottom;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method
