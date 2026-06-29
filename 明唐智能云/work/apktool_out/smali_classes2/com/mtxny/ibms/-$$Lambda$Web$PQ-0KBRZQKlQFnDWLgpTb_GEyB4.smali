.class public final synthetic Lcom/mtxny/ibms/-$$Lambda$Web$PQ-0KBRZQKlQFnDWLgpTb_GEyB4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/mtxny/ibms/bluetooth/BleUtil$GetMase;


# instance fields
.field private final synthetic f$0:Lcom/mtxny/ibms/Web;


# direct methods
.method public synthetic constructor <init>(Lcom/mtxny/ibms/Web;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mtxny/ibms/-$$Lambda$Web$PQ-0KBRZQKlQFnDWLgpTb_GEyB4;->f$0:Lcom/mtxny/ibms/Web;

    return-void
.end method


# virtual methods
.method public final getMase(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/mtxny/ibms/-$$Lambda$Web$PQ-0KBRZQKlQFnDWLgpTb_GEyB4;->f$0:Lcom/mtxny/ibms/Web;

    invoke-virtual {v0, p1, p2}, Lcom/mtxny/ibms/Web;->lambda$bleInitDeviceListener$1$Web(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
