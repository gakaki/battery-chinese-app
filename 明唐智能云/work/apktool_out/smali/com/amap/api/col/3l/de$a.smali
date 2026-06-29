.class final Lcom/amap/api/col/3l/de$a;
.super Lcom/amap/api/col/3l/df;
.source "BaseTileProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/de;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field a:Ljava/util/Random;

.field final synthetic b:Lcom/amap/api/col/3l/de;

.field private c:I

.field private d:I

.field private e:I

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/amap/api/col/3l/de;IIILjava/lang/String;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lcom/amap/api/col/3l/de$a;->b:Lcom/amap/api/col/3l/de;

    .line 145
    invoke-direct {p0}, Lcom/amap/api/col/3l/df;-><init>()V

    const-string p1, ""

    .line 141
    iput-object p1, p0, Lcom/amap/api/col/3l/de$a;->g:Ljava/lang/String;

    .line 142
    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3l/de$a;->a:Ljava/util/Random;

    .line 146
    iput p2, p0, Lcom/amap/api/col/3l/de$a;->c:I

    .line 147
    iput p3, p0, Lcom/amap/api/col/3l/de$a;->d:I

    .line 148
    iput p4, p0, Lcom/amap/api/col/3l/de$a;->e:I

    .line 149
    iput-object p5, p0, Lcom/amap/api/col/3l/de$a;->f:Ljava/lang/String;

    .line 150
    invoke-direct {p0}, Lcom/amap/api/col/3l/de$a;->c()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/de$a;->g:Ljava/lang/String;

    return-void
.end method

.method private c()Ljava/lang/String;
    .locals 5

    .line 155
    iget v0, p0, Lcom/amap/api/col/3l/de$a;->c:I

    iget v1, p0, Lcom/amap/api/col/3l/de$a;->d:I

    iget v2, p0, Lcom/amap/api/col/3l/de$a;->e:I

    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/dq;->a(III)Z

    move-result v0

    if-nez v0, :cond_2

    iget v0, p0, Lcom/amap/api/col/3l/de$a;->e:I

    const/4 v1, 0x6

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 161
    :cond_0
    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->isLoadWorldGridMap()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "http://restsdk.amap.com/v4/gridmap?"

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0

    .line 156
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3l/de$a;->a:Ljava/util/Random;

    const v1, 0x186a0

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    .line 157
    rem-int/lit8 v0, v0, 0x4

    .line 159
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    add-int/2addr v0, v2

    .line 160
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v4

    const-string v0, "http://wprd0%d.is.autonavi.com/appmaptile?"

    .line 159
    invoke-static {v1, v0, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final getURL()Ljava/lang/String;
    .locals 6

    .line 169
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "key="

    .line 170
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    sget-object v1, Lcom/amap/api/col/3l/ab;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/amap/api/col/3l/fj;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "&channel=amapapi"

    .line 171
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 172
    iget v1, p0, Lcom/amap/api/col/3l/de$a;->c:I

    iget v2, p0, Lcom/amap/api/col/3l/de$a;->d:I

    iget v3, p0, Lcom/amap/api/col/3l/de$a;->e:I

    invoke-static {v1, v2, v3}, Lcom/amap/api/col/3l/dq;->a(III)Z

    move-result v1

    const-string v2, "&y="

    const-string v3, "&x="

    const-string v4, "&z="

    if-nez v1, :cond_1

    iget v1, p0, Lcom/amap/api/col/3l/de$a;->e:I

    const/4 v5, 0x6

    if-ge v1, v5, :cond_0

    goto :goto_0

    .line 178
    :cond_0
    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->isLoadWorldGridMap()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 179
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v1, p0, Lcom/amap/api/col/3l/de$a;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 180
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v1, p0, Lcom/amap/api/col/3l/de$a;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 181
    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v1, p0, Lcom/amap/api/col/3l/de$a;->e:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string v1, "&ds=0"

    .line 182
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "&dpitype=webrd"

    .line 183
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "&lang="

    .line 184
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/amap/api/col/3l/de$a;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "&scale=2"

    .line 185
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 174
    :cond_1
    :goto_0
    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v1, p0, Lcom/amap/api/col/3l/de$a;->e:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 175
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v1, p0, Lcom/amap/api/col/3l/de$a;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 176
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v1, p0, Lcom/amap/api/col/3l/de$a;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string v1, "&lang=en&size=1&scale=1&style=7"

    .line 177
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 188
    :cond_2
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/amap/api/col/3l/de$a;->g:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/de$a;->appendTsScode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
