.class Lcom/g/gysdk/a/ap$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/g/gysdk/a/ap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/g/gysdk/a/ap;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/g/gysdk/a/ap;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/g/gysdk/a/ap;-><init>(Lcom/g/gysdk/a/ap$1;)V

    sput-object v0, Lcom/g/gysdk/a/ap$a;->a:Lcom/g/gysdk/a/ap;

    return-void
.end method

.method static synthetic a()Lcom/g/gysdk/a/ap;
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/ap$a;->a:Lcom/g/gysdk/a/ap;

    return-object v0
.end method
