.class public abstract Lcom/g/gysdk/a/m;
.super Ljava/lang/Object;


# instance fields
.field private a:Lcom/getui/gtc/dyc/b/c;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/g/gysdk/a/m$1;

    invoke-direct {v0, p0}, Lcom/g/gysdk/a/m$1;-><init>(Lcom/g/gysdk/a/m;)V

    iput-object v0, p0, Lcom/g/gysdk/a/m;->a:Lcom/getui/gtc/dyc/b/c;

    return-void
.end method


# virtual methods
.method public a()Lcom/getui/gtc/dyc/b/c;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/m;->a:Lcom/getui/gtc/dyc/b/c;

    return-object v0
.end method

.method public a(Ljava/lang/Exception;)V
    .locals 0

    return-void
.end method

.method public abstract a(Ljava/lang/String;)V
.end method

.method public abstract a(Ljava/util/Map;Ljava/util/Map;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method
