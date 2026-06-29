.class Lcom/mtxny/ibms/PictureSelectorFragment$1;
.super Ljava/lang/Object;
.source "PictureSelectorFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/PictureSelectorFragment;->requestPermission(Ljava/lang/String;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/PictureSelectorFragment;

.field final synthetic val$permission:Ljava/lang/String;

.field final synthetic val$requestCode:I


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/PictureSelectorFragment;Ljava/lang/String;I)V
    .locals 0

    .line 267
    iput-object p1, p0, Lcom/mtxny/ibms/PictureSelectorFragment$1;->this$0:Lcom/mtxny/ibms/PictureSelectorFragment;

    iput-object p2, p0, Lcom/mtxny/ibms/PictureSelectorFragment$1;->val$permission:Ljava/lang/String;

    iput p3, p0, Lcom/mtxny/ibms/PictureSelectorFragment$1;->val$requestCode:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 270
    iget-object p1, p0, Lcom/mtxny/ibms/PictureSelectorFragment$1;->this$0:Lcom/mtxny/ibms/PictureSelectorFragment;

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/String;

    iget-object v0, p0, Lcom/mtxny/ibms/PictureSelectorFragment$1;->val$permission:Ljava/lang/String;

    const/4 v1, 0x0

    aput-object v0, p2, v1

    iget v0, p0, Lcom/mtxny/ibms/PictureSelectorFragment$1;->val$requestCode:I

    invoke-virtual {p1, p2, v0}, Lcom/mtxny/ibms/PictureSelectorFragment;->requestPermissions([Ljava/lang/String;I)V

    return-void
.end method
