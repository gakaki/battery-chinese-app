.class Lcom/mtxny/ibms/appupdate/AppInnerDownLoder$1;
.super Ljava/lang/Thread;
.source "AppInnerDownLoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/appupdate/AppInnerDownLoder;->downLoadApk(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$appName:Ljava/lang/String;

.field final synthetic val$downURL:Ljava/lang/String;

.field final synthetic val$mContext:Landroid/content/Context;

.field final synthetic val$pd:Landroid/app/ProgressDialog;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/app/ProgressDialog;Landroid/content/Context;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/mtxny/ibms/appupdate/AppInnerDownLoder$1;->val$downURL:Ljava/lang/String;

    iput-object p2, p0, Lcom/mtxny/ibms/appupdate/AppInnerDownLoder$1;->val$appName:Ljava/lang/String;

    iput-object p3, p0, Lcom/mtxny/ibms/appupdate/AppInnerDownLoder$1;->val$pd:Landroid/app/ProgressDialog;

    iput-object p4, p0, Lcom/mtxny/ibms/appupdate/AppInnerDownLoder$1;->val$mContext:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 57
    :try_start_0
    iget-object v0, p0, Lcom/mtxny/ibms/appupdate/AppInnerDownLoder$1;->val$downURL:Ljava/lang/String;

    iget-object v1, p0, Lcom/mtxny/ibms/appupdate/AppInnerDownLoder$1;->val$appName:Ljava/lang/String;

    iget-object v2, p0, Lcom/mtxny/ibms/appupdate/AppInnerDownLoder$1;->val$pd:Landroid/app/ProgressDialog;

    invoke-static {v0, v1, v2}, Lcom/mtxny/ibms/appupdate/AppInnerDownLoder;->access$000(Ljava/lang/String;Ljava/lang/String;Landroid/app/ProgressDialog;)Ljava/io/File;

    move-result-object v0

    const-wide/16 v1, 0xbb8

    .line 58
    invoke-static {v1, v2}, Lcom/mtxny/ibms/appupdate/AppInnerDownLoder$1;->sleep(J)V

    .line 59
    iget-object v1, p0, Lcom/mtxny/ibms/appupdate/AppInnerDownLoder$1;->val$mContext:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/mtxny/ibms/appupdate/AppInnerDownLoder;->access$100(Landroid/content/Context;Ljava/io/File;)V

    .line 61
    iget-object v0, p0, Lcom/mtxny/ibms/appupdate/AppInnerDownLoder$1;->val$pd:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 63
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 64
    iget-object v0, p0, Lcom/mtxny/ibms/appupdate/AppInnerDownLoder$1;->val$pd:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    :goto_0
    return-void
.end method
