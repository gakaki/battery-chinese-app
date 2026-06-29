.class public final synthetic Lcom/mtxny/ibms/-$$Lambda$Web$BgZGqDfDth6HBZBwB7LmjA8u51M;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field private final synthetic f$0:Lcom/mtxny/ibms/Web$CallBack;


# direct methods
.method public synthetic constructor <init>(Lcom/mtxny/ibms/Web$CallBack;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mtxny/ibms/-$$Lambda$Web$BgZGqDfDth6HBZBwB7LmjA8u51M;->f$0:Lcom/mtxny/ibms/Web$CallBack;

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lcom/mtxny/ibms/-$$Lambda$Web$BgZGqDfDth6HBZBwB7LmjA8u51M;->f$0:Lcom/mtxny/ibms/Web$CallBack;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/mtxny/ibms/Web;->lambda$callJs$5(Lcom/mtxny/ibms/Web$CallBack;Ljava/lang/String;)V

    return-void
.end method
