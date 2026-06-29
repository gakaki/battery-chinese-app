.class public abstract Lcom/mtxny/ibms/okhttp/CallBackUtil;
.super Ljava/lang/Object;
.source "CallBackUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackFile;,
        Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackBitmap;,
        Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;,
        Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackDefault;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static mMainHandler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 29
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/mtxny/ibms/okhttp/CallBackUtil;->mMainHandler:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lokhttp3/Call;Ljava/lang/Exception;)V
    .locals 2

    .line 38
    sget-object v0, Lcom/mtxny/ibms/okhttp/CallBackUtil;->mMainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/mtxny/ibms/okhttp/CallBackUtil$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/mtxny/ibms/okhttp/CallBackUtil$1;-><init>(Lcom/mtxny/ibms/okhttp/CallBackUtil;Lokhttp3/Call;Ljava/lang/Exception;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public abstract onFailure(Lokhttp3/Call;Ljava/lang/Exception;)V
.end method

.method public abstract onParseResponse(Lokhttp3/Call;Lokhttp3/Response;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lokhttp3/Call;",
            "Lokhttp3/Response;",
            ")TT;"
        }
    .end annotation
.end method

.method public onProgress(FJ)V
    .locals 0

    return-void
.end method

.method public abstract onResponse(Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation
.end method

.method public onSuccess(Lokhttp3/Call;Lokhttp3/Response;)V
    .locals 1

    .line 49
    invoke-virtual {p0, p1, p2}, Lcom/mtxny/ibms/okhttp/CallBackUtil;->onParseResponse(Lokhttp3/Call;Lokhttp3/Response;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 53
    :cond_0
    sget-object p2, Lcom/mtxny/ibms/okhttp/CallBackUtil;->mMainHandler:Landroid/os/Handler;

    new-instance v0, Lcom/mtxny/ibms/okhttp/CallBackUtil$2;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/okhttp/CallBackUtil$2;-><init>(Lcom/mtxny/ibms/okhttp/CallBackUtil;Ljava/lang/Object;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
