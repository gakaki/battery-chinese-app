.class public final enum Lcom/amap/api/col/3sl/cy;
.super Ljava/lang/Enum;
.source "StyleElementType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/amap/api/col/3sl/cy;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/amap/api/col/3sl/cy;

.field public static final enum b:Lcom/amap/api/col/3sl/cy;

.field public static final enum c:Lcom/amap/api/col/3sl/cy;

.field public static final enum d:Lcom/amap/api/col/3sl/cy;

.field public static final enum e:Lcom/amap/api/col/3sl/cy;

.field public static final enum f:Lcom/amap/api/col/3sl/cy;

.field public static final enum g:Lcom/amap/api/col/3sl/cy;

.field public static final enum h:Lcom/amap/api/col/3sl/cy;

.field public static final enum i:Lcom/amap/api/col/3sl/cy;

.field public static final enum j:Lcom/amap/api/col/3sl/cy;

.field public static final enum k:Lcom/amap/api/col/3sl/cy;

.field public static final enum l:Lcom/amap/api/col/3sl/cy;

.field private static final synthetic o:[Lcom/amap/api/col/3sl/cy;


# instance fields
.field private m:Ljava/lang/String;

.field private n:I


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 19
    new-instance v0, Lcom/amap/api/col/3sl/cy;

    const-string v1, "labels.text.fill"

    const-string v2, "STYLE_ELEMENT_LABELFILL_OLD"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1, v3}, Lcom/amap/api/col/3sl/cy;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/amap/api/col/3sl/cy;->a:Lcom/amap/api/col/3sl/cy;

    .line 23
    new-instance v1, Lcom/amap/api/col/3sl/cy;

    const-string v2, "labels.text.stroke"

    const-string v4, "STYLE_ELEMENT_LABELSTROKE_OLD"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2, v5}, Lcom/amap/api/col/3sl/cy;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v1, Lcom/amap/api/col/3sl/cy;->b:Lcom/amap/api/col/3sl/cy;

    .line 27
    new-instance v2, Lcom/amap/api/col/3sl/cy;

    const-string v4, "geometry.stroke"

    const-string v6, "STYLE_ELEMENT_GEOMETRYSTROKE_OLD"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4, v7}, Lcom/amap/api/col/3sl/cy;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v2, Lcom/amap/api/col/3sl/cy;->c:Lcom/amap/api/col/3sl/cy;

    .line 31
    new-instance v4, Lcom/amap/api/col/3sl/cy;

    const-string v6, "geometry.fill"

    const-string v8, "STYLE_ELEMENT_GEOMETRYFILL_OLD"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6, v9}, Lcom/amap/api/col/3sl/cy;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lcom/amap/api/col/3sl/cy;->d:Lcom/amap/api/col/3sl/cy;

    .line 36
    new-instance v6, Lcom/amap/api/col/3sl/cy;

    const-string v8, "textFillColor"

    const-string v10, "STYLE_ELEMENT_LABELFILL"

    const/4 v11, 0x4

    invoke-direct {v6, v10, v11, v8, v3}, Lcom/amap/api/col/3sl/cy;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v6, Lcom/amap/api/col/3sl/cy;->e:Lcom/amap/api/col/3sl/cy;

    .line 40
    new-instance v8, Lcom/amap/api/col/3sl/cy;

    const-string v10, "textStrokeColor"

    const-string v12, "STYLE_ELEMENT_LABELSTROKE"

    const/4 v13, 0x5

    invoke-direct {v8, v12, v13, v10, v5}, Lcom/amap/api/col/3sl/cy;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v8, Lcom/amap/api/col/3sl/cy;->f:Lcom/amap/api/col/3sl/cy;

    .line 44
    new-instance v10, Lcom/amap/api/col/3sl/cy;

    const-string v12, "strokeColor"

    const-string v14, "STYLE_ELEMENT_GEOMETRYSTROKE"

    const/4 v15, 0x6

    invoke-direct {v10, v14, v15, v12, v7}, Lcom/amap/api/col/3sl/cy;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v10, Lcom/amap/api/col/3sl/cy;->g:Lcom/amap/api/col/3sl/cy;

    .line 48
    new-instance v12, Lcom/amap/api/col/3sl/cy;

    const-string v14, "fillColor"

    const-string v15, "STYLE_ELEMENT_GEOMETRYFILL"

    const/4 v7, 0x7

    invoke-direct {v12, v15, v7, v14, v9}, Lcom/amap/api/col/3sl/cy;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v12, Lcom/amap/api/col/3sl/cy;->h:Lcom/amap/api/col/3sl/cy;

    .line 52
    new-instance v14, Lcom/amap/api/col/3sl/cy;

    const-string v15, "color"

    const-string v7, "STYLE_ELEMENT_GEOMETRYFILL1"

    const/16 v5, 0x8

    invoke-direct {v14, v7, v5, v15, v9}, Lcom/amap/api/col/3sl/cy;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v14, Lcom/amap/api/col/3sl/cy;->i:Lcom/amap/api/col/3sl/cy;

    .line 56
    new-instance v7, Lcom/amap/api/col/3sl/cy;

    const-string v15, "textureName"

    const-string v5, "STYLE_ELEMENT_GEOMETRYFILL2"

    const/16 v3, 0x9

    invoke-direct {v7, v5, v3, v15, v9}, Lcom/amap/api/col/3sl/cy;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v7, Lcom/amap/api/col/3sl/cy;->j:Lcom/amap/api/col/3sl/cy;

    .line 60
    new-instance v5, Lcom/amap/api/col/3sl/cy;

    const-string v15, "backgroundColor"

    const-string v3, "STYLE_ELEMENT_BACKGROUNDFILL"

    const/16 v9, 0xa

    invoke-direct {v5, v3, v9, v15, v11}, Lcom/amap/api/col/3sl/cy;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v5, Lcom/amap/api/col/3sl/cy;->k:Lcom/amap/api/col/3sl/cy;

    .line 64
    new-instance v3, Lcom/amap/api/col/3sl/cy;

    const-string v15, "visible"

    const-string v9, "STYLE_ELEMENT_VISIBLE"

    const/16 v11, 0xb

    invoke-direct {v3, v9, v11, v15, v13}, Lcom/amap/api/col/3sl/cy;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v3, Lcom/amap/api/col/3sl/cy;->l:Lcom/amap/api/col/3sl/cy;

    const/16 v9, 0xc

    new-array v9, v9, [Lcom/amap/api/col/3sl/cy;

    const/4 v15, 0x0

    aput-object v0, v9, v15

    const/4 v0, 0x1

    aput-object v1, v9, v0

    const/4 v0, 0x2

    aput-object v2, v9, v0

    const/4 v0, 0x3

    aput-object v4, v9, v0

    const/4 v0, 0x4

    aput-object v6, v9, v0

    aput-object v8, v9, v13

    const/4 v0, 0x6

    aput-object v10, v9, v0

    const/4 v0, 0x7

    aput-object v12, v9, v0

    const/16 v0, 0x8

    aput-object v14, v9, v0

    const/16 v0, 0x9

    aput-object v7, v9, v0

    const/16 v0, 0xa

    aput-object v5, v9, v0

    aput-object v3, v9, v11

    sput-object v9, Lcom/amap/api/col/3sl/cy;->o:[Lcom/amap/api/col/3sl/cy;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 69
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/amap/api/col/3sl/cy;->m:Ljava/lang/String;

    iput p4, p0, Lcom/amap/api/col/3sl/cy;->n:I

    return-void
.end method

.method public static a(Ljava/lang/String;)I
    .locals 5

    .line 97
    invoke-static {}, Lcom/amap/api/col/3sl/cy;->values()[Lcom/amap/api/col/3sl/cy;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 98
    invoke-direct {v3}, Lcom/amap/api/col/3sl/cy;->a()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 99
    iget p0, v3, Lcom/amap/api/col/3sl/cy;->n:I

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private a()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/cy;->m:Ljava/lang/String;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/amap/api/col/3sl/cy;
    .locals 1

    const-class v0, Lcom/amap/api/col/3sl/cy;

    .line 14
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/amap/api/col/3sl/cy;

    return-object p0
.end method

.method public static values()[Lcom/amap/api/col/3sl/cy;
    .locals 1

    sget-object v0, Lcom/amap/api/col/3sl/cy;->o:[Lcom/amap/api/col/3sl/cy;

    .line 14
    invoke-virtual {v0}, [Lcom/amap/api/col/3sl/cy;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/amap/api/col/3sl/cy;

    return-object v0
.end method
