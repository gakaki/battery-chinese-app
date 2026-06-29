.class final Lcom/autonavi/aps/amapapi/restruct/a$2;
.super Ljava/lang/Object;
.source "AgeEstimator.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/autonavi/aps/amapapi/restruct/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/autonavi/aps/amapapi/restruct/a;


# direct methods
.method constructor <init>(Lcom/autonavi/aps/amapapi/restruct/a;)V
    .locals 0

    .line 244
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/a$2;->a:Lcom/autonavi/aps/amapapi/restruct/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 247
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/a$2;->a:Lcom/autonavi/aps/amapapi/restruct/a;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/a;->b(Lcom/autonavi/aps/amapapi/restruct/a;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 248
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/a$2;->a:Lcom/autonavi/aps/amapapi/restruct/a;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/a;->c(Lcom/autonavi/aps/amapapi/restruct/a;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 249
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/a$2;->a:Lcom/autonavi/aps/amapapi/restruct/a;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/a;->d(Lcom/autonavi/aps/amapapi/restruct/a;)V

    .line 250
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/a$2;->a:Lcom/autonavi/aps/amapapi/restruct/a;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/a;->e(Lcom/autonavi/aps/amapapi/restruct/a;)Z

    .line 253
    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/a$2;->a:Lcom/autonavi/aps/amapapi/restruct/a;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/a;->f(Lcom/autonavi/aps/amapapi/restruct/a;)Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 254
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/a$2;->a:Lcom/autonavi/aps/amapapi/restruct/a;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/a;->f(Lcom/autonavi/aps/amapapi/restruct/a;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/a$2;->a:Lcom/autonavi/aps/amapapi/restruct/a;

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/restruct/a;->g(Lcom/autonavi/aps/amapapi/restruct/a;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/32 v2, 0xea60

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method
