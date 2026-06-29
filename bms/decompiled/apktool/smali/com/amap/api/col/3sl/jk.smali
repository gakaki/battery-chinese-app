.class public final Lcom/amap/api/col/3sl/jk;
.super Ljava/lang/Object;
.source "AdiuStorageModel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/jk$a;
    }
.end annotation


# static fields
.field public static final a:Ljava/lang/String;

.field private static f:Lcom/amap/api/col/3sl/jk;


# instance fields
.field private b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private c:Ljava/lang/String;

.field private final d:Landroid/content/Context;

.field private final e:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "SU2hhcmVkUHJlZmVyZW5jZUFkaXU"

    .line 52
    invoke-static {v0}, Lcom/amap/api/col/3sl/iu;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/amap/api/col/3sl/jk;->a:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/jk;->d:Landroid/content/Context;

    .line 69
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p1

    if-nez p1, :cond_0

    .line 70
    new-instance p1, Lcom/amap/api/col/3sl/jk$a;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0, p0}, Lcom/amap/api/col/3sl/jk$a;-><init>(Landroid/os/Looper;Lcom/amap/api/col/3sl/jk;)V

    iput-object p1, p0, Lcom/amap/api/col/3sl/jk;->e:Landroid/os/Handler;

    return-void

    .line 72
    :cond_0
    new-instance p1, Lcom/amap/api/col/3sl/jk$a;

    invoke-direct {p1, p0}, Lcom/amap/api/col/3sl/jk$a;-><init>(Lcom/amap/api/col/3sl/jk;)V

    iput-object p1, p0, Lcom/amap/api/col/3sl/jk;->e:Landroid/os/Handler;

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/jk;)Landroid/content/Context;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/amap/api/col/3sl/jk;->d:Landroid/content/Context;

    return-object p0
.end method

.method public static a(Landroid/content/Context;)Lcom/amap/api/col/3sl/jk;
    .locals 2

    sget-object v0, Lcom/amap/api/col/3sl/jk;->f:Lcom/amap/api/col/3sl/jk;

    if-nez v0, :cond_1

    const-class v0, Lcom/amap/api/col/3sl/jk;

    .line 58
    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/jk;->f:Lcom/amap/api/col/3sl/jk;

    if-nez v1, :cond_0

    .line 60
    new-instance v1, Lcom/amap/api/col/3sl/jk;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3sl/jk;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/amap/api/col/3sl/jk;->f:Lcom/amap/api/col/3sl/jk;

    .line 62
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    sget-object p0, Lcom/amap/api/col/3sl/jk;->f:Lcom/amap/api/col/3sl/jk;

    return-object p0
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/jk;Ljava/lang/String;I)V
    .locals 0

    .line 27
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3sl/jk;->a(Ljava/lang/String;I)V

    return-void
.end method

.method private declared-synchronized a(Ljava/lang/String;I)V
    .locals 2

    monitor-enter p0

    .line 209
    :try_start_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    .line 210
    new-instance v0, Lcom/amap/api/col/3sl/jk$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/amap/api/col/3sl/jk$1;-><init>(Lcom/amap/api/col/3sl/jk;Ljava/lang/String;I)V

    .line 251
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/jk$1;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 255
    :cond_0
    :try_start_1
    invoke-static {p1}, Lcom/amap/api/col/3sl/jq;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 256
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v0, :cond_4

    and-int/lit8 v0, p2, 0x1

    if-lez v0, :cond_2

    :try_start_2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/jk;->d:Landroid/content/Context;

    .line 266
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/jk;->c:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$System;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/jk;->d:Landroid/content/Context;

    .line 269
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/jk;->c:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$System;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catch_0
    nop

    :cond_2
    :goto_0
    and-int/lit8 v0, p2, 0x10

    if-lez v0, :cond_3

    :try_start_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/jk;->d:Landroid/content/Context;

    iget-object v1, p0, Lcom/amap/api/col/3sl/jk;->c:Ljava/lang/String;

    .line 277
    invoke-static {v0, v1, p1}, Lcom/amap/api/col/3sl/jm;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    and-int/lit16 p2, p2, 0x100

    if-lez p2, :cond_4

    iget-object p2, p0, Lcom/amap/api/col/3sl/jk;->d:Landroid/content/Context;

    sget-object v0, Lcom/amap/api/col/3sl/jk;->a:Ljava/lang/String;

    const/4 v1, 0x0

    .line 281
    invoke-virtual {p2, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    .line 282
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    iget-object v0, p0, Lcom/amap/api/col/3sl/jk;->c:Ljava/lang/String;

    .line 283
    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 285
    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-void

    .line 293
    :cond_4
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method static synthetic b(Lcom/amap/api/col/3sl/jk;)Ljava/lang/String;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/amap/api/col/3sl/jk;->c:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public final a(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/jk;->c:Ljava/lang/String;

    return-void
.end method

.method public final b(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/jk;->b:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 98
    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/jk;->b:Ljava/util/List;

    .line 99
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    const/16 v0, 0x111

    .line 102
    invoke-direct {p0, p1, v0}, Lcom/amap/api/col/3sl/jk;->a(Ljava/lang/String;I)V

    return-void
.end method
