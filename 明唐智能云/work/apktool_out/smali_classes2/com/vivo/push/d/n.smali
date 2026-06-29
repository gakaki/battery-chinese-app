.class final Lcom/vivo/push/d/n;
.super Lcom/vivo/push/d/z;
.source "OnLogReceiveTask.java"


# direct methods
.method constructor <init>(Lcom/vivo/push/o;)V
    .locals 0

    .line 11
    invoke-direct {p0, p1}, Lcom/vivo/push/d/z;-><init>(Lcom/vivo/push/o;)V

    return-void
.end method

.method static synthetic a(Lcom/vivo/push/d/n;)Landroid/content/Context;
    .locals 0

    .line 7
    iget-object p0, p0, Lcom/vivo/push/d/n;->a:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method protected final a(Lcom/vivo/push/o;)V
    .locals 1

    .line 16
    check-cast p1, Lcom/vivo/push/b/n;

    .line 17
    new-instance v0, Lcom/vivo/push/d/o;

    invoke-direct {v0, p0, p1}, Lcom/vivo/push/d/o;-><init>(Lcom/vivo/push/d/n;Lcom/vivo/push/b/n;)V

    invoke-static {v0}, Lcom/vivo/push/m;->b(Ljava/lang/Runnable;)V

    return-void
.end method
