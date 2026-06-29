.class Lcom/mtxny/ibms/HomeBottom$3;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;
.source "HomeBottom.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottom;->postPushCheck()V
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

    .line 510
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottom$3;->this$0:Lcom/mtxny/ibms/HomeBottom;

    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/lang/Exception;)V
    .locals 0

    return-void
.end method

.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 510
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottom$3;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 0

    return-void
.end method
