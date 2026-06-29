.class Lcom/mtxny/ibms/HomeBottomFragment1$12;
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

    .line 1501
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$12;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 1504
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$12;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->showBannerContent()V

    return-void
.end method
