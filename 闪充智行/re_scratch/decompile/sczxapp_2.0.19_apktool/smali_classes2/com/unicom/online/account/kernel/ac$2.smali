.class final Lcom/unicom/online/account/kernel/ac$2;
.super Ljava/util/TimerTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/unicom/online/account/kernel/ac;->b(Landroid/content/Context;Lcom/unicom/online/account/kernel/ac$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/unicom/online/account/kernel/ac;


# direct methods
.method constructor <init>(Lcom/unicom/online/account/kernel/ac;)V
    .locals 0

    iput-object p1, p0, Lcom/unicom/online/account/kernel/ac$2;->a:Lcom/unicom/online/account/kernel/ac;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/unicom/online/account/kernel/ac$2;->a:Lcom/unicom/online/account/kernel/ac;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/unicom/online/account/kernel/ac;->a(Lcom/unicom/online/account/kernel/ac;ZLandroid/net/Network;)V

    return-void
.end method
