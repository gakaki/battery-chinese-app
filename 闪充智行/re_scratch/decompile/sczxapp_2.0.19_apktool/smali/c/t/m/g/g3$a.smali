.class public final enum Lc/t/m/g/g3$a;
.super Ljava/lang/Enum;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/g3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lc/t/m/g/g3$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lc/t/m/g/g3$a;

.field public static final enum b:Lc/t/m/g/g3$a;

.field public static final enum c:Lc/t/m/g/g3$a;

.field public static final enum d:Lc/t/m/g/g3$a;

.field public static final enum e:Lc/t/m/g/g3$a;

.field public static final synthetic f:[Lc/t/m/g/g3$a;


# direct methods
.method public static constructor <clinit>()V
    .locals 11

    .line 1
    new-instance v0, Lc/t/m/g/g3$a;

    const-string v1, "CORELOG"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lc/t/m/g/g3$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lc/t/m/g/g3$a;->a:Lc/t/m/g/g3$a;

    new-instance v1, Lc/t/m/g/g3$a;

    const-string v3, "PRELOCREQ"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lc/t/m/g/g3$a;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lc/t/m/g/g3$a;->b:Lc/t/m/g/g3$a;

    new-instance v3, Lc/t/m/g/g3$a;

    const-string v5, "FORMALLOCREQ"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lc/t/m/g/g3$a;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lc/t/m/g/g3$a;->c:Lc/t/m/g/g3$a;

    new-instance v5, Lc/t/m/g/g3$a;

    const-string v7, "MONTIOR"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lc/t/m/g/g3$a;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lc/t/m/g/g3$a;->d:Lc/t/m/g/g3$a;

    new-instance v7, Lc/t/m/g/g3$a;

    const-string v9, "CORSSDK"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lc/t/m/g/g3$a;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lc/t/m/g/g3$a;->e:Lc/t/m/g/g3$a;

    const/4 v9, 0x5

    .line 2
    new-array v9, v9, [Lc/t/m/g/g3$a;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    sput-object v9, Lc/t/m/g/g3$a;->f:[Lc/t/m/g/g3$a;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lc/t/m/g/g3$a;
    .locals 1

    .line 1
    const-class v0, Lc/t/m/g/g3$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lc/t/m/g/g3$a;

    return-object p0
.end method

.method public static values()[Lc/t/m/g/g3$a;
    .locals 1

    .line 1
    sget-object v0, Lc/t/m/g/g3$a;->f:[Lc/t/m/g/g3$a;

    invoke-virtual {v0}, [Lc/t/m/g/g3$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lc/t/m/g/g3$a;

    return-object v0
.end method
