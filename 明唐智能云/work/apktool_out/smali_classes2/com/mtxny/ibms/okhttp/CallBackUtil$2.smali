.class Lcom/mtxny/ibms/okhttp/CallBackUtil$2;
.super Ljava/lang/Object;
.source "CallBackUtil.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/okhttp/CallBackUtil;->onSuccess(Lokhttp3/Call;Lokhttp3/Response;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/okhttp/CallBackUtil;

.field final synthetic val$obj:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/okhttp/CallBackUtil;Ljava/lang/Object;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/mtxny/ibms/okhttp/CallBackUtil$2;->this$0:Lcom/mtxny/ibms/okhttp/CallBackUtil;

    iput-object p2, p0, Lcom/mtxny/ibms/okhttp/CallBackUtil$2;->val$obj:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 57
    :try_start_0
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/CallBackUtil$2;->this$0:Lcom/mtxny/ibms/okhttp/CallBackUtil;

    iget-object v1, p0, Lcom/mtxny/ibms/okhttp/CallBackUtil$2;->val$obj:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/okhttp/CallBackUtil;->onResponse(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 59
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
