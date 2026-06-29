.class public abstract Lc/t/m/g/p2;
.super Ljava/lang/Object;
.source "TML"


# static fields
.field public static a:Lc/t/m/g/p2;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lc/t/m/g/q2;

    invoke-direct {v0}, Lc/t/m/g/q2;-><init>()V

    sput-object v0, Lc/t/m/g/p2;->a:Lc/t/m/g/p2;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Lc/t/m/g/p2;
    .locals 1

    .line 1
    sget-object v0, Lc/t/m/g/p2;->a:Lc/t/m/g/p2;

    return-object v0
.end method


# virtual methods
.method public abstract a(Lc/t/m/g/g3$a;)Lc/t/m/g/h3;
.end method
