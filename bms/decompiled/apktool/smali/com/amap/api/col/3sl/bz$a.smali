.class public final enum Lcom/amap/api/col/3sl/bz$a;
.super Ljava/lang/Enum;
.source "IDownloadListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/bz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/amap/api/col/3sl/bz$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/amap/api/col/3sl/bz$a;

.field public static final enum b:Lcom/amap/api/col/3sl/bz$a;

.field public static final enum c:Lcom/amap/api/col/3sl/bz$a;

.field public static final enum d:Lcom/amap/api/col/3sl/bz$a;

.field public static final enum e:Lcom/amap/api/col/3sl/bz$a;

.field private static final synthetic g:[Lcom/amap/api/col/3sl/bz$a;


# instance fields
.field private f:I


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 45
    new-instance v0, Lcom/amap/api/col/3sl/bz$a;

    const-string v1, "amap_exception"

    const/4 v2, 0x0

    const/4 v3, -0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/amap/api/col/3sl/bz$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/amap/api/col/3sl/bz$a;->a:Lcom/amap/api/col/3sl/bz$a;

    .line 49
    new-instance v1, Lcom/amap/api/col/3sl/bz$a;

    const-string v4, "network_exception"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v3}, Lcom/amap/api/col/3sl/bz$a;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/amap/api/col/3sl/bz$a;->b:Lcom/amap/api/col/3sl/bz$a;

    .line 54
    new-instance v3, Lcom/amap/api/col/3sl/bz$a;

    const-string v4, "file_io_exception"

    const/4 v6, 0x2

    invoke-direct {v3, v4, v6, v2}, Lcom/amap/api/col/3sl/bz$a;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/amap/api/col/3sl/bz$a;->c:Lcom/amap/api/col/3sl/bz$a;

    .line 59
    new-instance v4, Lcom/amap/api/col/3sl/bz$a;

    const-string v7, "success_no_exception"

    const/4 v8, 0x3

    invoke-direct {v4, v7, v8, v5}, Lcom/amap/api/col/3sl/bz$a;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/amap/api/col/3sl/bz$a;->d:Lcom/amap/api/col/3sl/bz$a;

    .line 64
    new-instance v7, Lcom/amap/api/col/3sl/bz$a;

    const-string v9, "cancel_no_exception"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10, v6}, Lcom/amap/api/col/3sl/bz$a;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lcom/amap/api/col/3sl/bz$a;->e:Lcom/amap/api/col/3sl/bz$a;

    const/4 v9, 0x5

    new-array v9, v9, [Lcom/amap/api/col/3sl/bz$a;

    aput-object v0, v9, v2

    aput-object v1, v9, v5

    aput-object v3, v9, v6

    aput-object v4, v9, v8

    aput-object v7, v9, v10

    sput-object v9, Lcom/amap/api/col/3sl/bz$a;->g:[Lcom/amap/api/col/3sl/bz$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 70
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/amap/api/col/3sl/bz$a;->f:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/amap/api/col/3sl/bz$a;
    .locals 1

    const-class v0, Lcom/amap/api/col/3sl/bz$a;

    .line 41
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/amap/api/col/3sl/bz$a;

    return-object p0
.end method

.method public static values()[Lcom/amap/api/col/3sl/bz$a;
    .locals 1

    sget-object v0, Lcom/amap/api/col/3sl/bz$a;->g:[Lcom/amap/api/col/3sl/bz$a;

    .line 41
    invoke-virtual {v0}, [Lcom/amap/api/col/3sl/bz$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/amap/api/col/3sl/bz$a;

    return-object v0
.end method
