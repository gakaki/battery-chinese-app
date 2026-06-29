.class public Lc/t/m/g/g$c;
.super Landroid/os/Handler;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "c"
.end annotation


# instance fields
.field public a:Ljava/io/File;

.field public b:Ljava/io/BufferedOutputStream;

.field public c:Ljava/lang/StringBuffer;

.field public d:Ljava/lang/String;

.field public e:J

.field public final synthetic f:Lc/t/m/g/g;


# direct methods
.method public constructor <init>(Lc/t/m/g/g;Landroid/os/Looper;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    .line 2
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const-string p1, ""

    .line 162
    iput-object p1, p0, Lc/t/m/g/g$c;->d:Ljava/lang/String;

    const-wide/16 p1, 0x0

    .line 163
    iput-wide p1, p0, Lc/t/m/g/g$c;->e:J

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    .line 223
    iget-object v0, p0, Lc/t/m/g/g$c;->a:Ljava/io/File;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lc/t/m/g/g$c;->b:Ljava/io/BufferedOutputStream;

    if-eqz v0, :cond_0

    invoke-static {}, Lc/t/m/g/g;->h()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lc/t/m/g/g$c;->a:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 224
    :cond_0
    invoke-virtual {p0}, Lc/t/m/g/g$c;->d()Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lc/t/m/g/g$c;->a:Ljava/io/File;

    .line 226
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    .line 227
    new-instance v1, Ljava/io/BufferedOutputStream;

    new-instance v2, Ljava/io/FileOutputStream;

    iget-object v3, p0, Lc/t/m/g/g$c;->a:Ljava/io/File;

    const/4 v4, 0x1

    invoke-direct {v2, v3, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    const/16 v3, 0x400

    invoke-direct {v1, v2, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    iput-object v1, p0, Lc/t/m/g/g$c;->b:Ljava/io/BufferedOutputStream;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_1

    const-string v0, "LocationSDK"

    const-string v1, "log_fc_create"

    .line 229
    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lc/t/m/g/f5;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "DC_Pro"

    const-string v2, "open file error"

    .line 232
    invoke-static {v1, v2, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public final a(I)V
    .locals 7

    .line 173
    invoke-virtual {p0}, Lc/t/m/g/g$c;->a()V

    .line 175
    iget-object v0, p0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {v0}, Lc/t/m/g/g;->d(Lc/t/m/g/g;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lc/t/m/g/b5;->a(Ljava/util/Collection;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 178
    :cond_0
    iget-object v0, p0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {v0}, Lc/t/m/g/g;->d(Lc/t/m/g/g;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc/t/m/g/d;

    iget-wide v3, v0, Lc/t/m/g/d;->e:J

    .line 179
    iget-wide v5, p0, Lc/t/m/g/g$c;->e:J

    cmp-long v0, v5, v3

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 180
    :goto_0
    iput-wide v3, p0, Lc/t/m/g/g$c;->e:J

    :goto_1
    const/16 v0, 0x66

    if-ne p1, v0, :cond_2

    .line 184
    sget-object p1, Lc/t/m/g/l;->l:Lc/t/m/g/c;

    iget-object v0, p0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {v0}, Lc/t/m/g/g;->e(Lc/t/m/g/g;)Landroid/location/Location;

    move-result-object v0

    iget-object v3, p0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {v3}, Lc/t/m/g/g;->d(Lc/t/m/g/g;)Ljava/util/List;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {p1, v0, v4, v3, v1}, Lc/t/m/g/m;->a(Lc/t/m/g/c;Landroid/location/Location;Ljava/util/List;Ljava/util/List;Z)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_2
    const/16 v0, 0x65

    if-ne p1, v0, :cond_3

    .line 186
    iget-object p1, p0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {p1}, Lc/t/m/g/g;->f(Lc/t/m/g/g;)Ljava/util/List;

    move-result-object p1

    .line 187
    invoke-static {p1}, Lc/t/m/g/b5;->a(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 188
    sget-object v0, Lc/t/m/g/l;->l:Lc/t/m/g/c;

    iget-object v3, p0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {v3}, Lc/t/m/g/g;->e(Lc/t/m/g/g;)Landroid/location/Location;

    move-result-object v3

    iget-object v4, p0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    .line 189
    invoke-static {v4}, Lc/t/m/g/g;->d(Lc/t/m/g/g;)Ljava/util/List;

    move-result-object v4

    .line 190
    invoke-static {v0, v3, p1, v4, v1}, Lc/t/m/g/m;->a(Lc/t/m/g/c;Landroid/location/Location;Ljava/util/List;Ljava/util/List;Z)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 199
    :cond_3
    const-string p1, ""

    :goto_2
    iget-object v0, p0, Lc/t/m/g/g$c;->b:Ljava/io/BufferedOutputStream;

    if-eqz v0, :cond_9

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x19

    if-ge v0, v1, :cond_4

    goto/16 :goto_3

    :cond_4
    const/16 v0, 0x16

    .line 203
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    const-string v1, "SHA-256"

    invoke-static {v0, v1}, Lc/t/m/g/x4;->a([BLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 204
    iget-object v1, p0, Lc/t/m/g/g$c;->d:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto/16 :goto_3

    .line 207
    :cond_5
    iput-object v0, p0, Lc/t/m/g/g$c;->d:Ljava/lang/String;

    .line 209
    iget-object v0, p0, Lc/t/m/g/g$c;->c:Ljava/lang/StringBuffer;

    if-nez v0, :cond_6

    .line 210
    new-instance v0, Ljava/lang/StringBuffer;

    iget-object v1, p0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {v1}, Lc/t/m/g/g;->g(Lc/t/m/g/g;)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    iput-object v0, p0, Lc/t/m/g/g$c;->c:Ljava/lang/StringBuffer;

    .line 212
    :cond_6
    iget-object v0, p0, Lc/t/m/g/g$c;->c:Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 213
    iget-object v0, p0, Lc/t/m/g/g$c;->c:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    iget-object v1, p0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {v1}, Lc/t/m/g/g;->g(Lc/t/m/g/g;)I

    move-result v1

    if-gt v0, v1, :cond_7

    iget-object v0, p0, Lc/t/m/g/g$c;->a:Ljava/io/File;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-nez v5, :cond_8

    .line 214
    :cond_7
    invoke-virtual {p0}, Lc/t/m/g/g$c;->f()V

    .line 216
    iget-object v0, p0, Lc/t/m/g/g$c;->a:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-virtual {p0}, Lc/t/m/g/g$c;->c()J

    move-result-wide v3

    cmp-long v5, v0, v3

    if-lez v5, :cond_8

    .line 217
    iget-object v0, p0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {v0}, Lc/t/m/g/g;->a(Lc/t/m/g/g;)Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0x6a

    invoke-static {v0, v1}, Lc/t/m/g/n4;->b(Landroid/os/Handler;I)Z

    .line 221
    :cond_8
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 222
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "write:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x3c

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "***,len="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "DC_Pro"

    invoke-static {v0, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    :goto_3
    return-void
.end method

.method public final a(ILjava/io/File;)V
    .locals 7

    const-string v0, "DC_Pro"

    const-string v1, "rename:"

    .line 251
    :try_start_0
    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_1

    .line 254
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 255
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ".enc"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x4

    if-ne p1, v2, :cond_1

    .line 257
    invoke-static {p2}, Lc/t/m/g/k4;->c(Ljava/io/File;)[B

    move-result-object p1

    .line 258
    invoke-static {p1}, Lc/t/m/g/b5;->a([B)Z

    move-result v2

    if-nez v2, :cond_2

    .line 259
    invoke-static {p1}, Lc/t/m/g/y3;->a([B)[B

    move-result-object p1

    .line 260
    invoke-static {p1}, Lc/t/m/g/b5;->a([B)Z

    move-result v2

    if-nez v2, :cond_2

    .line 261
    new-instance v2, Ljava/io/FileOutputStream;

    const/4 v3, 0x1

    invoke-direct {v2, v4, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 262
    invoke-virtual {v2, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 263
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 264
    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    goto :goto_0

    .line 268
    :cond_1
    invoke-virtual {p2, v4}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 270
    :cond_2
    :goto_0
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 271
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " to "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 273
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 274
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " error."

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    return-void
.end method

.method public final a(JJ)V
    .locals 18

    move-object/from16 v0, p0

    .line 275
    iget-object v1, v0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {v1}, Lc/t/m/g/g;->k(Lc/t/m/g/g;)Ljava/io/File;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    move-object v1, v2

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {v1}, Lc/t/m/g/g;->k(Lc/t/m/g/g;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    :goto_0
    if-eqz v1, :cond_b

    .line 276
    array-length v3, v1

    if-nez v3, :cond_1

    goto/16 :goto_4

    .line 279
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 282
    array-length v5, v1

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    move-wide v9, v6

    :goto_1
    const-string v11, "DC_Pro"

    if-ge v8, v5, :cond_9

    aget-object v12, v1, v8

    .line 283
    invoke-virtual {v12}, Ljava/io/File;->exists()Z

    move-result v13

    if-eqz v13, :cond_8

    invoke-virtual {v12}, Ljava/io/File;->isFile()Z

    move-result v13

    if-eqz v13, :cond_8

    invoke-static {}, Lc/t/m/g/g;->h()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_2

    goto/16 :goto_3

    .line 286
    :cond_2
    invoke-virtual {v12}, Ljava/io/File;->lastModified()J

    move-result-wide v13

    sub-long v13, v3, v13

    cmp-long v15, v13, p1

    if-gtz v15, :cond_6

    invoke-virtual {v12}, Ljava/io/File;->length()J

    move-result-wide v13

    cmp-long v15, v13, v6

    if-nez v15, :cond_3

    goto :goto_2

    .line 293
    :cond_3
    invoke-virtual {v12}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    .line 294
    invoke-virtual {v12}, Ljava/io/File;->lastModified()J

    move-result-wide v13

    sub-long v13, v3, v13

    const-wide/32 v15, 0xa4cb800

    cmp-long v17, v13, v15

    if-lez v17, :cond_4

    const-string v13, ".enc"

    .line 295
    invoke-virtual {v11, v13}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_4

    invoke-static {}, Lc/t/m/g/l;->b()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_4

    .line 296
    invoke-static {v11}, Lc/t/m/g/l;->a(Ljava/lang/String;)I

    move-result v11

    .line 297
    invoke-virtual {v0, v11, v12}, Lc/t/m/g/g$c;->a(ILjava/io/File;)V

    goto :goto_3

    .line 302
    :cond_4
    invoke-virtual {v12}, Ljava/io/File;->length()J

    move-result-wide v13

    add-long/2addr v9, v13

    if-eqz v2, :cond_5

    .line 303
    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v13

    invoke-virtual {v12}, Ljava/io/File;->lastModified()J

    move-result-wide v15

    cmp-long v11, v13, v15

    if-lez v11, :cond_8

    :cond_5
    move-object v2, v12

    goto :goto_3

    .line 304
    :cond_6
    :goto_2
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v13

    if-eqz v13, :cond_7

    .line 305
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "delete expired file:"

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, ",len:"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/io/File;->length()J

    move-result-wide v14

    invoke-virtual {v13, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v11, v13}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 306
    :cond_7
    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    :cond_8
    :goto_3
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_1

    :cond_9
    cmp-long v1, v9, p3

    if-ltz v1, :cond_b

    if-eqz v2, :cond_b

    .line 326
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v1

    if-eqz v1, :cond_a

    .line 327
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "too big folder size:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ", delete "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ",size:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 328
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 329
    invoke-static {v11, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 331
    :cond_a
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_b
    :goto_4
    return-void
.end method

.method public final a(Landroid/os/Message;)V
    .locals 10

    .line 1
    iget p1, p1, Landroid/os/Message;->what:I

    const/16 v0, 0x6b

    const-string v1, "DC_Pro"

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_0

    .line 65
    :pswitch_0
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 66
    iget-object p1, p0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {p1}, Lc/t/m/g/g;->a(Lc/t/m/g/g;)Landroid/os/Handler;

    move-result-object v1

    invoke-static {p1, v1}, Lc/t/m/g/g;->a(Lc/t/m/g/g;Landroid/os/Handler;)V

    .line 68
    iget-object p1, p0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {p1}, Lc/t/m/g/g;->a(Lc/t/m/g/g;)Landroid/os/Handler;

    move-result-object p1

    iget-object v1, p0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {v1}, Lc/t/m/g/g;->o(Lc/t/m/g/g;)J

    move-result-wide v1

    invoke-static {p1, v0, v1, v2}, Lc/t/m/g/n4;->a(Landroid/os/Handler;IJ)Z

    return-void

    .line 69
    :pswitch_1
    invoke-virtual {p0}, Lc/t/m/g/g$c;->a()V

    .line 70
    iget-object p1, p0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {p1}, Lc/t/m/g/g;->k(Lc/t/m/g/g;)Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lc/t/m/g/g$c;->a:Ljava/io/File;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_0

    goto/16 :goto_0

    .line 73
    :cond_0
    invoke-virtual {p0}, Lc/t/m/g/g$c;->f()V

    const-wide/16 v2, 0x0

    .line 75
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string v2, "LocationSDK"

    const-string v3, "log_fc_create"

    invoke-static {v2, v3, p1}, Lc/t/m/g/f5;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 76
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 77
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 78
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v6, "desFileLen="

    invoke-direct {p1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lc/t/m/g/g$c;->a:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v6

    invoke-virtual {p1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, ",maxFileSize="

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/g$c;->c()J

    move-result-wide v6

    invoke-virtual {p1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, ",curT="

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, ",createT="

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, ",maxTimeRename:"

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    .line 79
    invoke-static {v6}, Lc/t/m/g/g;->n(Lc/t/m/g/g;)J

    move-result-wide v6

    invoke-virtual {p1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 80
    invoke-static {v1, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    :cond_1
    iget-object p1, p0, Lc/t/m/g/g$c;->a:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v6

    invoke-virtual {p0}, Lc/t/m/g/g$c;->c()J

    move-result-wide v8

    cmp-long p1, v6, v8

    if-gtz p1, :cond_2

    sub-long/2addr v4, v2

    iget-object p1, p0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    .line 83
    invoke-static {p1}, Lc/t/m/g/g;->n(Lc/t/m/g/g;)J

    move-result-wide v2

    cmp-long p1, v4, v2

    if-lez p1, :cond_5

    :cond_2
    const-string p1, "start rename file."

    .line 84
    invoke-static {v1, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    invoke-virtual {p0}, Lc/t/m/g/g$c;->e()V

    .line 86
    iget-object p1, p0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {p1}, Lc/t/m/g/g;->l(Lc/t/m/g/g;)J

    move-result-wide v1

    iget-object p1, p0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {p1}, Lc/t/m/g/g;->m(Lc/t/m/g/g;)J

    move-result-wide v3

    invoke-virtual {p0, v1, v2, v3, v4}, Lc/t/m/g/g$c;->a(JJ)V

    .line 89
    sget-boolean p1, Lc/t/m/g/l;->h:Z

    if-eqz p1, :cond_5

    .line 90
    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void

    .line 91
    :pswitch_2
    :try_start_0
    invoke-virtual {p0}, Lc/t/m/g/g$c;->f()V

    .line 92
    iget-object p1, p0, Lc/t/m/g/g$c;->c:Ljava/lang/StringBuffer;

    if-eqz p1, :cond_3

    const/4 v0, 0x0

    .line 93
    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->setLength(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_3
    const/4 p1, 0x0

    .line 97
    iput-object p1, p0, Lc/t/m/g/g$c;->a:Ljava/io/File;

    .line 98
    iget-object v0, p0, Lc/t/m/g/g$c;->b:Ljava/io/BufferedOutputStream;

    invoke-static {v0}, Lc/t/m/g/k4;->a(Ljava/io/Closeable;)V

    .line 99
    iget-object v0, p0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {v0}, Lc/t/m/g/g;->l(Lc/t/m/g/g;)J

    move-result-wide v0

    iget-object v2, p0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {v2}, Lc/t/m/g/g;->m(Lc/t/m/g/g;)J

    move-result-wide v2

    invoke-virtual {p0, v0, v1, v2, v3}, Lc/t/m/g/g$c;->a(JJ)V

    .line 101
    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    goto :goto_0

    .line 102
    :pswitch_3
    invoke-virtual {p0}, Lc/t/m/g/g$c;->b()V

    return-void

    :pswitch_4
    const-string p1, "upload msg"

    .line 103
    invoke-static {v1, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    iget-object p1, p0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {p1}, Lc/t/m/g/g;->j(Lc/t/m/g/g;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    .line 107
    :cond_4
    iget-object p1, p0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {p1}, Lc/t/m/g/g;->k(Lc/t/m/g/g;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    .line 108
    invoke-virtual {p0, p1}, Lc/t/m/g/g$c;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "f_c"

    const-string v1, "d_c"

    .line 110
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 111
    invoke-virtual {p0, p1}, Lc/t/m/g/g$c;->a(Ljava/lang/String;)Z

    return-void

    .line 112
    :pswitch_5
    :try_start_1
    invoke-virtual {p0, p1}, Lc/t/m/g/g$c;->a(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-void

    :catchall_1
    move-exception p1

    const-string v0, "write data error!"

    .line 114
    invoke-static {v1, v0, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_5
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x65
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final a(J)Z
    .locals 9

    const-string v0, "log_up_fc_date"

    const-string v1, "log_up_fc_size"

    :try_start_0
    const-string v2, "LocationSDK"

    .line 233
    invoke-static {v2}, Lc/t/m/g/f5;->a(Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 234
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, ""

    .line 236
    invoke-interface {v2, v0, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide/16 v5, 0x0

    .line 237
    invoke-interface {v2, v1, v5, v6}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v5

    const-string v2, "yyyyMMdd"

    .line 238
    invoke-static {v2}, Lc/t/m/g/c4;->b(Ljava/lang/String;)Ljava/text/SimpleDateFormat;

    move-result-object v2

    .line 239
    new-instance v7, Ljava/util/Date;

    invoke-direct {v7}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 240
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 241
    iget-object v0, p0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {v0}, Lc/t/m/g/g;->h(Lc/t/m/g/g;)J

    move-result-wide v7

    cmp-long v0, v5, v7

    if-lez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    add-long/2addr p1, v5

    .line 244
    invoke-interface {v3, v1, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 247
    :cond_1
    invoke-interface {v3, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 248
    invoke-interface {v3, v1, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 250
    :goto_0
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 p1, 0x1

    return p1
.end method

.method public final a(Ljava/lang/String;)Z
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 115
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    move-object v2, v3

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :goto_0
    if-eqz v2, :cond_2

    .line 116
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    :cond_2
    :goto_1
    const-string v4, "d_c"

    const/4 v5, 0x0

    if-eqz v3, :cond_17

    .line 117
    array-length v6, v3

    if-nez v6, :cond_3

    goto/16 :goto_b

    .line 124
    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 125
    invoke-static {}, Lc/t/m/g/y4;->c()Lc/t/m/g/y4$a;

    move-result-object v2

    sget-object v8, Lc/t/m/g/y4$a;->c:Lc/t/m/g/y4$a;

    if-ne v2, v8, :cond_4

    const/16 v2, 0xa

    goto :goto_2

    :cond_4
    iget-object v2, v0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {v2}, Lc/t/m/g/g;->c(Lc/t/m/g/g;)I

    move-result v2

    :goto_2
    const/4 v8, 0x0

    .line 126
    :goto_3
    array-length v9, v3

    const/4 v10, 0x1

    if-ge v8, v9, :cond_15

    if-lez v2, :cond_15

    .line 127
    aget-object v9, v3, v8

    if-eqz v9, :cond_6

    .line 128
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v11

    if-eqz v11, :cond_6

    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    move-result v11

    if-nez v11, :cond_5

    goto :goto_4

    :cond_5
    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    goto :goto_5

    :cond_6
    :goto_4
    const-string v11, ""

    .line 129
    :goto_5
    const-string v12, "dc"

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_7

    const-string v13, "fc"

    invoke-virtual {v11, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_7

    goto/16 :goto_a

    .line 132
    :cond_7
    invoke-virtual {v1, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_9

    .line 134
    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v13

    const-wide/16 v15, 0x0

    cmp-long v17, v13, v15

    if-eqz v17, :cond_8

    invoke-virtual {v9}, Ljava/io/File;->lastModified()J

    move-result-wide v13

    sub-long v13, v6, v13

    iget-object v15, v0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {v15}, Lc/t/m/g/g;->l(Lc/t/m/g/g;)J

    move-result-wide v15

    cmp-long v17, v13, v15

    if-lez v17, :cond_9

    .line 135
    :cond_8
    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    goto/16 :goto_a

    :cond_9
    const-string v13, "fc2"

    .line 141
    invoke-virtual {v11, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_b

    const-string v13, "fc3"

    invoke-virtual {v11, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_a

    goto :goto_6

    :cond_a
    const/4 v13, 0x0

    goto :goto_7

    :cond_b
    :goto_6
    const/4 v13, 0x1

    .line 143
    :goto_7
    invoke-static {}, Lc/t/m/g/l;->b()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_c

    const-string v14, ".enc"

    invoke-virtual {v11, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_d

    :cond_c
    if-eqz v13, :cond_e

    :cond_d
    const/4 v13, 0x1

    goto :goto_8

    :cond_e
    const/4 v13, 0x0

    :goto_8
    const-string v14, "DC_Pro"

    if-nez v13, :cond_11

    .line 146
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v13

    if-eqz v13, :cond_f

    .line 147
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, ",has no "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lc/t/m/g/l;->b()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, "***.enc files!!!"

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v14, v13}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    :cond_f
    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_10

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    invoke-virtual {v9}, Ljava/io/File;->lastModified()J

    move-result-wide v15

    sub-long/2addr v12, v15

    const-wide/32 v15, 0xa4cb800

    cmp-long v17, v12, v15

    if-lez v17, :cond_10

    goto :goto_9

    :cond_10
    const/4 v10, 0x0

    goto :goto_9

    :cond_11
    move v10, v13

    :goto_9
    if-eqz v10, :cond_14

    .line 152
    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v12

    invoke-virtual {v0, v12, v13}, Lc/t/m/g/g$c;->a(J)Z

    move-result v10

    if-eqz v10, :cond_14

    .line 153
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v10

    if-eqz v10, :cond_12

    .line 154
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v12, "upload:"

    invoke-direct {v10, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ",len="

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v12

    invoke-virtual {v10, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v14, v10}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    :cond_12
    invoke-static {v11}, Lc/t/m/g/l;->a(Ljava/lang/String;)I

    move-result v10

    if-lez v10, :cond_14

    .line 157
    invoke-static {v10}, Lc/t/m/g/l;->a(I)Ljava/lang/String;

    move-result-object v10

    .line 158
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_14

    .line 159
    sget-boolean v11, Lc/t/m/g/l;->g:Z

    if-nez v11, :cond_13

    const-string v11, "https:"

    const-string v12, "http:"

    .line 160
    invoke-virtual {v10, v11, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v10

    .line 162
    :cond_13
    iget-object v11, v0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {v11, v9, v10}, Lc/t/m/g/g;->a(Lc/t/m/g/g;Ljava/io/File;Ljava/lang/String;)V

    add-int/lit8 v2, v2, -0x1

    :cond_14
    :goto_a
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_3

    .line 169
    :cond_15
    iget-object v1, v0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {v1}, Lc/t/m/g/g;->c(Lc/t/m/g/g;)I

    move-result v1

    if-eq v2, v1, :cond_16

    return v10

    :cond_16
    return v5

    :cond_17
    :goto_b
    if-eqz v3, :cond_18

    .line 170
    invoke-virtual {v1, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 172
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_18
    return v5
.end method

.method public final b()V
    .locals 1

    .line 1
    :try_start_0
    iget-object v0, p0, Lc/t/m/g/g$c;->b:Ljava/io/BufferedOutputStream;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Ljava/io/BufferedOutputStream;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    const/4 v0, 0x0

    .line 5
    iput-object v0, p0, Lc/t/m/g/g$c;->a:Ljava/io/File;

    .line 6
    iget-object v0, p0, Lc/t/m/g/g$c;->b:Ljava/io/BufferedOutputStream;

    invoke-static {v0}, Lc/t/m/g/k4;->a(Ljava/io/Closeable;)V

    return-void
.end method

.method public final c()J
    .locals 5

    .line 1
    sget-boolean v0, Lc/t/m/g/l;->h:Z

    if-eqz v0, :cond_0

    const-wide/32 v0, 0xc800

    goto :goto_0

    :cond_0
    const-wide/32 v0, 0x7d000

    .line 2
    :goto_0
    iget-object v2, p0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {v2}, Lc/t/m/g/g;->i(Lc/t/m/g/g;)J

    move-result-wide v2

    cmp-long v4, v2, v0

    if-lez v4, :cond_1

    return-wide v0

    :cond_1
    iget-object v0, p0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {v0}, Lc/t/m/g/g;->i(Lc/t/m/g/g;)J

    move-result-wide v0

    return-wide v0
.end method

.method public final d()Ljava/io/File;
    .locals 3

    .line 1
    iget-object v0, p0, Lc/t/m/g/g$c;->f:Lc/t/m/g/g;

    invoke-static {v0}, Lc/t/m/g/g;->k(Lc/t/m/g/g;)Ljava/io/File;

    move-result-object v0

    .line 2
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 3
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 5
    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-static {}, Lc/t/m/g/g;->h()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1
.end method

.method public final e()V
    .locals 5

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/g$c;->b()V

    .line 2
    iget-object v0, p0, Lc/t/m/g/g$c;->a:Ljava/io/File;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x400

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    goto :goto_0

    .line 5
    :cond_0
    iget-object v0, p0, Lc/t/m/g/g$c;->b:Ljava/io/BufferedOutputStream;

    invoke-static {v0}, Lc/t/m/g/k4;->a(Ljava/io/Closeable;)V

    const/4 v0, 0x0

    .line 6
    iput-object v0, p0, Lc/t/m/g/g$c;->b:Ljava/io/BufferedOutputStream;

    .line 7
    iget-object v1, p0, Lc/t/m/g/g$c;->a:Ljava/io/File;

    const/4 v2, 0x4

    invoke-virtual {p0, v2, v1}, Lc/t/m/g/g$c;->a(ILjava/io/File;)V

    .line 8
    iput-object v0, p0, Lc/t/m/g/g$c;->a:Ljava/io/File;

    const-wide/16 v0, 0x0

    .line 9
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "LocationSDK"

    const-string v2, "log_fc_create"

    invoke-static {v1, v2, v0}, Lc/t/m/g/f5;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final f()V
    .locals 5

    .line 1
    iget-object v0, p0, Lc/t/m/g/g$c;->c:Ljava/lang/StringBuffer;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lc/t/m/g/g$c;->b:Ljava/io/BufferedOutputStream;

    if-nez v0, :cond_0

    goto :goto_2

    .line 6
    :cond_0
    iget-object v0, p0, Lc/t/m/g/g$c;->c:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lc/t/m/g/n;->a(Ljava/lang/String;)[B

    move-result-object v0

    .line 7
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v1

    const/4 v2, 0x0

    const-string v3, "DC_Pro"

    if-eqz v1, :cond_2

    .line 8
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "write buf to file:buf:"

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lc/t/m/g/g$c;->c:Ljava/lang/StringBuffer;

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->length()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ",enc:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v0, :cond_1

    const/4 v4, 0x0

    goto :goto_0

    :cond_1
    array-length v4, v0

    :goto_0
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 9
    :cond_2
    iget-object v1, p0, Lc/t/m/g/g$c;->c:Ljava/lang/StringBuffer;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->setLength(I)V

    if-eqz v0, :cond_4

    .line 10
    array-length v1, v0

    if-nez v1, :cond_3

    goto :goto_1

    .line 15
    :cond_3
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/g$c;->b:Ljava/io/BufferedOutputStream;

    invoke-virtual {v1, v0}, Ljava/io/BufferedOutputStream;->write([B)V

    .line 17
    iget-object v0, p0, Lc/t/m/g/g$c;->b:Ljava/io/BufferedOutputStream;

    const/16 v1, 0x24

    invoke-virtual {v0, v1}, Ljava/io/BufferedOutputStream;->write(I)V

    .line 19
    iget-object v0, p0, Lc/t/m/g/g$c;->b:Ljava/io/BufferedOutputStream;

    invoke-virtual {v0}, Ljava/io/BufferedOutputStream;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "write file failed."

    .line 21
    invoke-static {v3, v1, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    .line 23
    iput-object v0, p0, Lc/t/m/g/g$c;->a:Ljava/io/File;

    .line 24
    iget-object v0, p0, Lc/t/m/g/g$c;->b:Ljava/io/BufferedOutputStream;

    invoke-static {v0}, Lc/t/m/g/k4;->a(Ljava/io/Closeable;)V

    return-void

    :cond_4
    :goto_1
    const-string v0, "enc result is null or len = 0"

    .line 25
    invoke-static {v3, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_2
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    .line 1
    const-string v0, "DC_Pro"

    .line 0
    const-string v1, "handleMessage:"

    .line 1
    :try_start_0
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    invoke-virtual {p0, p1}, Lc/t/m/g/g$c;->a(Landroid/os/Message;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 5
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "handler msg error!"

    .line 6
    invoke-static {v0, v1, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    return-void
.end method
