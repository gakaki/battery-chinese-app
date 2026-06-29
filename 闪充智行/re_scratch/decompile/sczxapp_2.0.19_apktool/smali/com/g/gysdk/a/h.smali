.class public Lcom/g/gysdk/a/h;
.super Lcom/getui/gtc/base/db/AbstractDb;


# static fields
.field private static final a:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/g/gysdk/a/h;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/getui/gtc/base/db/AbstractDb;-><init>()V

    return-void
.end method

.method public static a()Lcom/g/gysdk/a/i;
    .locals 2

    sget-object v0, Lcom/g/gysdk/a/h;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/g/gysdk/a/h;->c()V

    :cond_0
    const-class v0, Lcom/g/gysdk/a/h;

    const-class v1, Lcom/g/gysdk/a/i;

    invoke-static {v0, v1}, Lcom/getui/gtc/base/db/DbManager;->getTable(Ljava/lang/Class;Ljava/lang/Class;)Lcom/getui/gtc/base/db/AbstractTable;

    move-result-object v0

    check-cast v0, Lcom/g/gysdk/a/i;

    return-object v0
.end method

.method public static b()Lcom/g/gysdk/a/f;
    .locals 2

    sget-object v0, Lcom/g/gysdk/a/h;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/g/gysdk/a/h;->c()V

    :cond_0
    const-class v0, Lcom/g/gysdk/a/h;

    const-class v1, Lcom/g/gysdk/a/f;

    invoke-static {v0, v1}, Lcom/getui/gtc/base/db/DbManager;->getTable(Ljava/lang/Class;Ljava/lang/Class;)Lcom/getui/gtc/base/db/AbstractTable;

    move-result-object v0

    check-cast v0, Lcom/g/gysdk/a/f;

    return-object v0
.end method

.method private static c()V
    .locals 5

    :try_start_0
    invoke-static {}, Lcom/g/gysdk/a/d;->c()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/g/gysdk/a/h;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Lcom/g/gysdk/a/i;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-class v3, Lcom/g/gysdk/a/f;

    const/4 v4, 0x1

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Lcom/getui/gtc/base/db/DbManager;->init(Landroid/content/Context;Ljava/lang/Class;[Ljava/lang/Class;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "db create failed"

    invoke-static {v1, v0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method


# virtual methods
.method public getDbName()Ljava/lang/String;
    .locals 1

    const-string v0, "new-gy3.db"

    return-object v0
.end method

.method public getVersion()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
