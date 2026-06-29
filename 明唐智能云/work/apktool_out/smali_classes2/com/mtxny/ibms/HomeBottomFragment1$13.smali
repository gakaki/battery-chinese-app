.class Lcom/mtxny/ibms/HomeBottomFragment1$13;
.super Ljava/lang/Object;
.source "HomeBottomFragment1.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment1;->initBanner()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment1;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment1;)V
    .locals 0

    .line 1507
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$13;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1510
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$13;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1;->ll_banner:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1511
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$13;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1;->bannerId:I

    const-string v0, "banner"

    invoke-static {v0, p1}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitInt(Ljava/lang/String;I)V

    return-void
.end method
