.class Lcom/mtxny/ibms/Web$8;
.super Ljava/lang/Object;
.source "Web.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Web;->webCallH5(Ljava/lang/String;Ljava/lang/String;Lcom/mtxny/ibms/Web$CallBack;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/Web;

.field final synthetic val$callBack:Lcom/mtxny/ibms/Web$CallBack;

.field final synthetic val$func:Ljava/lang/String;

.field final synthetic val$param:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Web;Ljava/lang/String;Ljava/lang/String;Lcom/mtxny/ibms/Web$CallBack;)V
    .locals 0

    .line 1297
    iput-object p1, p0, Lcom/mtxny/ibms/Web$8;->this$0:Lcom/mtxny/ibms/Web;

    iput-object p2, p0, Lcom/mtxny/ibms/Web$8;->val$func:Ljava/lang/String;

    iput-object p3, p0, Lcom/mtxny/ibms/Web$8;->val$param:Ljava/lang/String;

    iput-object p4, p0, Lcom/mtxny/ibms/Web$8;->val$callBack:Lcom/mtxny/ibms/Web$CallBack;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1300
    iget-object v0, p0, Lcom/mtxny/ibms/Web$8;->this$0:Lcom/mtxny/ibms/Web;

    iget-object v1, p0, Lcom/mtxny/ibms/Web$8;->val$func:Ljava/lang/String;

    iget-object v2, p0, Lcom/mtxny/ibms/Web$8;->val$param:Ljava/lang/String;

    iget-object v3, p0, Lcom/mtxny/ibms/Web$8;->val$callBack:Lcom/mtxny/ibms/Web$CallBack;

    invoke-virtual {v0, v1, v2, v3}, Lcom/mtxny/ibms/Web;->callJs(Ljava/lang/String;Ljava/lang/String;Lcom/mtxny/ibms/Web$CallBack;)V

    return-void
.end method
