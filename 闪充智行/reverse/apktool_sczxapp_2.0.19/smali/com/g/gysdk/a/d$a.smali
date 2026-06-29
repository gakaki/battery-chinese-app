.class public final enum Lcom/g/gysdk/a/d$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/g/gysdk/a/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/g/gysdk/a/d$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/g/gysdk/a/d$a;

.field public static final enum b:Lcom/g/gysdk/a/d$a;

.field private static final synthetic c:[Lcom/g/gysdk/a/d$a;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/g/gysdk/a/d$a;

    const-string v1, "DEBUG_UI"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/g/gysdk/a/d$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/g/gysdk/a/d$a;->a:Lcom/g/gysdk/a/d$a;

    new-instance v1, Lcom/g/gysdk/a/d$a;

    const-string v3, "NOT_TOKEN_UPLOAD"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/g/gysdk/a/d$a;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/g/gysdk/a/d$a;->b:Lcom/g/gysdk/a/d$a;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/g/gysdk/a/d$a;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lcom/g/gysdk/a/d$a;->c:[Lcom/g/gysdk/a/d$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/g/gysdk/a/d$a;
    .locals 1

    const-class v0, Lcom/g/gysdk/a/d$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/g/gysdk/a/d$a;

    return-object p0
.end method

.method public static values()[Lcom/g/gysdk/a/d$a;
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/d$a;->c:[Lcom/g/gysdk/a/d$a;

    invoke-virtual {v0}, [Lcom/g/gysdk/a/d$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/g/gysdk/a/d$a;

    return-object v0
.end method
