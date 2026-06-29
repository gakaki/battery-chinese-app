.class public final enum Lcom/amap/api/col/3sl/iq$a;
.super Ljava/lang/Enum;
.source "Privacy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/iq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/amap/api/col/3sl/iq$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/amap/api/col/3sl/iq$a;

.field public static final enum b:Lcom/amap/api/col/3sl/iq$a;

.field public static final enum c:Lcom/amap/api/col/3sl/iq$a;

.field private static final synthetic e:[Lcom/amap/api/col/3sl/iq$a;


# instance fields
.field private d:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 74
    new-instance v0, Lcom/amap/api/col/3sl/iq$a;

    const/4 v1, -0x1

    const-string v2, "Unknow"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/amap/api/col/3sl/iq$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/amap/api/col/3sl/iq$a;->a:Lcom/amap/api/col/3sl/iq$a;

    .line 75
    new-instance v1, Lcom/amap/api/col/3sl/iq$a;

    const-string v2, "NotAgree"

    const/4 v4, 0x1

    invoke-direct {v1, v2, v4, v3}, Lcom/amap/api/col/3sl/iq$a;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/amap/api/col/3sl/iq$a;->b:Lcom/amap/api/col/3sl/iq$a;

    .line 76
    new-instance v2, Lcom/amap/api/col/3sl/iq$a;

    const-string v5, "DidAgree"

    const/4 v6, 0x2

    invoke-direct {v2, v5, v6, v4}, Lcom/amap/api/col/3sl/iq$a;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/amap/api/col/3sl/iq$a;->c:Lcom/amap/api/col/3sl/iq$a;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/amap/api/col/3sl/iq$a;

    aput-object v0, v5, v3

    aput-object v1, v5, v4

    aput-object v2, v5, v6

    sput-object v5, Lcom/amap/api/col/3sl/iq$a;->e:[Lcom/amap/api/col/3sl/iq$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 80
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/amap/api/col/3sl/iq$a;->d:I

    return-void
.end method

.method public static a(I)Lcom/amap/api/col/3sl/iq$a;
    .locals 2

    sget-object v0, Lcom/amap/api/col/3sl/iq$a;->b:Lcom/amap/api/col/3sl/iq$a;

    .line 89
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/iq$a;->a()I

    move-result v1

    if-ne p0, v1, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lcom/amap/api/col/3sl/iq$a;->c:Lcom/amap/api/col/3sl/iq$a;

    .line 91
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/iq$a;->a()I

    move-result v1

    if-ne p0, v1, :cond_1

    return-object v0

    :cond_1
    sget-object p0, Lcom/amap/api/col/3sl/iq$a;->a:Lcom/amap/api/col/3sl/iq$a;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/amap/api/col/3sl/iq$a;
    .locals 1

    const-class v0, Lcom/amap/api/col/3sl/iq$a;

    .line 73
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/amap/api/col/3sl/iq$a;

    return-object p0
.end method

.method public static values()[Lcom/amap/api/col/3sl/iq$a;
    .locals 1

    sget-object v0, Lcom/amap/api/col/3sl/iq$a;->e:[Lcom/amap/api/col/3sl/iq$a;

    .line 73
    invoke-virtual {v0}, [Lcom/amap/api/col/3sl/iq$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/amap/api/col/3sl/iq$a;

    return-object v0
.end method


# virtual methods
.method public final a()I
    .locals 1

    iget v0, p0, Lcom/amap/api/col/3sl/iq$a;->d:I

    return v0
.end method
