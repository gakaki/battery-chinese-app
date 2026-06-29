.class public final enum Lcom/zyao89/view/zloading/Z_TYPE;
.super Ljava/lang/Enum;
.source "Z_TYPE.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/zyao89/view/zloading/Z_TYPE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/zyao89/view/zloading/Z_TYPE;

.field public static final enum CHART_RECT:Lcom/zyao89/view/zloading/Z_TYPE;

.field public static final enum CIRCLE:Lcom/zyao89/view/zloading/Z_TYPE;

.field public static final enum CIRCLE_CLOCK:Lcom/zyao89/view/zloading/Z_TYPE;

.field public static final enum DOUBLE_CIRCLE:Lcom/zyao89/view/zloading/Z_TYPE;

.field public static final enum ELASTIC_BALL:Lcom/zyao89/view/zloading/Z_TYPE;

.field public static final enum INFECTION_BALL:Lcom/zyao89/view/zloading/Z_TYPE;

.field public static final enum INTERTWINE:Lcom/zyao89/view/zloading/Z_TYPE;

.field public static final enum LEAF_ROTATE:Lcom/zyao89/view/zloading/Z_TYPE;

.field public static final enum MUSIC_PATH:Lcom/zyao89/view/zloading/Z_TYPE;

.field public static final enum PAC_MAN:Lcom/zyao89/view/zloading/Z_TYPE;

.field public static final enum ROTATE_CIRCLE:Lcom/zyao89/view/zloading/Z_TYPE;

.field public static final enum SEARCH_PATH:Lcom/zyao89/view/zloading/Z_TYPE;

.field public static final enum SINGLE_CIRCLE:Lcom/zyao89/view/zloading/Z_TYPE;

.field public static final enum SNAKE_CIRCLE:Lcom/zyao89/view/zloading/Z_TYPE;

.field public static final enum STAIRS_PATH:Lcom/zyao89/view/zloading/Z_TYPE;

.field public static final enum STAIRS_RECT:Lcom/zyao89/view/zloading/Z_TYPE;

.field public static final enum STAR_LOADING:Lcom/zyao89/view/zloading/Z_TYPE;

.field public static final enum TEXT:Lcom/zyao89/view/zloading/Z_TYPE;


