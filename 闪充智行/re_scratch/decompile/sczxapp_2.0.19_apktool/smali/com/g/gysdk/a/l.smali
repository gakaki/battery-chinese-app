.class public Lcom/g/gysdk/a/l;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/g/gysdk/a/l$a;
    }
.end annotation


# instance fields
.field private a:Lcom/getui/gtc/dyc/b/b;


# direct methods
.method private constructor <init>(Lcom/g/gysdk/a/l$a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/g/gysdk/a/l$a;->a(Lcom/g/gysdk/a/l$a;)Lcom/getui/gtc/dyc/b/b$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/getui/gtc/dyc/b/b$a;->i()Lcom/getui/gtc/dyc/b/b;

    move-result-object p1

    iput-object p1, p0, Lcom/g/gysdk/a/l;->a:Lcom/getui/gtc/dyc/b/b;

    return-void
.end method

.method synthetic constructor <init>(Lcom/g/gysdk/a/l$a;Lcom/g/gysdk/a/l$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/g/gysdk/a/l;-><init>(Lcom/g/gysdk/a/l$a;)V

    return-void
.end method


# virtual methods
.method public a()Lcom/getui/gtc/dyc/b/b;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/l;->a:Lcom/getui/gtc/dyc/b/b;

    return-object v0
.end method

.method public a(J)V
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/l;->a:Lcom/getui/gtc/dyc/b/b;

    invoke-virtual {v0, p1, p2}, Lcom/getui/gtc/dyc/b/b;->h(J)V

    return-void
.end method

.method public a(Lcom/g/gysdk/a/m;)V
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/l;->a:Lcom/getui/gtc/dyc/b/b;

    invoke-virtual {p1}, Lcom/g/gysdk/a/m;->a()Lcom/getui/gtc/dyc/b/c;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/getui/gtc/dyc/b/b;->i(Lcom/getui/gtc/dyc/b/c;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/l;->a:Lcom/getui/gtc/dyc/b/b;

    invoke-virtual {v0, p1}, Lcom/getui/gtc/dyc/b/b;->a(Ljava/lang/String;)V

    return-void
.end method

.method public b()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/l;->a:Lcom/getui/gtc/dyc/b/b;

    invoke-virtual {v0}, Lcom/getui/gtc/dyc/b/b;->a()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
