.class public final enum Lcom/g/gysdk/a/ax;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/g/gysdk/a/ax;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/g/gysdk/a/ax;

.field public static final enum b:Lcom/g/gysdk/a/ax;

.field public static final enum c:Lcom/g/gysdk/a/ax;

.field public static final enum d:Lcom/g/gysdk/a/ax;

.field private static final synthetic j:[Lcom/g/gysdk/a/ax;


# instance fields
.field public final e:Ljava/lang/String;

.field public f:Ljava/lang/String;

.field public final g:I

.field public final h:Ljava/lang/String;

.field public i:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    new-instance v0, Lcom/g/gysdk/a/ax;

    const-string v6, ""

    const-string v7, "0"

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    const-string v3, "\u672a\u77e5"

    const-string v4, ""

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v7}, Lcom/g/gysdk/a/ax;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/g/gysdk/a/ax;->a:Lcom/g/gysdk/a/ax;

    new-instance v1, Lcom/g/gysdk/a/ax;

    const-string v7, "CM"

    const-string v8, "1"

    const-string v2, "CM"

    const/4 v3, 0x1

    const-string v4, "\u4e2d\u56fd\u79fb\u52a8"

    const-string v5, "CM"

    const/4 v6, 0x1

    invoke-direct/range {v1 .. v8}, Lcom/g/gysdk/a/ax;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/g/gysdk/a/ax;->b:Lcom/g/gysdk/a/ax;

    new-instance v2, Lcom/g/gysdk/a/ax;

    const-string v8, "CU2"

    const-string v9, "5"

    const-string v3, "CU"

    const/4 v4, 0x2

    const-string v5, "\u4e2d\u56fd\u8054\u901a"

    const-string v6, "CU"

    const/4 v7, 0x2

    invoke-direct/range {v2 .. v9}, Lcom/g/gysdk/a/ax;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v2, Lcom/g/gysdk/a/ax;->c:Lcom/g/gysdk/a/ax;

    new-instance v3, Lcom/g/gysdk/a/ax;

    const-string v9, "CT"

    const-string v10, "3"

    const-string v4, "CT"

    const/4 v5, 0x3

    const-string v6, "\u4e2d\u56fd\u7535\u4fe1"

    const-string v7, "CT"

    const/4 v8, 0x3

    invoke-direct/range {v3 .. v10}, Lcom/g/gysdk/a/ax;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v3, Lcom/g/gysdk/a/ax;->d:Lcom/g/gysdk/a/ax;

    const/4 v4, 0x4

    new-array v4, v4, [Lcom/g/gysdk/a/ax;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    const/4 v0, 0x1

    aput-object v1, v4, v0

    const/4 v0, 0x2

    aput-object v2, v4, v0

    const/4 v0, 0x3

    aput-object v3, v4, v0

    sput-object v4, Lcom/g/gysdk/a/ax;->j:[Lcom/g/gysdk/a/ax;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/g/gysdk/a/ax;->e:Ljava/lang/String;

    iput-object p4, p0, Lcom/g/gysdk/a/ax;->f:Ljava/lang/String;

    iput p5, p0, Lcom/g/gysdk/a/ax;->g:I

    iput-object p6, p0, Lcom/g/gysdk/a/ax;->h:Ljava/lang/String;

    iput-object p7, p0, Lcom/g/gysdk/a/ax;->i:Ljava/lang/String;

    return-void
.end method

.method public static a(I)Lcom/g/gysdk/a/ax;
    .locals 1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    sget-object p0, Lcom/g/gysdk/a/ax;->a:Lcom/g/gysdk/a/ax;

    return-object p0

    :cond_0
    sget-object p0, Lcom/g/gysdk/a/ax;->d:Lcom/g/gysdk/a/ax;

    return-object p0

    :cond_1
    sget-object p0, Lcom/g/gysdk/a/ax;->c:Lcom/g/gysdk/a/ax;

    return-object p0

    :cond_2
    sget-object p0, Lcom/g/gysdk/a/ax;->b:Lcom/g/gysdk/a/ax;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/g/gysdk/a/ax;
    .locals 1

    const-class v0, Lcom/g/gysdk/a/ax;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/g/gysdk/a/ax;

    return-object p0
.end method

.method public static values()[Lcom/g/gysdk/a/ax;
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/ax;->j:[Lcom/g/gysdk/a/ax;

    invoke-virtual {v0}, [Lcom/g/gysdk/a/ax;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/g/gysdk/a/ax;

    return-object v0
.end method


# virtual methods
.method public a()I
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/ax;->c:Lcom/g/gysdk/a/ax;

    if-ne p0, v0, :cond_0

    const/4 v0, 0x6

    return v0

    :cond_0
    sget-object v0, Lcom/g/gysdk/a/ax;->d:Lcom/g/gysdk/a/ax;

    if-ne p0, v0, :cond_1

    const/4 v0, 0x5

    return v0

    :cond_1
    const/4 v0, -0x1

    return v0
.end method
