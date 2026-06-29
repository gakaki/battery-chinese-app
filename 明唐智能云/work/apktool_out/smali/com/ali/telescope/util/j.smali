.class public Lcom/ali/telescope/util/j;
.super Ljava/lang/Object;
.source "TeleScopeSharePreferences.java"


# static fields
.field private static a:Lcom/ali/telescope/util/g;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/ali/telescope/util/g<",
            "Lcom/ali/telescope/util/j;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private e:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/content/SharedPreferences;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 17
    new-instance v0, Lcom/ali/telescope/util/j$1;

    invoke-direct {v0}, Lcom/ali/telescope/util/j$1;-><init>()V

    sput-object v0, Lcom/ali/telescope/util/j;->a:Lcom/ali/telescope/util/g;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ali/telescope/util/j;->e:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lcom/ali/telescope/util/j$1;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Lcom/ali/telescope/util/j;-><init>()V

    return-void
.end method

.method public static a()Lcom/ali/telescope/util/j;
    .locals 1

    .line 30
    sget-object v0, Lcom/ali/telescope/util/j;->a:Lcom/ali/telescope/util/g;

    invoke-virtual {v0}, Lcom/ali/telescope/util/g;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ali/telescope/util/j;

    return-object v0
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences;
    .locals 3

    .line 35
    iget-object v0, p0, Lcom/ali/telescope/util/j;->e:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/SharedPreferences;

    if-nez v0, :cond_1

    .line 37
    const-class v1, Lcom/ali/telescope/util/j;

    monitor-enter v1

    .line 38
    :try_start_0
    iget-object v0, p0, Lcom/ali/telescope/util/j;->e:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/ali/telescope/util/e;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 41
    iget-object v0, p0, Lcom/ali/telescope/util/j;->e:Ljava/util/Map;

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p1

    .line 43
    :cond_0
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_1
    :goto_0
    return-object v0
.end method
