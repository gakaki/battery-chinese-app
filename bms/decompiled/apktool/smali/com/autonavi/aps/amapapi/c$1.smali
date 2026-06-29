.class final Lcom/autonavi/aps/amapapi/c$1;
.super Ljava/lang/Object;
.source "CollectionManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/autonavi/aps/amapapi/c;->b()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/autonavi/aps/amapapi/c;


# direct methods
.method constructor <init>(Lcom/autonavi/aps/amapapi/c;)V
    .locals 0

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/c$1;->a:Lcom/autonavi/aps/amapapi/c;

    .line 294
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$1;->a:Lcom/autonavi/aps/amapapi/c;

    .line 297
    iget-object v0, v0, Lcom/autonavi/aps/amapapi/c;->d:Lcom/amap/api/col/3sl/ni;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$1;->a:Lcom/autonavi/aps/amapapi/c;

    iget-object v0, v0, Lcom/autonavi/aps/amapapi/c;->b:Lcom/autonavi/aps/amapapi/restruct/k;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$1;->a:Lcom/autonavi/aps/amapapi/c;

    .line 298
    iget-object v0, v0, Lcom/autonavi/aps/amapapi/c;->b:Lcom/autonavi/aps/amapapi/restruct/k;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/k;->a()Ljava/util/ArrayList;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3sl/ni;->b(Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "cl"

    const-string v2, "upwr"

    .line 301
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
