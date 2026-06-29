.class Lcom/mtxny/ibms/Forget_password$16;
.super Ljava/lang/Object;
.source "Forget_password.java"

# interfaces
.implements Lrx/functions/Action1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Forget_password;->countAuthCode()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lrx/functions/Action1<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/Forget_password;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Forget_password;)V
    .locals 0

    .line 608
    iput-object p1, p0, Lcom/mtxny/ibms/Forget_password$16;->this$0:Lcom/mtxny/ibms/Forget_password;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call(Ljava/lang/Long;)V
    .locals 4

    .line 611
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x3c

    sub-long/2addr v2, v0

    long-to-int p1, v2

    if-gez p1, :cond_0

    .line 613
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$16;->this$0:Lcom/mtxny/ibms/Forget_password;

    invoke-static {p1}, Lcom/mtxny/ibms/Forget_password;->access$500(Lcom/mtxny/ibms/Forget_password;)V

    goto :goto_0

    .line 615
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/Forget_password$16;->this$0:Lcom/mtxny/ibms/Forget_password;

    iget-object v0, v0, Lcom/mtxny/ibms/Forget_password;->sendSmsTV:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "s"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method public bridge synthetic call(Ljava/lang/Object;)V
    .locals 0

    .line 608
    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Forget_password$16;->call(Ljava/lang/Long;)V

    return-void
.end method
