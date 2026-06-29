.class public final enum Lcom/amap/api/col/3l/fr$b;
.super Ljava/lang/Enum;
.source "Privacy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/fr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/amap/api/col/3l/fr$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/amap/api/col/3l/fr$b;

.field public static final enum b:Lcom/amap/api/col/3l/fr$b;

.field public static final enum c:Lcom/amap/api/col/3l/fr$b;

.field private static final synthetic e:[Lcom/amap/api/col/3l/fr$b;


# instance fields
.field private d:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 48
    new-instance v0, Lcom/amap/api/col/3l/fr$b;

    const/4 v1, 0x0

    const-string v2, "Unknow"

    const/4 v3, -0x1

    invoke-direct {v0, v2, v1, v3}, Lcom/amap/api/col/3l/fr$b;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/amap/api/col/3l/fr$b;->a:Lcom/amap/api/col/3l/fr$b;

    .line 49
    new-instance v0, Lcom/amap/api/col/3l/fr$b;

    const/4 v2, 0x1

    const-string v3, "NotContain"

    invoke-direct {v0, v3, v2, v1}, Lcom/amap/api/col/3l/fr$b;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/amap/api/col/3l/fr$b;->b:Lcom/amap/api/col/3l/fr$b;

    .line 50
    new-instance v0, Lcom/amap/api/col/3l/fr$b;

    const/4 v3, 0x2

    const-string v4, "DidContain"

    invoke-direct {v0, v4, v3, v2}, Lcom/amap/api/col/3l/fr$b;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/amap/api/col/3l/fr$b;->c:Lcom/amap/api/col/3l/fr$b;

    const/4 v4, 0x3

    new-array v4, v4, [Lcom/amap/api/col/3l/fr$b;

    .line 47
    sget-object v5, Lcom/amap/api/col/3l/fr$b;->a:Lcom/amap/api/col/3l/fr$b;

    aput-object v5, v4, v1

    sget-object v1, Lcom/amap/api/col/3l/fr$b;->b:Lcom/amap/api/col/3l/fr$b;

    aput-object v1, v4, v2

    aput-object v0, v4, v3

    sput-object v4, Lcom/amap/api/col/3l/fr$b;->e:[Lcom/amap/api/col/3l/fr$b;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 54
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 55
    iput p3, p0, Lcom/amap/api/col/3l/fr$b;->d:I

    return-void
.end method

.method public static a(I)Lcom/amap/api/col/3l/fr$b;
    .locals 1

    .line 63
    sget-object v0, Lcom/amap/api/col/3l/fr$b;->b:Lcom/amap/api/col/3l/fr$b;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/fr$b;->a()I

    move-result v0

    if-ne p0, v0, :cond_0

    .line 64
    sget-object p0, Lcom/amap/api/col/3l/fr$b;->b:Lcom/amap/api/col/3l/fr$b;

    return-object p0

    .line 65
    :cond_0
    sget-object v0, Lcom/amap/api/col/3l/fr$b;->c:Lcom/amap/api/col/3l/fr$b;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/fr$b;->a()I

    move-result v0

    if-ne p0, v0, :cond_1

    .line 66
    sget-object p0, Lcom/amap/api/col/3l/fr$b;->c:Lcom/amap/api/col/3l/fr$b;

    return-object p0

    .line 69
    :cond_1
    sget-object p0, Lcom/amap/api/col/3l/fr$b;->a:Lcom/amap/api/col/3l/fr$b;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/amap/api/col/3l/fr$b;
    .locals 1

    .line 47
    const-class v0, Lcom/amap/api/col/3l/fr$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/amap/api/col/3l/fr$b;

    return-object p0
.end method

.method public static values()[Lcom/amap/api/col/3l/fr$b;
    .locals 1

    .line 47
    sget-object v0, Lcom/amap/api/col/3l/fr$b;->e:[Lcom/amap/api/col/3l/fr$b;

    invoke-virtual {v0}, [Lcom/amap/api/col/3l/fr$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/amap/api/col/3l/fr$b;

    return-object v0
.end method


# virtual methods
.method public final a()I
    .locals 1

    .line 59
    iget v0, p0, Lcom/amap/api/col/3l/fr$b;->d:I

    return v0
.end method
