.class public final enum Lcom/amap/api/maps/model/ImageOptions$ShapeType;
.super Ljava/lang/Enum;
.source "ImageOptions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/maps/model/ImageOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ShapeType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/amap/api/maps/model/ImageOptions$ShapeType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/amap/api/maps/model/ImageOptions$ShapeType;

.field public static final enum CIRCLE:Lcom/amap/api/maps/model/ImageOptions$ShapeType;

.field public static final enum DEFAULT:Lcom/amap/api/maps/model/ImageOptions$ShapeType;

.field public static final enum TEXT:Lcom/amap/api/maps/model/ImageOptions$ShapeType;


# instance fields
.field private index:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 9
    new-instance v0, Lcom/amap/api/maps/model/ImageOptions$ShapeType;

    const/4 v1, 0x0

    const-string v2, "DEFAULT"

    invoke-direct {v0, v2, v1, v1}, Lcom/amap/api/maps/model/ImageOptions$ShapeType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/amap/api/maps/model/ImageOptions$ShapeType;->DEFAULT:Lcom/amap/api/maps/model/ImageOptions$ShapeType;

    .line 11
    new-instance v0, Lcom/amap/api/maps/model/ImageOptions$ShapeType;

    const/4 v2, 0x1

    const-string v3, "CIRCLE"

    invoke-direct {v0, v3, v2, v2}, Lcom/amap/api/maps/model/ImageOptions$ShapeType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/amap/api/maps/model/ImageOptions$ShapeType;->CIRCLE:Lcom/amap/api/maps/model/ImageOptions$ShapeType;

    .line 13
    new-instance v0, Lcom/amap/api/maps/model/ImageOptions$ShapeType;

    const/4 v3, 0x2

    const-string v4, "TEXT"

    invoke-direct {v0, v4, v3, v3}, Lcom/amap/api/maps/model/ImageOptions$ShapeType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/amap/api/maps/model/ImageOptions$ShapeType;->TEXT:Lcom/amap/api/maps/model/ImageOptions$ShapeType;

    const/4 v4, 0x3

    new-array v4, v4, [Lcom/amap/api/maps/model/ImageOptions$ShapeType;

    .line 7
    sget-object v5, Lcom/amap/api/maps/model/ImageOptions$ShapeType;->DEFAULT:Lcom/amap/api/maps/model/ImageOptions$ShapeType;

    aput-object v5, v4, v1

    sget-object v1, Lcom/amap/api/maps/model/ImageOptions$ShapeType;->CIRCLE:Lcom/amap/api/maps/model/ImageOptions$ShapeType;

    aput-object v1, v4, v2

    aput-object v0, v4, v3

    sput-object v4, Lcom/amap/api/maps/model/ImageOptions$ShapeType;->$VALUES:[Lcom/amap/api/maps/model/ImageOptions$ShapeType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 17
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 18
    iput p3, p0, Lcom/amap/api/maps/model/ImageOptions$ShapeType;->index:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/amap/api/maps/model/ImageOptions$ShapeType;
    .locals 1

    .line 7
    const-class v0, Lcom/amap/api/maps/model/ImageOptions$ShapeType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/amap/api/maps/model/ImageOptions$ShapeType;

    return-object p0
.end method

.method public static values()[Lcom/amap/api/maps/model/ImageOptions$ShapeType;
    .locals 1

    .line 7
    sget-object v0, Lcom/amap/api/maps/model/ImageOptions$ShapeType;->$VALUES:[Lcom/amap/api/maps/model/ImageOptions$ShapeType;

    invoke-virtual {v0}, [Lcom/amap/api/maps/model/ImageOptions$ShapeType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/amap/api/maps/model/ImageOptions$ShapeType;

    return-object v0
.end method


# virtual methods
.method public final value()I
    .locals 1

    .line 21
    iget v0, p0, Lcom/amap/api/maps/model/ImageOptions$ShapeType;->index:I

    return v0
.end method
