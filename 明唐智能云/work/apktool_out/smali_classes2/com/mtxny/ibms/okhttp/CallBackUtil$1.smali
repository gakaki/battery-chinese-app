.class Lcom/mtxny/ibms/okhttp/CallBackUtil$1;
.super Ljava/lang/Object;
.source "CallBackUtil.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/okhttp/CallBackUtil;->onError(Lokhttp3/Call;Ljava/lang/Exception;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/okhttp/CallBackUtil;

.field final synthetic val$call:Lokhttp3/Call;

.field final synthetic val$e:Ljava/lang/Exception;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/okhttp/CallBackUtil;Lokhttp3/Call;Ljava/lang/Exception;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/mtxny/ibms/okhttp/CallBackUtil$1;->this$0:Lcom/mtxny/ibms/okhttp/CallBackUtil;

    iput-object p2, p0, Lcom/mtxny/ibms/okhttp/CallBackUtil$1;->val$call:Lokhttp3/Call;

    iput-object p3, p0, Lcom/mtxny/ibms/okhttp/CallBackUtil$1;->val$e:Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 41
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/CallBackUtil$1;->this$0:Lcom/mtxny/ibms/okhttp/CallBackUtil;

    iget-object v1, p0, Lcom/mtxny/ibms/okhttp/CallBackUtil$1;->val$call:Lokhttp3/Call;

    iget-object v2, p0, Lcom/mtxny/ibms/okhttp/CallBackUtil$1;->val$e:Ljava/lang/Exception;

    invoke-virtual {v0, v1, v2}, Lcom/mtxny/ibms/okhttp/CallBackUtil;->onFailure(Lokhttp3/Call;Ljava/lang/Exception;)V

    return-void
.end method
