.class Lcom/ali/telescope/internal/plugins/memleak/b$2;
.super Ljava/lang/Object;
.source "MemoryLeakPlugin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/memleak/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ali/telescope/internal/plugins/memleak/b;


# direct methods
.method constructor <init>(Lcom/ali/telescope/internal/plugins/memleak/b;)V
    .locals 0

    .line 205
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/memleak/b$2;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 209
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b$2;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/memleak/b;->a(Lcom/ali/telescope/internal/plugins/memleak/b;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b$2;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/memleak/b;->b(Lcom/ali/telescope/internal/plugins/memleak/b;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 213
    :cond_0
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b$2;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/memleak/b;->a(Lcom/ali/telescope/internal/plugins/memleak/b;)Ljava/util/WeakHashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    .line 214
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    const/4 v0, 0x1

    new-array v2, v0, [Ljava/lang/String;

    .line 216
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "map size : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/ali/telescope/internal/plugins/memleak/b$2;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v4}, Lcom/ali/telescope/internal/plugins/memleak/b;->a(Lcom/ali/telescope/internal/plugins/memleak/b;)Ljava/util/WeakHashMap;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/WeakHashMap;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "MemoryLeak"

    invoke-static {v3, v2}, Lcom/ali/telescope/util/TelescopeLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 217
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 218
    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/Activity;

    if-eqz v5, :cond_1

    new-array v6, v0, [Ljava/lang/String;

    .line 220
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " check"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v4

    invoke-static {v3, v6}, Lcom/ali/telescope/util/TelescopeLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 221
    iget-object v6, p0, Lcom/ali/telescope/internal/plugins/memleak/b$2;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v6}, Lcom/ali/telescope/internal/plugins/memleak/b;->a(Lcom/ali/telescope/internal/plugins/memleak/b;)Ljava/util/WeakHashMap;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    add-int/2addr v6, v0

    .line 222
    iget-object v7, p0, Lcom/ali/telescope/internal/plugins/memleak/b$2;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v7}, Lcom/ali/telescope/internal/plugins/memleak/b;->a(Lcom/ali/telescope/internal/plugins/memleak/b;)Ljava/util/WeakHashMap;

    move-result-object v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v5, v8}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v7, 0x14

    if-le v6, v7, :cond_1

    .line 224
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-array v6, v0, [Ljava/lang/String;

    .line 225
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " may leak"

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v6, v4

    invoke-static {v3, v6}, Lcom/ali/telescope/util/TelescopeLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    new-array v0, v0, [Ljava/lang/String;

    .line 229
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "leak size : "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " isBackground: "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/ali/telescope/internal/plugins/memleak/b$2;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v5}, Lcom/ali/telescope/internal/plugins/memleak/b;->c(Lcom/ali/telescope/internal/plugins/memleak/b;)Z

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v4

    invoke-static {v3, v0}, Lcom/ali/telescope/util/TelescopeLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 230
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_4

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b$2;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/memleak/b;->c(Lcom/ali/telescope/internal/plugins/memleak/b;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 232
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    .line 233
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/memleak/b$2;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-virtual {v2, v1}, Lcom/ali/telescope/internal/plugins/memleak/b;->a(Ljava/lang/Object;)Ljava/lang/String;

    goto :goto_1

    .line 236
    :cond_3
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b$2;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/memleak/b;->a(Lcom/ali/telescope/internal/plugins/memleak/b;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/memleak/b$2;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v1}, Lcom/ali/telescope/internal/plugins/memleak/b;->a(Lcom/ali/telescope/internal/plugins/memleak/b;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 237
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b$2;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/memleak/b;->a(Lcom/ali/telescope/internal/plugins/memleak/b;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/memleak/b$2;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v1}, Lcom/ali/telescope/internal/plugins/memleak/b;->b(Lcom/ali/telescope/internal/plugins/memleak/b;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_2

    .line 239
    :cond_4
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b$2;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/memleak/b;->a(Lcom/ali/telescope/internal/plugins/memleak/b;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/memleak/b$2;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v1}, Lcom/ali/telescope/internal/plugins/memleak/b;->b(Lcom/ali/telescope/internal/plugins/memleak/b;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 240
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b$2;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/memleak/b;->a(Lcom/ali/telescope/internal/plugins/memleak/b;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/memleak/b$2;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v1}, Lcom/ali/telescope/internal/plugins/memleak/b;->b(Lcom/ali/telescope/internal/plugins/memleak/b;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_5
    :goto_2
    return-void
.end method
