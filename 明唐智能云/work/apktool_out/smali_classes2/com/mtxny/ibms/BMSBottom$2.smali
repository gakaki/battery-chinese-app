.class Lcom/mtxny/ibms/BMSBottom$2;
.super Ljava/lang/Object;
.source "BMSBottom.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/BMSBottom;->initAnimation()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/BMSBottom;

.field final synthetic val$myAnimation:Landroid/view/animation/Animation;

.field final synthetic val$myImageView:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/BMSBottom;Landroid/widget/ImageView;Landroid/view/animation/Animation;)V
    .locals 0

    .line 220
    iput-object p1, p0, Lcom/mtxny/ibms/BMSBottom$2;->this$0:Lcom/mtxny/ibms/BMSBottom;

    iput-object p2, p0, Lcom/mtxny/ibms/BMSBottom$2;->val$myImageView:Landroid/widget/ImageView;

    iput-object p3, p0, Lcom/mtxny/ibms/BMSBottom$2;->val$myAnimation:Landroid/view/animation/Animation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 223
    iget-object p1, p0, Lcom/mtxny/ibms/BMSBottom$2;->val$myImageView:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottom$2;->val$myAnimation:Landroid/view/animation/Animation;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    .line 226
    iget-object p1, p0, Lcom/mtxny/ibms/BMSBottom$2;->this$0:Lcom/mtxny/ibms/BMSBottom;

    const v0, 0x7f0902b2

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/BMSBottom;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 227
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 229
    new-instance v1, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    .line 230
    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
