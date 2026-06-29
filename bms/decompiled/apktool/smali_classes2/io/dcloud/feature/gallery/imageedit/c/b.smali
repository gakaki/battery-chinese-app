.class public final enum Lio/dcloud/feature/gallery/imageedit/c/b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/dcloud/feature/gallery/imageedit/c/b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lio/dcloud/feature/gallery/imageedit/c/b;

.field public static final enum b:Lio/dcloud/feature/gallery/imageedit/c/b;

.field public static final enum c:Lio/dcloud/feature/gallery/imageedit/c/b;

.field public static final enum d:Lio/dcloud/feature/gallery/imageedit/c/b;

.field private static final synthetic e:[Lio/dcloud/feature/gallery/imageedit/c/b;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lio/dcloud/feature/gallery/imageedit/c/b;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/dcloud/feature/gallery/imageedit/c/b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/dcloud/feature/gallery/imageedit/c/b;->a:Lio/dcloud/feature/gallery/imageedit/c/b;

    .line 2
    new-instance v0, Lio/dcloud/feature/gallery/imageedit/c/b;

    const-string v1, "DOODLE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lio/dcloud/feature/gallery/imageedit/c/b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/dcloud/feature/gallery/imageedit/c/b;->b:Lio/dcloud/feature/gallery/imageedit/c/b;

    .line 3
    new-instance v0, Lio/dcloud/feature/gallery/imageedit/c/b;

    const-string v1, "MOSAIC"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lio/dcloud/feature/gallery/imageedit/c/b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/dcloud/feature/gallery/imageedit/c/b;->c:Lio/dcloud/feature/gallery/imageedit/c/b;

    .line 4
    new-instance v0, Lio/dcloud/feature/gallery/imageedit/c/b;

    const-string v1, "CLIP"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lio/dcloud/feature/gallery/imageedit/c/b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/dcloud/feature/gallery/imageedit/c/b;->d:Lio/dcloud/feature/gallery/imageedit/c/b;

    .line 5
    invoke-static {}, Lio/dcloud/feature/gallery/imageedit/c/b;->a()[Lio/dcloud/feature/gallery/imageedit/c/b;

    move-result-object v0

    sput-object v0, Lio/dcloud/feature/gallery/imageedit/c/b;->e:[Lio/dcloud/feature/gallery/imageedit/c/b;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method private static synthetic a()[Lio/dcloud/feature/gallery/imageedit/c/b;
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Lio/dcloud/feature/gallery/imageedit/c/b;

    sget-object v1, Lio/dcloud/feature/gallery/imageedit/c/b;->a:Lio/dcloud/feature/gallery/imageedit/c/b;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lio/dcloud/feature/gallery/imageedit/c/b;->b:Lio/dcloud/feature/gallery/imageedit/c/b;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lio/dcloud/feature/gallery/imageedit/c/b;->c:Lio/dcloud/feature/gallery/imageedit/c/b;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lio/dcloud/feature/gallery/imageedit/c/b;->d:Lio/dcloud/feature/gallery/imageedit/c/b;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lio/dcloud/feature/gallery/imageedit/c/b;
    .locals 1

    const-class v0, Lio/dcloud/feature/gallery/imageedit/c/b;

    .line 1
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/dcloud/feature/gallery/imageedit/c/b;

    return-object p0
.end method

.method public static values()[Lio/dcloud/feature/gallery/imageedit/c/b;
    .locals 1

    sget-object v0, Lio/dcloud/feature/gallery/imageedit/c/b;->e:[Lio/dcloud/feature/gallery/imageedit/c/b;

    .line 1
    invoke-virtual {v0}, [Lio/dcloud/feature/gallery/imageedit/c/b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/dcloud/feature/gallery/imageedit/c/b;

    return-object v0
.end method
