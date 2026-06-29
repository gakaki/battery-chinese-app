.class public Lc/t/m/g/x;
.super Lc/t/m/g/w;
.source "TML"


# static fields
.field public static a:[[D

.field public static b:[D


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x2

    .line 1
    new-array v0, v0, [I

    const/4 v1, 0x1

    const/16 v2, 0x8d

    aput v2, v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x3

    aput v2, v0, v1

    sget-object v1, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[D

    sput-object v0, Lc/t/m/g/x;->a:[[D

    .line 5
    new-array v0, v2, [D

    sput-object v0, Lc/t/m/g/x;->b:[D

    return-void
.end method
