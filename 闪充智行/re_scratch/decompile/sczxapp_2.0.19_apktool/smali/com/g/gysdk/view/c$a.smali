.class Lcom/g/gysdk/view/c$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/g/gysdk/view/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/g/gysdk/view/c;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/g/gysdk/view/c;

    invoke-direct {v0}, Lcom/g/gysdk/view/c;-><init>()V

    sput-object v0, Lcom/g/gysdk/view/c$a;->a:Lcom/g/gysdk/view/c;

    return-void
.end method

.method static synthetic a()Lcom/g/gysdk/view/c;
    .locals 1

    sget-object v0, Lcom/g/gysdk/view/c$a;->a:Lcom/g/gysdk/view/c;

    return-object v0
.end method
