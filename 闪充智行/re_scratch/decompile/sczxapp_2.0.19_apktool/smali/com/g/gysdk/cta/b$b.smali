.class Lcom/g/gysdk/cta/b$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/g/gysdk/cta/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# static fields
.field private static final a:Lcom/g/gysdk/cta/b;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/g/gysdk/cta/b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/g/gysdk/cta/b;-><init>(Lcom/g/gysdk/cta/b$1;)V

    sput-object v0, Lcom/g/gysdk/cta/b$b;->a:Lcom/g/gysdk/cta/b;

    return-void
.end method

.method static synthetic a()Lcom/g/gysdk/cta/b;
    .locals 1

    sget-object v0, Lcom/g/gysdk/cta/b$b;->a:Lcom/g/gysdk/cta/b;

    return-object v0
.end method
