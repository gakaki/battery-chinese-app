.class Lcom/mtxny/ibms/ListSearchActivity$5;
.super Ljava/lang/Object;
.source "ListSearchActivity.java"

# interfaces
.implements Lcom/scwang/smartrefresh/layout/listener/OnRefreshLoadmoreListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/ListSearchActivity;->initSmartRefreshLayout()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/ListSearchActivity;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/ListSearchActivity;)V
    .locals 0

    .line 246
    iput-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity$5;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadmore(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;)V
    .locals 0

    .line 249
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity$5;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    invoke-static {p1}, Lcom/mtxny/ibms/ListSearchActivity;->access$408(Lcom/mtxny/ibms/ListSearchActivity;)I

    .line 250
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity$5;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    invoke-virtual {p1}, Lcom/mtxny/ibms/ListSearchActivity;->getSearchList()V

    return-void
.end method

.method public onRefresh(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;)V
    .locals 1

    .line 255
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity$5;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/mtxny/ibms/ListSearchActivity;->access$402(Lcom/mtxny/ibms/ListSearchActivity;I)I

    .line 256
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity$5;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    invoke-virtual {p1}, Lcom/mtxny/ibms/ListSearchActivity;->getSearchList()V

    return-void
.end method
