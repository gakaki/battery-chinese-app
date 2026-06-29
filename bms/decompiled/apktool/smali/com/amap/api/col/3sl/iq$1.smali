.class final Lcom/amap/api/col/3sl/iq$1;
.super Lcom/amap/api/col/3sl/me;
.source "Privacy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/iq;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;)Lcom/amap/api/col/3sl/ir;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/iq$1;->a:Landroid/content/Context;

    .line 332
    invoke-direct {p0}, Lcom/amap/api/col/3sl/me;-><init>()V

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/iq$1;->a:Landroid/content/Context;

    .line 335
    invoke-static {v0}, Lcom/amap/api/col/3sl/iq;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3sl/iq;->a(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    .line 336
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    iget-object v2, p0, Lcom/amap/api/col/3sl/iq$1;->a:Landroid/content/Context;

    .line 337
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/amap/api/col/3sl/iq;->a(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/iq$1;->a:Landroid/content/Context;

    .line 339
    invoke-static {v0}, Lcom/amap/api/col/3sl/iq;->b(Landroid/content/Context;)V

    return-void
.end method
