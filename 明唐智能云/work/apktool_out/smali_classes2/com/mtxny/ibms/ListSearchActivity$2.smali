.class Lcom/mtxny/ibms/ListSearchActivity$2;
.super Ljava/lang/Object;
.source "ListSearchActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/ListSearchActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 133
    iput-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity$2;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 136
    iget-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity$2;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    iget-object v0, v0, Lcom/mtxny/ibms/ListSearchActivity;->rl_lsf1:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v0

    .line 137
    iget-object v1, p0, Lcom/mtxny/ibms/ListSearchActivity$2;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    iget-object v1, v1, Lcom/mtxny/ibms/ListSearchActivity;->rl_lsf1:Landroid/widget/RelativeLayout;

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getRight()I

    move-result v1

    .line 138
    iget-object v2, p0, Lcom/mtxny/ibms/ListSearchActivity$2;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    invoke-virtual {v2}, Lcom/mtxny/ibms/ListSearchActivity;->getBaseContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/mtxny/ibms/util/CommonUtils;->getScreenWidth(Landroid/content/Context;)I

    move-result v2

    sub-int/2addr v2, v1

    .line 139
    iget-object v1, p0, Lcom/mtxny/ibms/ListSearchActivity$2;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    invoke-static {v1, v0, v2}, Lcom/mtxny/ibms/ListSearchActivity;->access$200(Lcom/mtxny/ibms/ListSearchActivity;II)V

    return-void
.end method
