.class public Lcom/mtxny/ibms/Code;
.super Ljava/lang/Object;
.source "Code.java"


# static fields
.field private static final BASE_PADDING_LEFT:I = 0xa

.field private static final BASE_PADDING_TOP:I = 0xf

.field private static final CHARS:[C

.field private static final DEFAULT_CODE_LENGTH:I = 0x4

.field private static final DEFAULT_FONT_SIZE:I = 0x19

.field private static final DEFAULT_HEIGHT:I = 0x28

.field private static final DEFAULT_LINE_NUMBER:I = 0x5

.field private static final DEFAULT_WIDTH:I = 0x64

.field private static final RANGE_PADDING_LEFT:I = 0xf

.field private static final RANGE_PADDING_TOP:I = 0x14

.field private static bmpCode:Lcom/mtxny/ibms/Code;


# instance fields
.field private base_padding_left:I

.field private base_padding_top:I

.field private code:Ljava/lang/String;

.field private codeLength:I

.field private font_size:I

.field private height:I

.field private line_number:I

.field private padding_left:I

.field private padding_top:I

.field private random:Ljava/util/Random;

.field private range_padding_left:I

.field private range_padding_top:I

.field private width:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x3a

    new-array v0, v0, [C

    .line 13
    fill-array-data v0, :array_0

    sput-object v0, Lcom/mtxny/ibms/Code;->CHARS:[C

    return-void

    :array_0
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x61s
        0x62s
        0x63s
        0x64s
        0x65s
        0x66s
        0x67s
        0x68s
        0x6as
        0x6bs
        0x6ds
        0x6es
        0x70s
        0x71s
        0x72s
        0x73s
        0x74s
        0x75s
        0x76s
        0x77s
        0x78s
        0x79s
        0x7as
        0x41s
        0x42s
        0x43s
        0x44s
        0x45s
        0x46s
        0x47s
        0x48s
        0x49s
        0x4as
        0x4bs
        0x4cs
        0x4ds
        0x4es
        0x50s
        0x51s
        0x52s
        0x53s
        0x54s
        0x55s
        0x56s
        0x57s
        0x58s
        0x59s
        0x5as
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x64

    .line 30
    iput v0, p0, Lcom/mtxny/ibms/Code;->width:I

    const/16 v0, 0x28

    iput v0, p0, Lcom/mtxny/ibms/Code;->height:I

    const/16 v0, 0xa

    .line 31
    iput v0, p0, Lcom/mtxny/ibms/Code;->base_padding_left:I

    const/16 v0, 0xf

    iput v0, p0, Lcom/mtxny/ibms/Code;->range_padding_left:I

    iput v0, p0, Lcom/mtxny/ibms/Code;->base_padding_top:I

    const/16 v0, 0x14

    iput v0, p0, Lcom/mtxny/ibms/Code;->range_padding_top:I

    const/4 v0, 0x4

    .line 33
    iput v0, p0, Lcom/mtxny/ibms/Code;->codeLength:I

    const/4 v0, 0x5

    iput v0, p0, Lcom/mtxny/ibms/Code;->line_number:I

    const/16 v0, 0x19

    iput v0, p0, Lcom/mtxny/ibms/Code;->font_size:I

    .line 37
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/Code;->random:Ljava/util/Random;

    return-void
.end method

.method private createCode()Ljava/lang/String;
    .locals 5

    .line 83
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 84
    :goto_0
    iget v2, p0, Lcom/mtxny/ibms/Code;->codeLength:I

    if-ge v1, v2, :cond_0

    .line 85
    sget-object v2, Lcom/mtxny/ibms/Code;->CHARS:[C

    iget-object v3, p0, Lcom/mtxny/ibms/Code;->random:Ljava/util/Random;

    array-length v4, v2

    invoke-virtual {v3, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v3

    aget-char v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 87
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private drawLine(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 12

    .line 91
    invoke-direct {p0}, Lcom/mtxny/ibms/Code;->randomColor()I

    move-result v0

    .line 92
    iget-object v1, p0, Lcom/mtxny/ibms/Code;->random:Ljava/util/Random;

    iget v2, p0, Lcom/mtxny/ibms/Code;->width:I

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    .line 93
    iget-object v2, p0, Lcom/mtxny/ibms/Code;->random:Ljava/util/Random;

    iget v3, p0, Lcom/mtxny/ibms/Code;->height:I

    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    .line 94
    iget-object v3, p0, Lcom/mtxny/ibms/Code;->random:Ljava/util/Random;

    iget v4, p0, Lcom/mtxny/ibms/Code;->width:I

    invoke-virtual {v3, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v3

    .line 95
    iget-object v4, p0, Lcom/mtxny/ibms/Code;->random:Ljava/util/Random;

    iget v5, p0, Lcom/mtxny/ibms/Code;->height:I

    invoke-virtual {v4, v5}, Ljava/util/Random;->nextInt(I)I

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    .line 96
    invoke-virtual {p2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 97
    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v7, v1

    int-to-float v8, v2

    int-to-float v9, v3

    int-to-float v10, v4

    move-object v6, p1

    move-object v11, p2

    .line 99
    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public static getInstance()Lcom/mtxny/ibms/Code;
    .locals 1

    .line 40
    sget-object v0, Lcom/mtxny/ibms/Code;->bmpCode:Lcom/mtxny/ibms/Code;

    if-nez v0, :cond_0

    .line 41
    new-instance v0, Lcom/mtxny/ibms/Code;

    invoke-direct {v0}, Lcom/mtxny/ibms/Code;-><init>()V

    sput-object v0, Lcom/mtxny/ibms/Code;->bmpCode:Lcom/mtxny/ibms/Code;

    .line 42
    :cond_0
    sget-object v0, Lcom/mtxny/ibms/Code;->bmpCode:Lcom/mtxny/ibms/Code;

    return-object v0
.end method

.method private randomColor()I
    .locals 1

    const/4 v0, 0x1

    .line 103
    invoke-direct {p0, v0}, Lcom/mtxny/ibms/Code;->randomColor(I)I

    move-result v0

    return v0
.end method

.method private randomColor(I)I
    .locals 4

    .line 107
    iget-object v0, p0, Lcom/mtxny/ibms/Code;->random:Ljava/util/Random;

    const/16 v1, 0x100

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    div-int/2addr v0, p1

    .line 108
    iget-object v2, p0, Lcom/mtxny/ibms/Code;->random:Ljava/util/Random;

    invoke-virtual {v2, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    div-int/2addr v2, p1

    .line 109
    iget-object v3, p0, Lcom/mtxny/ibms/Code;->random:Ljava/util/Random;

    invoke-virtual {v3, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    div-int/2addr v1, p1

    .line 110
    invoke-static {v0, v2, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    return p1
.end method

.method private randomPadding()V
    .locals 4

    .line 125
    iget v0, p0, Lcom/mtxny/ibms/Code;->padding_left:I

    iget v1, p0, Lcom/mtxny/ibms/Code;->base_padding_left:I

    iget-object v2, p0, Lcom/mtxny/ibms/Code;->random:Ljava/util/Random;

    iget v3, p0, Lcom/mtxny/ibms/Code;->range_padding_left:I

    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    add-int/2addr v1, v2

    add-int/2addr v0, v1

    iput v0, p0, Lcom/mtxny/ibms/Code;->padding_left:I

    .line 126
    iget v0, p0, Lcom/mtxny/ibms/Code;->base_padding_top:I

    iget-object v1, p0, Lcom/mtxny/ibms/Code;->random:Ljava/util/Random;

    iget v2, p0, Lcom/mtxny/ibms/Code;->range_padding_top:I

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/mtxny/ibms/Code;->padding_top:I

    return-void
.end method

.method private randomTextStyle(Landroid/graphics/Paint;)V
    .locals 2

    .line 114
    invoke-direct {p0}, Lcom/mtxny/ibms/Code;->randomColor()I

    move-result v0

    .line 115
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 116
    iget-object v0, p0, Lcom/mtxny/ibms/Code;->random:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextBoolean()Z

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 117
    iget-object v0, p0, Lcom/mtxny/ibms/Code;->random:Ljava/util/Random;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    div-int/lit8 v0, v0, 0xa

    int-to-float v0, v0

    .line 118
    iget-object v1, p0, Lcom/mtxny/ibms/Code;->random:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextBoolean()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    neg-float v0, v0

    .line 119
    :goto_0
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextSkewX(F)V

    return-void
.end method


# virtual methods
.method public createBitmap()Landroid/graphics/Bitmap;
    .locals 8

    const/4 v0, 0x0

    .line 47
    iput v0, p0, Lcom/mtxny/ibms/Code;->padding_left:I

    .line 49
    iget v1, p0, Lcom/mtxny/ibms/Code;->width:I

    iget v2, p0, Lcom/mtxny/ibms/Code;->height:I

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 51
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 53
    invoke-direct {p0}, Lcom/mtxny/ibms/Code;->createCode()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/mtxny/ibms/Code;->code:Ljava/lang/String;

    const/4 v3, -0x1

    .line 55
    invoke-virtual {v2, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 57
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    const/4 v4, 0x1

    .line 58
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 60
    iget v4, p0, Lcom/mtxny/ibms/Code;->font_size:I

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    const/4 v4, 0x0

    .line 62
    :goto_0
    iget-object v5, p0, Lcom/mtxny/ibms/Code;->code:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_0

    .line 63
    invoke-direct {p0, v3}, Lcom/mtxny/ibms/Code;->randomTextStyle(Landroid/graphics/Paint;)V

    .line 64
    invoke-direct {p0}, Lcom/mtxny/ibms/Code;->randomPadding()V

    .line 66
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/mtxny/ibms/Code;->code:Ljava/lang/String;

    invoke-virtual {v6, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget v6, p0, Lcom/mtxny/ibms/Code;->padding_left:I

    int-to-float v6, v6

    iget v7, p0, Lcom/mtxny/ibms/Code;->padding_top:I

    int-to-float v7, v7

    invoke-virtual {v2, v5, v6, v7, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 69
    :cond_0
    :goto_1
    iget v4, p0, Lcom/mtxny/ibms/Code;->line_number:I

    if-ge v0, v4, :cond_1

    .line 71
    invoke-direct {p0, v2, v3}, Lcom/mtxny/ibms/Code;->drawLine(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 73
    :cond_1
    invoke-virtual {v2}, Landroid/graphics/Canvas;->save()I

    .line 74
    invoke-virtual {v2}, Landroid/graphics/Canvas;->restore()V

    return-object v1
.end method

.method public getCode()Ljava/lang/String;
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/mtxny/ibms/Code;->code:Ljava/lang/String;

    return-object v0
.end method
