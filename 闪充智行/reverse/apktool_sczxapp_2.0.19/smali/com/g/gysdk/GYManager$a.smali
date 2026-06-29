.class Lcom/g/gysdk/GYManager$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/g/gysdk/GYManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/g/gysdk/GYManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/g/gysdk/GYManager;

    invoke-direct {v0}, Lcom/g/gysdk/GYManager;-><init>()V

    sput-object v0, Lcom/g/gysdk/GYManager$a;->a:Lcom/g/gysdk/GYManager;

    return-void
.end method

.method static synthetic a()Lcom/g/gysdk/GYManager;
    .locals 1

    sget-object v0, Lcom/g/gysdk/GYManager$a;->a:Lcom/g/gysdk/GYManager;

    return-object v0
.end method
