.class public final synthetic Lcom/mtxny/ibms/-$$Lambda$Web$FUtHQ2DEnNBGO0m434ovclegHs4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/mtxny/ibms/Web;

.field private final synthetic f$1:Lcom/mtxny/ibms/util/BlueBaseCommandUtil$BaseResp;

.field private final synthetic f$2:Ljava/lang/String;

.field private final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/mtxny/ibms/Web;Lcom/mtxny/ibms/util/BlueBaseCommandUtil$BaseResp;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mtxny/ibms/-$$Lambda$Web$FUtHQ2DEnNBGO0m434ovclegHs4;->f$0:Lcom/mtxny/ibms/Web;

    iput-object p2, p0, Lcom/mtxny/ibms/-$$Lambda$Web$FUtHQ2DEnNBGO0m434ovclegHs4;->f$1:Lcom/mtxny/ibms/util/BlueBaseCommandUtil$BaseResp;

    iput-object p3, p0, Lcom/mtxny/ibms/-$$Lambda$Web$FUtHQ2DEnNBGO0m434ovclegHs4;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/mtxny/ibms/-$$Lambda$Web$FUtHQ2DEnNBGO0m434ovclegHs4;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/mtxny/ibms/-$$Lambda$Web$FUtHQ2DEnNBGO0m434ovclegHs4;->f$0:Lcom/mtxny/ibms/Web;

    iget-object v1, p0, Lcom/mtxny/ibms/-$$Lambda$Web$FUtHQ2DEnNBGO0m434ovclegHs4;->f$1:Lcom/mtxny/ibms/util/BlueBaseCommandUtil$BaseResp;

    iget-object v2, p0, Lcom/mtxny/ibms/-$$Lambda$Web$FUtHQ2DEnNBGO0m434ovclegHs4;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/mtxny/ibms/-$$Lambda$Web$FUtHQ2DEnNBGO0m434ovclegHs4;->f$3:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lcom/mtxny/ibms/Web;->lambda$initDeviceListener$2$Web(Lcom/mtxny/ibms/util/BlueBaseCommandUtil$BaseResp;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
