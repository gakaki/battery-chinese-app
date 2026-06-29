.class Lcom/mtxny/ibms/HomeBottom$2;
.super Ljava/lang/Object;
.source "HomeBottom.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottom;->showPermissionDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottom;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottom;)V
    .locals 0

    .line 466
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottom$2;->this$0:Lcom/mtxny/ibms/HomeBottom;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 469
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottom$2;->this$0:Lcom/mtxny/ibms/HomeBottom;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottom;->access$800(Lcom/mtxny/ibms/HomeBottom;)V

    .line 470
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "package:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottom$2;->this$0:Lcom/mtxny/ibms/HomeBottom;

    iget-object p2, p2, Lcom/mtxny/ibms/HomeBottom;->mPackName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 471
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {p2, v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 472
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottom$2;->this$0:Lcom/mtxny/ibms/HomeBottom;

    invoke-virtual {p1, p2}, Lcom/mtxny/ibms/HomeBottom;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
