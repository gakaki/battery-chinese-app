.class Lcom/g/gysdk/a/al$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/g/gysdk/a/al;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/g/gysdk/a/al;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/g/gysdk/a/al;

    invoke-direct {v0}, Lcom/g/gysdk/a/al;-><init>()V

    sput-object v0, Lcom/g/gysdk/a/al$a;->a:Lcom/g/gysdk/a/al;

    return-void
.end method

.method static synthetic a()Lcom/g/gysdk/a/al;
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/al$a;->a:Lcom/g/gysdk/a/al;

    return-object v0
.end method
