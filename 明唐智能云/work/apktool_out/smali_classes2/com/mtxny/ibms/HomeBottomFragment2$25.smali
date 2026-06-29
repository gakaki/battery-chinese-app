.class Lcom/mtxny/ibms/HomeBottomFragment2$25;
.super Ljava/lang/Object;
.source "HomeBottomFragment2.java"

# interfaces
.implements Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDelitemListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment2;->initPopupWindow(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment2;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V
    .locals 0

    .line 1506
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$25;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDelitemListener(Ljava/lang/String;)V
    .locals 2

    .line 1509
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$25;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$700(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1511
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$25;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$700(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1512
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$25;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$700(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "\\[|\\]"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "str_search_list"

    invoke-static {v0, p1}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
