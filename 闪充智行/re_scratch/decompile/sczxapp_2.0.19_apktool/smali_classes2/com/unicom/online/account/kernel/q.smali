.class public final Lcom/unicom/online/account/kernel/q;
.super Ljava/lang/Object;


# static fields
.field private static a:Lcom/unicom/online/account/kernel/r;

.field private static b:Lcom/unicom/online/account/kernel/t;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lcom/unicom/online/account/kernel/r;->a()Lcom/unicom/online/account/kernel/r;

    move-result-object v0

    sput-object v0, Lcom/unicom/online/account/kernel/q;->a:Lcom/unicom/online/account/kernel/r;

    new-instance v0, Lcom/unicom/online/account/kernel/t;

    invoke-direct {v0}, Lcom/unicom/online/account/kernel/t;-><init>()V

    sput-object v0, Lcom/unicom/online/account/kernel/q;->b:Lcom/unicom/online/account/kernel/t;

    return-void
.end method

.method public static a([B[B)[B
    .locals 0

    invoke-static {p1, p0}, Lcom/unicom/online/account/kernel/r;->a([B[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static a([B[B[B)[B
    .locals 1

    const/4 v0, 0x1

    invoke-static {p1, p2, p0, v0}, Lcom/unicom/online/account/kernel/t;->a([B[B[BI)[B

    move-result-object p0

    return-object p0
.end method

.method public static b([B[B[B)[B
    .locals 1

    const/4 v0, 0x2

    invoke-static {p1, p2, p0, v0}, Lcom/unicom/online/account/kernel/t;->a([B[B[BI)[B

    move-result-object p0

    return-object p0
.end method
