.class public Lcom/g/gysdk/a/l$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/g/gysdk/a/l;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Lcom/getui/gtc/dyc/b/b$a;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/getui/gtc/dyc/b/b$a;

    invoke-direct {v0}, Lcom/getui/gtc/dyc/b/b$a;-><init>()V

    iput-object v0, p0, Lcom/g/gysdk/a/l$a;->a:Lcom/getui/gtc/dyc/b/b$a;

    return-void
.end method

.method static synthetic a(Lcom/g/gysdk/a/l$a;)Lcom/getui/gtc/dyc/b/b$a;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/a/l$a;->a:Lcom/getui/gtc/dyc/b/b$a;

    return-object p0
.end method


# virtual methods
.method public a(Ljava/lang/String;)Lcom/g/gysdk/a/l$a;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/l$a;->a:Lcom/getui/gtc/dyc/b/b$a;

    invoke-virtual {v0, p1}, Lcom/getui/gtc/dyc/b/b$a;->a(Ljava/lang/String;)Lcom/getui/gtc/dyc/b/b$a;

    return-object p0
.end method

.method public a()Lcom/g/gysdk/a/l;
    .locals 2

    new-instance v0, Lcom/g/gysdk/a/l;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/g/gysdk/a/l;-><init>(Lcom/g/gysdk/a/l$a;Lcom/g/gysdk/a/l$1;)V

    return-object v0
.end method

.method public b(Ljava/lang/String;)Lcom/g/gysdk/a/l$a;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/l$a;->a:Lcom/getui/gtc/dyc/b/b$a;

    invoke-virtual {v0, p1}, Lcom/getui/gtc/dyc/b/b$a;->b(Ljava/lang/String;)Lcom/getui/gtc/dyc/b/b$a;

    return-object p0
.end method

.method public c(Ljava/lang/String;)Lcom/g/gysdk/a/l$a;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/l$a;->a:Lcom/getui/gtc/dyc/b/b$a;

    invoke-virtual {v0, p1}, Lcom/getui/gtc/dyc/b/b$a;->c(Ljava/lang/String;)Lcom/getui/gtc/dyc/b/b$a;

    return-object p0
.end method

.method public d(Ljava/lang/String;)Lcom/g/gysdk/a/l$a;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/l$a;->a:Lcom/getui/gtc/dyc/b/b$a;

    invoke-virtual {v0, p1}, Lcom/getui/gtc/dyc/b/b$a;->d(Ljava/lang/String;)Lcom/getui/gtc/dyc/b/b$a;

    return-object p0
.end method

.method public e(Ljava/lang/String;)Lcom/g/gysdk/a/l$a;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/l$a;->a:Lcom/getui/gtc/dyc/b/b$a;

    invoke-virtual {v0, p1}, Lcom/getui/gtc/dyc/b/b$a;->f(Ljava/lang/String;)Lcom/getui/gtc/dyc/b/b$a;

    return-object p0
.end method
