.class Lcom/g/gysdk/a/e$1$1;
.super Lcom/g/gysdk/a/e$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/e$1;->a(Lcom/g/gysdk/a/as;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/g/gysdk/a/as;

.field final synthetic b:Z

.field final synthetic c:Lcom/g/gysdk/a/e$1;


# direct methods
.method constructor <init>(Lcom/g/gysdk/a/e$1;Landroid/content/Context;Lcom/g/gysdk/a/as;Z)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/e$1$1;->c:Lcom/g/gysdk/a/e$1;

    iput-object p3, p0, Lcom/g/gysdk/a/e$1$1;->a:Lcom/g/gysdk/a/as;

    iput-boolean p4, p0, Lcom/g/gysdk/a/e$1$1;->b:Z

    invoke-direct {p0, p2}, Lcom/g/gysdk/a/e$a;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected a(Landroid/content/Context;)V
    .locals 4

    const-string p1, "checkRegister http restart because has network"

    invoke-static {p1}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/g/gysdk/a/e$1$1;->a:Lcom/g/gysdk/a/as;

    iget-boolean v0, p0, Lcom/g/gysdk/a/e$1$1;->b:Z

    iget-object v1, p0, Lcom/g/gysdk/a/e$1$1;->c:Lcom/g/gysdk/a/e$1;

    iget-wide v1, v1, Lcom/g/gysdk/a/e$1;->a:J

    const/4 v3, 0x2

    invoke-static {p1, v3, v0, v1, v2}, Lcom/g/gysdk/a/e;->a(Lcom/g/gysdk/a/as;IZJ)V

    return-void
.end method
