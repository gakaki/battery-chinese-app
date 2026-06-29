.class Lcom/mtxny/ibms/widget/QSTitleNavigationView$4;
.super Ljava/lang/Object;
.source "QSTitleNavigationView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/widget/QSTitleNavigationView;->init(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/widget/QSTitleNavigationView;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/widget/QSTitleNavigationView;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView$4;->this$0:Lcom/mtxny/ibms/widget/QSTitleNavigationView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 108
    iget-object p1, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView$4;->this$0:Lcom/mtxny/ibms/widget/QSTitleNavigationView;

    invoke-static {p1}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->access$100(Lcom/mtxny/ibms/widget/QSTitleNavigationView;)Lcom/mtxny/ibms/widget/QSTitleNavigationView$OnTitleClickListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 109
    iget-object p1, p0, Lcom/mtxny/ibms/widget/QSTitleNavigationView$4;->this$0:Lcom/mtxny/ibms/widget/QSTitleNavigationView;

    invoke-static {p1}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->access$100(Lcom/mtxny/ibms/widget/QSTitleNavigationView;)Lcom/mtxny/ibms/widget/QSTitleNavigationView$OnTitleClickListener;

    move-result-object p1

    const/4 v0, 0x2

    invoke-interface {p1, v0}, Lcom/mtxny/ibms/widget/QSTitleNavigationView$OnTitleClickListener;->onTitleClick(I)V

    :cond_0
    return-void
.end method
