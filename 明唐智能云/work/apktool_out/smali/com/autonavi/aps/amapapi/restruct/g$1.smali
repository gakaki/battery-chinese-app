.class final Lcom/autonavi/aps/amapapi/restruct/g$1;
.super Ljava/lang/Object;
.source "HistoryLocationRecorder.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/autonavi/aps/amapapi/restruct/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/autonavi/aps/amapapi/restruct/g;


# direct methods
.method constructor <init>(Lcom/autonavi/aps/amapapi/restruct/g;)V
    .locals 0

    .line 234
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/g$1;->a:Lcom/autonavi/aps/amapapi/restruct/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 237
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/g$1;->a:Lcom/autonavi/aps/amapapi/restruct/g;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/g;->a(Lcom/autonavi/aps/amapapi/restruct/g;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 238
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/g$1;->a:Lcom/autonavi/aps/amapapi/restruct/g;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/g;->b(Lcom/autonavi/aps/amapapi/restruct/g;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 239
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/g$1;->a:Lcom/autonavi/aps/amapapi/restruct/g;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/g;->c(Lcom/autonavi/aps/amapapi/restruct/g;)V

    .line 240
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/g$1;->a:Lcom/autonavi/aps/amapapi/restruct/g;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/g;->d(Lcom/autonavi/aps/amapapi/restruct/g;)Z

    .line 243
    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/g$1;->a:Lcom/autonavi/aps/amapapi/restruct/g;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/g;->e(Lcom/autonavi/aps/amapapi/restruct/g;)Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 244
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/g$1;->a:Lcom/autonavi/aps/amapapi/restruct/g;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/g;->e(Lcom/autonavi/aps/amapapi/restruct/g;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/g$1;->a:Lcom/autonavi/aps/amapapi/restruct/g;

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/restruct/g;->f(Lcom/autonavi/aps/amapapi/restruct/g;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/32 v2, 0xea60

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method
