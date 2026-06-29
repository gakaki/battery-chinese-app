.class public final Lcom/autonavi/aps/amapapi/restruct/f;
.super Ljava/lang/Object;
.source "HistoryLocation.java"


# instance fields
.field public a:I

.field public b:D

.field public c:D

.field public d:J

.field public e:I

.field public f:I

.field public g:I

.field public h:I


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 14
    iput v0, p0, Lcom/autonavi/aps/amapapi/restruct/f;->a:I

    const-wide/16 v1, 0x0

    .line 19
    iput-wide v1, p0, Lcom/autonavi/aps/amapapi/restruct/f;->b:D

    .line 24
    iput-wide v1, p0, Lcom/autonavi/aps/amapapi/restruct/f;->c:D

    const-wide/16 v1, 0x0

    .line 25
    iput-wide v1, p0, Lcom/autonavi/aps/amapapi/restruct/f;->d:J

    .line 26
    iput v0, p0, Lcom/autonavi/aps/amapapi/restruct/f;->e:I

    .line 30
    iput v0, p0, Lcom/autonavi/aps/amapapi/restruct/f;->f:I

    const/16 v1, 0x3f

    .line 34
    iput v1, p0, Lcom/autonavi/aps/amapapi/restruct/f;->g:I

    .line 38
    iput v0, p0, Lcom/autonavi/aps/amapapi/restruct/f;->h:I

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 4

    .line 42
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "time"

    .line 43
    iget-wide v2, p0, Lcom/autonavi/aps/amapapi/restruct/f;->d:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "lon"

    .line 44
    iget-wide v2, p0, Lcom/autonavi/aps/amapapi/restruct/f;->c:D

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v1, "lat"

    .line 45
    iget-wide v2, p0, Lcom/autonavi/aps/amapapi/restruct/f;->b:D

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v1, "radius"

    .line 46
    iget v2, p0, Lcom/autonavi/aps/amapapi/restruct/f;->e:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "locationType"

    .line 47
    iget v2, p0, Lcom/autonavi/aps/amapapi/restruct/f;->a:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "reType"

    .line 48
    iget v2, p0, Lcom/autonavi/aps/amapapi/restruct/f;->g:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "reSubType"

    .line 49
    iget v2, p0, Lcom/autonavi/aps/amapapi/restruct/f;->h:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_0

    const-string v0, ""

    return-object v0

    .line 56
    :cond_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final a(Lorg/json/JSONObject;)V
    .locals 3

    :try_start_0
    const-string v0, "lat"

    .line 62
    iget-wide v1, p0, Lcom/autonavi/aps/amapapi/restruct/f;->b:D

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/autonavi/aps/amapapi/restruct/f;->b:D

    const-string v0, "lon"

    .line 63
    iget-wide v1, p0, Lcom/autonavi/aps/amapapi/restruct/f;->c:D

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/autonavi/aps/amapapi/restruct/f;->c:D

    const-string v0, "locationType"

    .line 64
    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/f;->a:I

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/autonavi/aps/amapapi/restruct/f;->a:I

    const-string v0, "reType"

    .line 65
    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/f;->g:I

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/autonavi/aps/amapapi/restruct/f;->g:I

    const-string v0, "reSubType"

    .line 66
    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/f;->h:I

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/autonavi/aps/amapapi/restruct/f;->h:I

    const-string v0, "radius"

    .line 67
    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/f;->e:I

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/autonavi/aps/amapapi/restruct/f;->e:I

    const-string v0, "time"

    .line 68
    iget-wide v1, p0, Lcom/autonavi/aps/amapapi/restruct/f;->d:J

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/autonavi/aps/amapapi/restruct/f;->d:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "CoreUtil"

    const-string v1, "transformLocation"

    .line 70
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_2

    .line 78
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 79
    :cond_1
    check-cast p1, Lcom/autonavi/aps/amapapi/restruct/f;

    .line 80
    iget v2, p0, Lcom/autonavi/aps/amapapi/restruct/f;->a:I

    iget v3, p1, Lcom/autonavi/aps/amapapi/restruct/f;->a:I

    if-ne v2, v3, :cond_2

    iget-wide v2, p1, Lcom/autonavi/aps/amapapi/restruct/f;->b:D

    iget-wide v4, p0, Lcom/autonavi/aps/amapapi/restruct/f;->b:D

    .line 81
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Double;->compare(DD)I

    move-result v2

    if-nez v2, :cond_2

    iget-wide v2, p1, Lcom/autonavi/aps/amapapi/restruct/f;->c:D

    iget-wide v4, p0, Lcom/autonavi/aps/amapapi/restruct/f;->c:D

    .line 82
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Double;->compare(DD)I

    move-result v2

    if-nez v2, :cond_2

    iget-wide v2, p0, Lcom/autonavi/aps/amapapi/restruct/f;->d:J

    iget-wide v4, p1, Lcom/autonavi/aps/amapapi/restruct/f;->d:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_2

    iget v2, p0, Lcom/autonavi/aps/amapapi/restruct/f;->e:I

    iget v3, p1, Lcom/autonavi/aps/amapapi/restruct/f;->e:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/autonavi/aps/amapapi/restruct/f;->f:I

    iget v3, p1, Lcom/autonavi/aps/amapapi/restruct/f;->f:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/autonavi/aps/amapapi/restruct/f;->g:I

    iget v3, p1, Lcom/autonavi/aps/amapapi/restruct/f;->g:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/autonavi/aps/amapapi/restruct/f;->h:I

    iget p1, p1, Lcom/autonavi/aps/amapapi/restruct/f;->h:I

    if-ne v2, p1, :cond_2

    return v0

    :cond_2
    :goto_0
    return v1
.end method

.method public final hashCode()I
    .locals 3

    const/16 v0, 0x8

    new-array v0, v0, [Ljava/lang/Object;

    .line 92
    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/f;->a:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-wide v1, p0, Lcom/autonavi/aps/amapapi/restruct/f;->b:D

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget-wide v1, p0, Lcom/autonavi/aps/amapapi/restruct/f;->c:D

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iget-wide v1, p0, Lcom/autonavi/aps/amapapi/restruct/f;->d:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/f;->e:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/f;->f:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/f;->g:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x6

    aput-object v1, v0, v2

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/f;->h:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x7

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
