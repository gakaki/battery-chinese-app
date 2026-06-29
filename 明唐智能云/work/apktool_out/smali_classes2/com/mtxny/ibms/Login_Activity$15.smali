.class Lcom/mtxny/ibms/Login_Activity$15;
.super Ljava/lang/Object;
.source "Login_Activity.java"

# interfaces
.implements Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDelitemListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Login_Activity;->initPopupWindow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/Login_Activity;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Login_Activity;)V
    .locals 0

    .line 374
    iput-object p1, p0, Lcom/mtxny/ibms/Login_Activity$15;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDelitemListener(Ljava/lang/String;)V
    .locals 3

    .line 377
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "usermap"

    .line 379
    invoke-static {v0}, Lcom/mtxny/ibms/util/PreferenceUtil;->getMap(Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v1

    .line 380
    invoke-virtual {v1, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 381
    invoke-virtual {v1, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 382
    :cond_1
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/PreferenceUtil;->commintMap(Ljava/lang/String;Ljava/util/HashMap;)V

    .line 383
    iget-object v0, p0, Lcom/mtxny/ibms/Login_Activity$15;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-static {v0}, Lcom/mtxny/ibms/Login_Activity;->access$100(Lcom/mtxny/ibms/Login_Activity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method
