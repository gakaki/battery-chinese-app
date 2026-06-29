.class final Lcom/g/gysdk/a/c$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/g/gysdk/a/as$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/c;->a(Landroid/content/Context;Lcom/g/gysdk/a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/g/gysdk/a;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/g/gysdk/a;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/c$1;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/g/gysdk/a/c$1;->b:Lcom/g/gysdk/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a()V
    .locals 4

    invoke-static {}, Lcom/getui/gtc/api/GtcManager;->getInstance()Lcom/getui/gtc/api/GtcManager;

    move-result-object v0

    invoke-static {}, Lcom/g/gysdk/a/d;->c()Landroid/content/Context;

    move-result-object v1

    sget-object v2, Lcom/getui/gtc/dim/Caller;->GY:Lcom/getui/gtc/dim/Caller;

    new-instance v3, Lcom/g/gysdk/a/c$1$1;

    invoke-direct {v3, p0}, Lcom/g/gysdk/a/c$1$1;-><init>(Lcom/g/gysdk/a/c$1;)V

    invoke-virtual {v0, v1, v2, v3}, Lcom/getui/gtc/api/GtcManager;->initialize(Landroid/content/Context;Lcom/getui/gtc/dim/Caller;Lcom/getui/gtc/api/GtcIdCallback$Stub;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/g/gysdk/a/d;->g:Ljava/lang/String;

    sput-object v0, Lcom/g/gysdk/a/d;->h:Ljava/lang/String;

    invoke-static {}, Lcom/g/gysdk/a/e;->c()V

    invoke-static {}, Lcom/g/gysdk/a/k;->a()V

    invoke-static {}, Lcom/g/gysdk/a/c;->c()V

    invoke-static {}, Lcom/g/gysdk/a/b;->a()V

    invoke-static {}, Lcom/g/gysdk/view/b;->b()V

    return-void
.end method


# virtual methods
.method public a(Lcom/g/gysdk/a/as;)V
    .locals 4

    iget-object v0, p0, Lcom/g/gysdk/a/c$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/g/gysdk/a/d;->a(Landroid/content/Context;)Lcom/g/gysdk/GyErrorCode;

    move-result-object v0

    sget-object v1, Lcom/g/gysdk/GyErrorCode;->SUCCESS:Lcom/g/gysdk/GyErrorCode;

    const-string v2, ""

    if-eq v0, v1, :cond_0

    new-instance v1, Lcom/g/gysdk/b;

    sget-object v3, Lcom/g/gysdk/GyCode;->UNKNOWN_ERROR:Lcom/g/gysdk/GyCode;

    invoke-direct {v1, v3, v0, v2}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lcom/g/gysdk/a/as;->a(Ljava/lang/Object;)V

    return-void

    :cond_0
    invoke-static {}, Lcom/g/gysdk/view/c;->a()Lcom/g/gysdk/view/c;

    move-result-object v0

    iget-object v1, p0, Lcom/g/gysdk/a/c$1;->a:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/g/gysdk/view/c;->a(Landroid/content/Context;)V

    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/t;->d()V

    new-instance v0, Lcom/g/gysdk/b;

    sget-object v1, Lcom/g/gysdk/GyCode;->SUCCESS:Lcom/g/gysdk/GyCode;

    sget-object v3, Lcom/g/gysdk/GyErrorCode;->SUCCESS:Lcom/g/gysdk/GyErrorCode;

    invoke-direct {v0, v1, v3, v2}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/g/gysdk/a/as;->a(Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/g/gysdk/a/c$1;->a()V

    return-void
.end method

.method public a(Ljava/lang/Object;Ljava/lang/Throwable;)V
    .locals 1

    invoke-static {p1}, Lcom/g/gysdk/b;->a(Ljava/lang/Object;)Lcom/g/gysdk/b;

    move-result-object p1

    if-nez p1, :cond_0

    sget-object p1, Lcom/g/gysdk/GyCode;->UNKNOWN_ERROR:Lcom/g/gysdk/GyCode;

    invoke-static {p1, p2}, Lcom/g/gysdk/b;->a(Lcom/g/gysdk/GyCode;Ljava/lang/Throwable;)Lcom/g/gysdk/b;

    move-result-object p1

    :cond_0
    invoke-virtual {p1}, Lcom/g/gysdk/b;->a()Z

    move-result p2

    if-nez p2, :cond_1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "gy init error, response:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/g/gysdk/b;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string p2, "gy init success"

    invoke-static {p2}, Lcom/g/gysdk/a/ao;->a(Ljava/lang/String;)V

    :goto_0
    iget-object p2, p0, Lcom/g/gysdk/a/c$1;->b:Lcom/g/gysdk/a;

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Lcom/g/gysdk/a;->a(Z)V

    const-string p2, "init"

    const-string v0, ""

    invoke-virtual {p1, p2, v0}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/b;

    invoke-static {}, Lcom/g/gysdk/a/c;->b()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object p2

    invoke-virtual {p1}, Lcom/g/gysdk/b;->a()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x2

    goto :goto_1

    :cond_2
    const/4 v0, 0x3

    :goto_1
    invoke-virtual {p2, v0}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    iget-object p2, p0, Lcom/g/gysdk/a/c$1;->b:Lcom/g/gysdk/a;

    invoke-static {p2, p1}, Lcom/g/gysdk/a;->a(Lcom/g/gysdk/a;Lcom/g/gysdk/b;)V

    return-void
.end method
