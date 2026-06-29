.class public abstract Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackDefault;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil;
.source "CallBackUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/okhttp/CallBackUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "CallBackDefault"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mtxny/ibms/okhttp/CallBackUtil<",
        "Lokhttp3/Response;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 84
    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/CallBackUtil;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onParseResponse(Lokhttp3/Call;Lokhttp3/Response;)Ljava/lang/Object;
    .locals 0

    .line 84
    invoke-virtual {p0, p1, p2}, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackDefault;->onParseResponse(Lokhttp3/Call;Lokhttp3/Response;)Lokhttp3/Response;

    move-result-object p1

    return-object p1
.end method

.method public onParseResponse(Lokhttp3/Call;Lokhttp3/Response;)Lokhttp3/Response;
    .locals 0

    return-object p2
.end method