# instance fields
.field private final mBuilderClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 30
    new-instance v0, Lcom/zyao89/view/zloading/Z_TYPE;

    const-class v1, Lcom/zyao89/view/zloading/clock/CircleBuilder;

    const/4 v2, 0x0

    const-string v3, "CIRCLE"

    invoke-direct {v0, v3, v2, v1}, Lcom/zyao89/view/zloading/Z_TYPE;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v0, Lcom/zyao89/view/zloading/Z_TYPE;->CIRCLE:Lcom/zyao89/view/zloading/Z_TYPE;

    .line 31
    new-instance v0, Lcom/zyao89/view/zloading/Z_TYPE;

    const-class v1, Lcom/zyao89/view/zloading/clock/ClockBuilder;

    const/4 v3, 0x1

    const-string v4, "CIRCLE_CLOCK"

    invoke-direct {v0, v4, v3, v1}, Lcom/zyao89/view/zloading/Z_TYPE;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v0, Lcom/zyao89/view/zloading/Z_TYPE;->CIRCLE_CLOCK:Lcom/zyao89/view/zloading/Z_TYPE;

    .line 32
    new-instance v0, Lcom/zyao89/view/zloading/Z_TYPE;

    const-class v1, Lcom/zyao89/view/zloading/star/StarBuilder;

    const/4 v4, 0x2

    const-string v5, "STAR_LOADING"

    invoke-direct {v0, v5, v4, v1}, Lcom/zyao89/view/zloading/Z_TYPE;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v0, Lcom/zyao89/view/zloading/Z_TYPE;->STAR_LOADING:Lcom/zyao89/view/zloading/Z_TYPE;

    .line 33
    new-instance v0, Lcom/zyao89/view/zloading/Z_TYPE;

    const-class v1, Lcom/zyao89/view/zloading/star/LeafBuilder;

    const/4 v5, 0x3

    const-string v6, "LEAF_ROTATE"

    invoke-direct {v0, v6, v5, v1}, Lcom/zyao89/view/zloading/Z_TYPE;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v0, Lcom/zyao89/view/zloading/Z_TYPE;->LEAF_ROTATE:Lcom/zyao89/view/zloading/Z_TYPE;

    .line 34
    new-instance v0, Lcom/zyao89/view/zloading/Z_TYPE;

    const-class v1, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;

    const/4 v6, 0x4

    const-string v7, "DOUBLE_CIRCLE"

    invoke-direct {v0, v7, v6, v1}, Lcom/zyao89/view/zloading/Z_TYPE;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v0, Lcom/zyao89/view/zloading/Z_TYPE;->DOUBLE_CIRCLE:Lcom/zyao89/view/zloading/Z_TYPE;

    .line 35
    new-instance v0, Lcom/zyao89/view/zloading/Z_TYPE;

    const-class v1, Lcom/zyao89/view/zloading/circle/PacManBuilder;

    const/4 v7, 0x5

    const-string v8, "PAC_MAN"

    invoke-direct {v0, v8, v7, v1}, Lcom/zyao89/view/zloading/Z_TYPE;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v0, Lcom/zyao89/view/zloading/Z_TYPE;->PAC_MAN:Lcom/zyao89/view/zloading/Z_TYPE;

    .line 36
    new-instance v0, Lcom/zyao89/view/zloading/Z_TYPE;

    const-class v1, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;

    const/4 v8, 0x6

    const-string v9, "ELASTIC_BALL"

    invoke-direct {v0, v9, v8, v1}, Lcom/zyao89/view/zloading/Z_TYPE;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v0, Lcom/zyao89/view/zloading/Z_TYPE;->ELASTIC_BALL:Lcom/zyao89/view/zloading/Z_TYPE;

    .line 37
    new-instance v0, Lcom/zyao89/view/zloading/Z_TYPE;

    const-class v1, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;

    const/4 v9, 0x7

    const-string v10, "INFECTION_BALL"

    invoke-direct {v0, v10, v9, v1}, Lcom/zyao89/view/zloading/Z_TYPE;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v0, Lcom/zyao89/view/zloading/Z_TYPE;->INFECTION_BALL:Lcom/zyao89/view/zloading/Z_TYPE;

    .line 38
    new-instance v0, Lcom/zyao89/view/zloading/Z_TYPE;

    const-class v1, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;

    const/16 v10, 0x8

    const-string v11, "INTERTWINE"

    invoke-direct {v0, v11, v10, v1}, Lcom/zyao89/view/zloading/Z_TYPE;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v0, Lcom/zyao89/view/zloading/Z_TYPE;->INTERTWINE:Lcom/zyao89/view/zloading/Z_TYPE;

    .line 39
    new-instance v0, Lcom/zyao89/view/zloading/Z_TYPE;

    const-class v1, Lcom/zyao89/view/zloading/text/TextBuilder;

    const/16 v11, 0x9

    const-string v12, "TEXT"

    invoke-direct {v0, v12, v11, v1}, Lcom/zyao89/view/zloading/Z_TYPE;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v0, Lcom/zyao89/view/zloading/Z_TYPE;->TEXT:Lcom/zyao89/view/zloading/Z_TYPE;

    .line 40
    new-instance v0, Lcom/zyao89/view/zloading/Z_TYPE;

    const-class v1, Lcom/zyao89/view/zloading/path/SearchPathBuilder;

    const/16 v12, 0xa

    const-string v13, "SEARCH_PATH"

    invoke-direct {v0, v13, v12, v1}, Lcom/zyao89/view/zloading/Z_TYPE;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v0, Lcom/zyao89/view/zloading/Z_TYPE;->SEARCH_PATH:Lcom/zyao89/view/zloading/Z_TYPE;

    .line 41
    new-instance v0, Lcom/zyao89/view/zloading/Z_TYPE;

    const-class v1, Lcom/zyao89/view/zloading/circle/RotateCircleBuilder;

    const/16 v13, 0xb

    const-string v14, "ROTATE_CIRCLE"

    invoke-direct {v0, v14, v13, v1}, Lcom/zyao89/view/zloading/Z_TYPE;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v0, Lcom/zyao89/view/zloading/Z_TYPE;->ROTATE_CIRCLE:Lcom/zyao89/view/zloading/Z_TYPE;

    .line 42
    new-instance v0, Lcom/zyao89/view/zloading/Z_TYPE;

    const-class v1, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;

    const/16 v14, 0xc

    const-string v15, "SINGLE_CIRCLE"

    invoke-direct {v0, v15, v14, v1}, Lcom/zyao89/view/zloading/Z_TYPE;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v0, Lcom/zyao89/view/zloading/Z_TYPE;->SINGLE_CIRCLE:Lcom/zyao89/view/zloading/Z_TYPE;

    .line 43
    new-instance v0, Lcom/zyao89/view/zloading/Z_TYPE;

    const-class v1, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;

    const/16 v15, 0xd

    const-string v14, "SNAKE_CIRCLE"

    invoke-direct {v0, v14, v15, v1}, Lcom/zyao89/view/zloading/Z_TYPE;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v0, Lcom/zyao89/view/zloading/Z_TYPE;->SNAKE_CIRCLE:Lcom/zyao89/view/zloading/Z_TYPE;

    .line 44
    new-instance v0, Lcom/zyao89/view/zloading/Z_TYPE;

    const-class v1, Lcom/zyao89/view/zloading/path/StairsPathBuilder;

    const/16 v14, 0xe

    const-string v15, "STAIRS_PATH"

    invoke-direct {v0, v15, v14, v1}, Lcom/zyao89/view/zloading/Z_TYPE;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v0, Lcom/zyao89/view/zloading/Z_TYPE;->STAIRS_PATH:Lcom/zyao89/view/zloading/Z_TYPE;

    .line 45
    new-instance v0, Lcom/zyao89/view/zloading/Z_TYPE;

    const-class v1, Lcom/zyao89/view/zloading/path/MusicPathBuilder;

    const/16 v15, 0xf

    const-string v14, "MUSIC_PATH"

    invoke-direct {v0, v14, v15, v1}, Lcom/zyao89/view/zloading/Z_TYPE;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v0, Lcom/zyao89/view/zloading/Z_TYPE;->MUSIC_PATH:Lcom/zyao89/view/zloading/Z_TYPE;

    .line 46
    new-instance v0, Lcom/zyao89/view/zloading/Z_TYPE;

    const-class v1, Lcom/zyao89/view/zloading/rect/StairsRectBuilder;

    const/16 v14, 0x10

    const-string v15, "STAIRS_RECT"

    invoke-direct {v0, v15, v14, v1}, Lcom/zyao89/view/zloading/Z_TYPE;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v0, Lcom/zyao89/view/zloading/Z_TYPE;->STAIRS_RECT:Lcom/zyao89/view/zloading/Z_TYPE;

    .line 47
    new-instance v0, Lcom/zyao89/view/zloading/Z_TYPE;

    const-class v1, Lcom/zyao89/view/zloading/rect/ChartRectBuilder;

    const/16 v15, 0x11

    const-string v14, "CHART_RECT"

    invoke-direct {v0, v14, v15, v1}, Lcom/zyao89/view/zloading/Z_TYPE;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v0, Lcom/zyao89/view/zloading/Z_TYPE;->CHART_RECT:Lcom/zyao89/view/zloading/Z_TYPE;

    const/16 v1, 0x12

    new-array v1, v1, [Lcom/zyao89/view/zloading/Z_TYPE;

    .line 28
    sget-object v14, Lcom/zyao89/view/zloading/Z_TYPE;->CIRCLE:Lcom/zyao89/view/zloading/Z_TYPE;

    aput-object v14, v1, v2

    sget-object v2, Lcom/zyao89/view/zloading/Z_TYPE;->CIRCLE_CLOCK:Lcom/zyao89/view/zloading/Z_TYPE;

    aput-object v2, v1, v3

    sget-object v2, Lcom/zyao89/view/zloading/Z_TYPE;->STAR_LOADING:Lcom/zyao89/view/zloading/Z_TYPE;

    aput-object v2, v1, v4

    sget-object v2, Lcom/zyao89/view/zloading/Z_TYPE;->LEAF_ROTATE:Lcom/zyao89/view/zloading/Z_TYPE;

    aput-object v2, v1, v5

    sget-object v2, Lcom/zyao89/view/zloading/Z_TYPE;->DOUBLE_CIRCLE:Lcom/zyao89/view/zloading/Z_TYPE;

    aput-object v2, v1, v6

    sget-object v2, Lcom/zyao89/view/zloading/Z_TYPE;->PAC_MAN:Lcom/zyao89/view/zloading/Z_TYPE;

    aput-object v2, v1, v7

    sget-object v2, Lcom/zyao89/view/zloading/Z_TYPE;->ELASTIC_BALL:Lcom/zyao89/view/zloading/Z_TYPE;

    aput-object v2, v1, v8

    sget-object v2, Lcom/zyao89/view/zloading/Z_TYPE;->INFECTION_BALL:Lcom/zyao89/view/zloading/Z_TYPE;

    aput-object v2, v1, v9

    sget-object v2, Lcom/zyao89/view/zloading/Z_TYPE;->INTERTWINE:Lcom/zyao89/view/zloading/Z_TYPE;

    aput-object v2, v1, v10

    sget-object v2, Lcom/zyao89/view/zloading/Z_TYPE;->TEXT:Lcom/zyao89/view/zloading/Z_TYPE;

    aput-object v2, v1, v11

    sget-object v2, Lcom/zyao89/view/zloading/Z_TYPE;->SEARCH_PATH:Lcom/zyao89/view/zloading/Z_TYPE;

    aput-object v2, v1, v12

    sget-object v2, Lcom/zyao89/view/zloading/Z_TYPE;->ROTATE_CIRCLE:Lcom/zyao89/view/zloading/Z_TYPE;

    aput-object v2, v1, v13

    sget-object v2, Lcom/zyao89/view/zloading/Z_TYPE;->SINGLE_CIRCLE:Lcom/zyao89/view/zloading/Z_TYPE;

    const/16 v3, 0xc

    aput-object v2, v1, v3

    sget-object v2, Lcom/zyao89/view/zloading/Z_TYPE;->SNAKE_CIRCLE:Lcom/zyao89/view/zloading/Z_TYPE;

    const/16 v3, 0xd

    aput-object v2, v1, v3

    sget-object v2, Lcom/zyao89/view/zloading/Z_TYPE;->STAIRS_PATH:Lcom/zyao89/view/zloading/Z_TYPE;

    const/16 v3, 0xe

    aput-object v2, v1, v3

    sget-object v2, Lcom/zyao89/view/zloading/Z_TYPE;->MUSIC_PATH:Lcom/zyao89/view/zloading/Z_TYPE;

    const/16 v3, 0xf

    aput-object v2, v1, v3

    sget-object v2, Lcom/zyao89/view/zloading/Z_TYPE;->STAIRS_RECT:Lcom/zyao89/view/zloading/Z_TYPE;

    const/16 v3, 0x10

    aput-object v2, v1, v3

    aput-object v0, v1, v15

    sput-object v1, Lcom/zyao89/view/zloading/Z_TYPE;->$VALUES:[Lcom/zyao89/view/zloading/Z_TYPE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 53
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 54
    iput-object p3, p0, Lcom/zyao89/view/zloading/Z_TYPE;->mBuilderClass:Ljava/lang/Class;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/zyao89/view/zloading/Z_TYPE;
    .locals 1

    .line 28
    const-class v0, Lcom/zyao89/view/zloading/Z_TYPE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/zyao89/view/zloading/Z_TYPE;

    return-object p0
.end method

.method public static values()[Lcom/zyao89/view/zloading/Z_TYPE;
    .locals 1

    .line 28
    sget-object v0, Lcom/zyao89/view/zloading/Z_TYPE;->$VALUES:[Lcom/zyao89/view/zloading/Z_TYPE;

    invoke-virtual {v0}, [Lcom/zyao89/view/zloading/Z_TYPE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/zyao89/view/zloading/Z_TYPE;

    return-object v0
.end method


# virtual methods
.method newInstance()Lcom/zyao89/view/zloading/ZLoadingBuilder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/zyao89/view/zloading/ZLoadingBuilder;",
            ">()TT;"
        }
    .end annotation

    .line 60
    :try_start_0
    iget-object v0, p0, Lcom/zyao89/view/zloading/Z_TYPE;->mBuilderClass:Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ZLoadingBuilder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 64
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method
