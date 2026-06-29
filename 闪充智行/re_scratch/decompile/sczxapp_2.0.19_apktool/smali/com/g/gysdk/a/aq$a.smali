.class Lcom/g/gysdk/a/aq$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/g/gysdk/a/aq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/g/gysdk/a/aq;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/g/gysdk/a/aq;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/g/gysdk/a/aq;-><init>(Lcom/g/gysdk/a/aq$1;)V

    sput-object v0, Lcom/g/gysdk/a/aq$a;->a:Lcom/g/gysdk/a/aq;

    return-void
.end method

.method static synthetic a()Lcom/g/gysdk/a/aq;
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/aq$a;->a:Lcom/g/gysdk/a/aq;

    return-object v0
.end method
