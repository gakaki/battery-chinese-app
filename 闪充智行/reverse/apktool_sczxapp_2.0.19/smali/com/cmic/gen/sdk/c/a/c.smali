.class public Lcom/cmic/gen/sdk/c/a/c;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/cmic/gen/sdk/c/a/b;


# instance fields
.field private a:Lcom/cmic/gen/sdk/c/a/b;

.field private b:Lcom/cmic/gen/sdk/c/d/c;

.field private final c:Lcom/cmic/gen/sdk/c/b;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/cmic/gen/sdk/c/b;

    invoke-direct {v0}, Lcom/cmic/gen/sdk/c/b;-><init>()V

    iput-object v0, p0, Lcom/cmic/gen/sdk/c/a/c;->c:Lcom/cmic/gen/sdk/c/b;

    return-void
.end method

.method static synthetic a(Lcom/cmic/gen/sdk/c/a/c;)Lcom/cmic/gen/sdk/c/b;
    .locals 0

    iget-object p0, p0, Lcom/cmic/gen/sdk/c/a/c;->c:Lcom/cmic/gen/sdk/c/b;

    return-object p0
.end method


# virtual methods
.method public a(Lcom/cmic/gen/sdk/c/a/b;)V
    .locals 0

    iput-object p1, p0, Lcom/cmic/gen/sdk/c/a/c;->a:Lcom/cmic/gen/sdk/c/a/b;

    return-void
.end method

.method public a(Lcom/cmic/gen/sdk/c/c/c;Lcom/cmic/gen/sdk/c/d/c;Lcom/cmic/gen/sdk/a;)V
    .locals 0

    invoke-virtual {p0, p1, p2, p3}, Lcom/cmic/gen/sdk/c/a/c;->b(Lcom/cmic/gen/sdk/c/c/c;Lcom/cmic/gen/sdk/c/d/c;Lcom/cmic/gen/sdk/a;)V

    return-void
.end method

.method public b(Lcom/cmic/gen/sdk/c/c/c;Lcom/cmic/gen/sdk/c/d/c;Lcom/cmic/gen/sdk/a;)V
    .locals 1

    iget-object v0, p0, Lcom/cmic/gen/sdk/c/a/c;->a:Lcom/cmic/gen/sdk/c/a/b;

    if-eqz v0, :cond_1

    new-instance v0, Lcom/cmic/gen/sdk/c/a/c$1;

    invoke-direct {v0, p0, p1, p3, p2}, Lcom/cmic/gen/sdk/c/a/c$1;-><init>(Lcom/cmic/gen/sdk/c/a/c;Lcom/cmic/gen/sdk/c/c/c;Lcom/cmic/gen/sdk/a;Lcom/cmic/gen/sdk/c/d/c;)V

    iput-object v0, p0, Lcom/cmic/gen/sdk/c/a/c;->b:Lcom/cmic/gen/sdk/c/d/c;

    invoke-virtual {p1}, Lcom/cmic/gen/sdk/c/c/c;->g()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p2, p0, Lcom/cmic/gen/sdk/c/a/c;->a:Lcom/cmic/gen/sdk/c/a/b;

    iget-object v0, p0, Lcom/cmic/gen/sdk/c/a/c;->b:Lcom/cmic/gen/sdk/c/d/c;

    invoke-interface {p2, p1, v0, p3}, Lcom/cmic/gen/sdk/c/a/b;->a(Lcom/cmic/gen/sdk/c/c/c;Lcom/cmic/gen/sdk/c/d/c;Lcom/cmic/gen/sdk/a;)V

    return-void

    :cond_0
    const p1, 0x30d59

    invoke-static {p1}, Lcom/cmic/gen/sdk/c/d/a;->a(I)Lcom/cmic/gen/sdk/c/d/a;

    move-result-object p1

    invoke-interface {p2, p1}, Lcom/cmic/gen/sdk/c/d/c;->a(Lcom/cmic/gen/sdk/c/d/a;)V

    :cond_1
    return-void
.end method
