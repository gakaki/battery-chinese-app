.class public Lcom/amap/api/col/3sl/dm;
.super Ljava/lang/Object;
.source "InfoCollectUtils.java"


# static fields
.field private static a:Z = false

.field private static volatile d:Lcom/amap/api/col/3sl/dm;


# instance fields
.field private b:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private c:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/dm;->b:Ljava/util/Hashtable;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/dm;->c:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public static a()Lcom/amap/api/col/3sl/dm;
    .locals 2

    sget-object v0, Lcom/amap/api/col/3sl/dm;->d:Lcom/amap/api/col/3sl/dm;

    if-nez v0, :cond_1

    const-class v0, Lcom/amap/api/col/3sl/dm;

    .line 59
    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/dm;->d:Lcom/amap/api/col/3sl/dm;

    if-nez v1, :cond_0

    .line 61
    new-instance v1, Lcom/amap/api/col/3sl/dm;

    invoke-direct {v1}, Lcom/amap/api/col/3sl/dm;-><init>()V

    sput-object v1, Lcom/amap/api/col/3sl/dm;->d:Lcom/amap/api/col/3sl/dm;

    .line 63
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/amap/api/col/3sl/dm;->d:Lcom/amap/api/col/3sl/dm;

    return-object v0
.end method

.method private a(Ljava/lang/String;)V
    .locals 3

    if-eqz p1, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/dm;->b:Ljava/util/Hashtable;

    if-eqz v0, :cond_2

    .line 168
    monitor-enter v0

    .line 169
    :try_start_0
    invoke-static {p1}, Lcom/amap/api/col/3sl/ip;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/dm;->b:Ljava/util/Hashtable;

    if-eqz v2, :cond_0

    .line 170
    invoke-virtual {v2, v1}, Ljava/util/Hashtable;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/amap/api/col/3sl/dm;->b:Ljava/util/Hashtable;

    .line 171
    invoke-virtual {v2, v1, p1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 173
    :cond_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/dm;->e()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 175
    invoke-direct {p0}, Lcom/amap/api/col/3sl/dm;->d()V

    .line 177
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_2
    return-void
.end method

.method public static a(Z)V
    .locals 0

    sput-boolean p0, Lcom/amap/api/col/3sl/dm;->a:Z

    return-void
.end method

.method public static b()V
    .locals 2

    sget-object v0, Lcom/amap/api/col/3sl/dm;->d:Lcom/amap/api/col/3sl/dm;

    if-eqz v0, :cond_2

    sget-object v0, Lcom/amap/api/col/3sl/dm;->d:Lcom/amap/api/col/3sl/dm;

    .line 71
    iget-object v0, v0, Lcom/amap/api/col/3sl/dm;->b:Ljava/util/Hashtable;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/amap/api/col/3sl/dm;->d:Lcom/amap/api/col/3sl/dm;

    iget-object v0, v0, Lcom/amap/api/col/3sl/dm;->b:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->size()I

    move-result v0

    if-lez v0, :cond_1

    sget-object v0, Lcom/amap/api/col/3sl/dm;->d:Lcom/amap/api/col/3sl/dm;

    .line 72
    iget-object v0, v0, Lcom/amap/api/col/3sl/dm;->b:Ljava/util/Hashtable;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/dm;->d:Lcom/amap/api/col/3sl/dm;

    .line 73
    invoke-direct {v1}, Lcom/amap/api/col/3sl/dm;->d()V

    sget-object v1, Lcom/amap/api/col/3sl/dm;->d:Lcom/amap/api/col/3sl/dm;

    .line 75
    iget-object v1, v1, Lcom/amap/api/col/3sl/dm;->c:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/amap/api/col/3sl/dm;->d:Lcom/amap/api/col/3sl/dm;

    .line 76
    iget-object v1, v1, Lcom/amap/api/col/3sl/dm;->c:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->clear()V

    .line 78
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    sput-object v0, Lcom/amap/api/col/3sl/dm;->d:Lcom/amap/api/col/3sl/dm;

    :cond_2
    const/4 v0, 0x0

    .line 84
    invoke-static {v0}, Lcom/amap/api/col/3sl/dm;->a(Z)V

    return-void
.end method

.method public static c()Z
    .locals 1

    sget-boolean v0, Lcom/amap/api/col/3sl/dm;->a:Z

    return v0
.end method

.method private d()V
    .locals 5

    sget-boolean v0, Lcom/amap/api/col/3sl/dm;->a:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/dm;->b:Ljava/util/Hashtable;

    .line 188
    invoke-virtual {v0}, Ljava/util/Hashtable;->clear()V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/dm;->b:Ljava/util/Hashtable;

    if-eqz v0, :cond_4

    .line 194
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v1, p0, Lcom/amap/api/col/3sl/dm;->b:Ljava/util/Hashtable;

    .line 197
    invoke-virtual {v1}, Ljava/util/Hashtable;->size()I

    move-result v1

    if-lez v1, :cond_3

    const-string v2, "["

    .line 201
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lcom/amap/api/col/3sl/dm;->b:Ljava/util/Hashtable;

    .line 202
    invoke-virtual {v2}, Ljava/util/Hashtable;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    add-int/lit8 v3, v3, 0x1

    .line 204
    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    if-ge v3, v1, :cond_1

    const-string v4, ","

    .line 207
    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    :cond_2
    const-string v1, "]"

    .line 211
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 214
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    .line 215
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/amap/api/col/3sl/dm;->c:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_3

    .line 216
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/amap/api/col/3sl/dm;->c:Ljava/lang/ref/WeakReference;

    .line 217
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/li;->a(Ljava/lang/String;Landroid/content/Context;)V

    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/dm;->b:Ljava/util/Hashtable;

    .line 223
    invoke-virtual {v0}, Ljava/util/Hashtable;->clear()V

    :cond_4
    return-void
.end method

.method private e()Z
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/dm;->b:Ljava/util/Hashtable;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 233
    invoke-virtual {v0}, Ljava/util/Hashtable;->size()I

    move-result v0

    const/16 v2, 0x14

    if-le v0, v2, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    return v1
.end method


# virtual methods
.method public final a(Landroid/content/Context;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 120
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/dm;->c:Ljava/lang/ref/WeakReference;

    :cond_0
    return-void
.end method

.method public final a(Lcom/amap/api/maps/model/LatLng;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    sget-boolean v0, Lcom/amap/api/col/3sl/dm;->a:Z

    if-nez v0, :cond_0

    iget-object p1, p0, Lcom/amap/api/col/3sl/dm;->b:Ljava/util/Hashtable;

    .line 141
    invoke-virtual {p1}, Ljava/util/Hashtable;->clear()V

    return-void

    :cond_0
    if-eqz p1, :cond_2

    .line 144
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 145
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "{\"lon\":"

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 147
    iget-wide v1, p1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, ",\"lat\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 148
    iget-wide v1, p1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v1, ",\"title\":\""

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 149
    invoke-virtual {v0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string p2, "\",\"snippet\":\""

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 151
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p3, ""

    .line 155
    :cond_1
    invoke-virtual {v0, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string p2, "\"}"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 158
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/dm;->a(Ljava/lang/String;)V

    :cond_2
    return-void
.end method
