.class public Lc/t/m/g/b2;
.super Lc/t/m/g/r4;
.source "TML"


# instance fields
.field public final c:Lc/t/m/g/z1;

.field public final d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lc/t/m/g/z1;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lc/t/m/g/r4;-><init>()V

    .line 2
    iput-object p1, p0, Lc/t/m/g/b2;->c:Lc/t/m/g/z1;

    .line 3
    iput-object p2, p0, Lc/t/m/g/b2;->d:Ljava/lang/String;

    return-void
.end method

.method public static a(Ljava/lang/String;ZZZLjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 32
    invoke-static {p0, p1, p2, p3}, Lc/t/m/g/b2;->a(Ljava/lang/String;ZZZ)Ljava/lang/String;

    move-result-object p0

    .line 33
    invoke-static {}, Lc/t/m/g/f2;->a()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-static {p1, p0, p4}, Lc/t/m/g/f5;->a(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ljava/lang/String;ZZZ)Ljava/lang/String;
    .locals 1

    if-eqz p2, :cond_0

    const-string p2, "suc"

    goto :goto_0

    :cond_0
    const-string p2, "fail"

    :goto_0
    if-eqz p3, :cond_1

    const-string p3, "wf"

    goto :goto_1

    :cond_1
    const-string p3, "nwf"

    :goto_1
    if-eqz p1, :cond_2

    const-string p1, "file"

    goto :goto_2

    :cond_2
    const-string p1, "buff"

    .line 34
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "_"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static a(Lc/t/m/g/z1;)V
    .locals 4

    .line 13
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lc/t/m/g/z1;->m()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_Count_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-wide/16 v1, 0x0

    .line 14
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v2, v2, v2, v1}, Lc/t/m/g/b2;->b(Ljava/lang/String;ZZZLjava/lang/Object;)V

    const/4 v3, 0x0

    .line 15
    invoke-static {v0, v2, v2, v3, v1}, Lc/t/m/g/b2;->b(Ljava/lang/String;ZZZLjava/lang/Object;)V

    .line 16
    invoke-static {v0, v2, v3, v2, v1}, Lc/t/m/g/b2;->b(Ljava/lang/String;ZZZLjava/lang/Object;)V

    .line 17
    invoke-static {v0, v2, v3, v3, v1}, Lc/t/m/g/b2;->b(Ljava/lang/String;ZZZLjava/lang/Object;)V

    .line 18
    invoke-static {v0, v3, v2, v2, v1}, Lc/t/m/g/b2;->b(Ljava/lang/String;ZZZLjava/lang/Object;)V

    .line 19
    invoke-static {v0, v3, v2, v3, v1}, Lc/t/m/g/b2;->b(Ljava/lang/String;ZZZLjava/lang/Object;)V

    .line 20
    invoke-static {v0, v3, v3, v2, v1}, Lc/t/m/g/b2;->b(Ljava/lang/String;ZZZLjava/lang/Object;)V

    .line 21
    invoke-static {v0, v3, v3, v3, v1}, Lc/t/m/g/b2;->b(Ljava/lang/String;ZZZLjava/lang/Object;)V

    .line 23
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lc/t/m/g/z1;->m()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "_SumSize_"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 24
    invoke-static {p0, v2, v2, v2, v1}, Lc/t/m/g/b2;->b(Ljava/lang/String;ZZZLjava/lang/Object;)V

    .line 25
    invoke-static {p0, v2, v2, v3, v1}, Lc/t/m/g/b2;->b(Ljava/lang/String;ZZZLjava/lang/Object;)V

    .line 26
    invoke-static {p0, v2, v3, v2, v1}, Lc/t/m/g/b2;->b(Ljava/lang/String;ZZZLjava/lang/Object;)V

    .line 27
    invoke-static {p0, v2, v3, v3, v1}, Lc/t/m/g/b2;->b(Ljava/lang/String;ZZZLjava/lang/Object;)V

    .line 28
    invoke-static {p0, v3, v2, v2, v1}, Lc/t/m/g/b2;->b(Ljava/lang/String;ZZZLjava/lang/Object;)V

    .line 29
    invoke-static {p0, v3, v2, v3, v1}, Lc/t/m/g/b2;->b(Ljava/lang/String;ZZZLjava/lang/Object;)V

    .line 30
    invoke-static {p0, v3, v3, v2, v1}, Lc/t/m/g/b2;->b(Ljava/lang/String;ZZZLjava/lang/Object;)V

    .line 31
    invoke-static {p0, v3, v3, v3, v1}, Lc/t/m/g/b2;->b(Ljava/lang/String;ZZZLjava/lang/Object;)V

    return-void
.end method

.method public static a(Lc/t/m/g/z1;Ljava/io/File;[BZ)V
    .locals 9

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 1
    :goto_0
    invoke-static {}, Lc/t/m/g/y4;->c()Lc/t/m/g/y4$a;

    move-result-object v2

    .line 2
    sget-object v3, Lc/t/m/g/y4$a;->c:Lc/t/m/g/y4$a;

    if-ne v2, v3, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 4
    :goto_1
    invoke-static {}, Lc/t/m/g/f2;->a()Landroid/content/SharedPreferences;

    move-result-object v1

    .line 6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lc/t/m/g/z1;->m()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "_Count_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p1, p3, v0}, Lc/t/m/g/b2;->a(Ljava/lang/String;ZZZ)Ljava/lang/String;

    move-result-object v2

    const-wide/16 v3, 0x0

    .line 7
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-static {v1, v2, v5}, Lc/t/m/g/f5;->a(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    const-wide/16 v7, 0x1

    add-long/2addr v5, v7

    .line 8
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-static {v1, v2, v5}, Lc/t/m/g/f5;->b(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;)V

    .line 10
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lc/t/m/g/z1;->m()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "_SumSize_"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1, p3, v0}, Lc/t/m/g/b2;->a(Ljava/lang/String;ZZZ)Ljava/lang/String;

    move-result-object p0

    .line 11
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {v1, p0, p1}, Lc/t/m/g/f5;->a(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 12
    array-length p1, p2

    int-to-long p1, p1

    add-long/2addr v2, p1

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {v1, p0, p1}, Lc/t/m/g/f5;->b(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public static b(Ljava/lang/String;ZZZLjava/lang/Object;)V
    .locals 0

    .line 51
    invoke-static {p0, p1, p2, p3}, Lc/t/m/g/b2;->a(Ljava/lang/String;ZZZ)Ljava/lang/String;

    move-result-object p0

    .line 52
    invoke-static {}, Lc/t/m/g/f2;->a()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-static {p1, p0, p4}, Lc/t/m/g/f5;->b(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final b(Lc/t/m/g/z1;)Lc/t/m/g/z1$a;
    .locals 9

    .line 1
    new-instance v0, Lc/t/m/g/z1$a;

    invoke-direct {v0}, Lc/t/m/g/z1$a;-><init>()V

    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lc/t/m/g/z1;->m()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_Count_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-wide/16 v2, 0x0

    .line 4
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/4 v5, 0x1

    invoke-static {v1, v5, v5, v5, v4}, Lc/t/m/g/b2;->a(Ljava/lang/String;ZZZLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    iput-wide v6, v0, Lc/t/m/g/z1$a;->a:J

    const/4 v6, 0x0

    .line 5
    invoke-static {v1, v5, v5, v6, v4}, Lc/t/m/g/b2;->a(Ljava/lang/String;ZZZLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    iput-wide v7, v0, Lc/t/m/g/z1$a;->c:J

    .line 6
    invoke-static {v1, v5, v6, v5, v4}, Lc/t/m/g/b2;->a(Ljava/lang/String;ZZZLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    iput-wide v7, v0, Lc/t/m/g/z1$a;->e:J

    .line 7
    invoke-static {v1, v5, v6, v6, v4}, Lc/t/m/g/b2;->a(Ljava/lang/String;ZZZLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    iput-wide v7, v0, Lc/t/m/g/z1$a;->g:J

    .line 8
    invoke-static {v1, v6, v5, v5, v4}, Lc/t/m/g/b2;->a(Ljava/lang/String;ZZZLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    iput-wide v7, v0, Lc/t/m/g/z1$a;->b:J

    .line 9
    invoke-static {v1, v6, v5, v6, v4}, Lc/t/m/g/b2;->a(Ljava/lang/String;ZZZLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    iput-wide v7, v0, Lc/t/m/g/z1$a;->d:J

    .line 10
    invoke-static {v1, v6, v6, v5, v4}, Lc/t/m/g/b2;->a(Ljava/lang/String;ZZZLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    iput-wide v7, v0, Lc/t/m/g/z1$a;->f:J

    .line 11
    invoke-static {v1, v6, v6, v6, v4}, Lc/t/m/g/b2;->a(Ljava/lang/String;ZZZLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    iput-wide v7, v0, Lc/t/m/g/z1$a;->h:J

    .line 13
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lc/t/m/g/z1;->m()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "_SumSize_"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 14
    invoke-static {v1, v5, v5, v5, v4}, Lc/t/m/g/b2;->a(Ljava/lang/String;ZZZLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    iput-wide v7, v0, Lc/t/m/g/z1$a;->i:J

    .line 15
    invoke-static {v1, v5, v5, v6, v4}, Lc/t/m/g/b2;->a(Ljava/lang/String;ZZZLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    iput-wide v7, v0, Lc/t/m/g/z1$a;->k:J

    .line 16
    invoke-static {v1, v5, v6, v5, v4}, Lc/t/m/g/b2;->a(Ljava/lang/String;ZZZLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    iput-wide v7, v0, Lc/t/m/g/z1$a;->m:J

    .line 17
    invoke-static {v1, v5, v6, v6, v4}, Lc/t/m/g/b2;->a(Ljava/lang/String;ZZZLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    iput-wide v7, v0, Lc/t/m/g/z1$a;->o:J

    .line 18
    invoke-static {v1, v6, v5, v5, v4}, Lc/t/m/g/b2;->a(Ljava/lang/String;ZZZLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    iput-wide v7, v0, Lc/t/m/g/z1$a;->j:J

    .line 19
    invoke-static {v1, v6, v5, v6, v4}, Lc/t/m/g/b2;->a(Ljava/lang/String;ZZZLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    iput-wide v7, v0, Lc/t/m/g/z1$a;->l:J

    .line 20
    invoke-static {v1, v6, v6, v5, v4}, Lc/t/m/g/b2;->a(Ljava/lang/String;ZZZLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    iput-wide v7, v0, Lc/t/m/g/z1$a;->n:J

    .line 21
    invoke-static {v1, v6, v6, v6, v4}, Lc/t/m/g/b2;->a(Ljava/lang/String;ZZZLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    iput-wide v4, v0, Lc/t/m/g/z1$a;->p:J

    .line 24
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Lc/t/m/g/z1;->a()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 25
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 26
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    .line 27
    invoke-static {p1}, Lc/t/m/g/b5;->c([Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 28
    array-length v1, p1

    iput v1, v0, Lc/t/m/g/z1$a;->r:I

    .line 29
    array-length v1, p1

    :goto_0
    if-ge v6, v1, :cond_1

    aget-object v4, p1, v6

    .line 30
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_1

    .line 31
    :cond_0
    iget-wide v7, v0, Lc/t/m/g/z1$a;->q:J

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v4

    add-long/2addr v7, v4

    iput-wide v7, v0, Lc/t/m/g/z1$a;->q:J

    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 37
    :cond_1
    iput-wide v2, v0, Lc/t/m/g/z1$a;->t:J

    iput-wide v2, v0, Lc/t/m/g/z1$a;->s:J

    const-string p1, "mounted"

    .line 39
    :try_start_0
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 40
    new-instance p1, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 41
    invoke-virtual {p1}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v1

    iput-wide v1, v0, Lc/t/m/g/z1$a;->s:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    .line 44
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lc/t/m/g/b2;->d:Ljava/lang/String;

    const-string v2, "MonitorUploadTask: getDiskSpaceRemainExternal error."

    invoke-static {v1, v2, p1}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 47
    :cond_2
    :goto_2
    :try_start_1
    new-instance p1, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getRootDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 48
    invoke-virtual {p1}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v1

    iput-wide v1, v0, Lc/t/m/g/z1$a;->t:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    .line 50
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lc/t/m/g/b2;->d:Ljava/lang/String;

    const-string v2, "MonitorUploadTask: getDiskSpaceRemainInternal error."

    invoke-static {v1, v2, p1}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3
    :goto_3
    return-object v0
.end method

.method public c()V
    .locals 3

    .line 1
    :try_start_0
    iget-object v0, p0, Lc/t/m/g/b2;->c:Lc/t/m/g/z1;

    invoke-virtual {p0, v0}, Lc/t/m/g/b2;->b(Lc/t/m/g/z1;)Lc/t/m/g/z1$a;

    move-result-object v0

    .line 2
    iget-object v1, p0, Lc/t/m/g/b2;->c:Lc/t/m/g/z1;

    invoke-virtual {v1, v0}, Lc/t/m/g/z1;->a(Lc/t/m/g/z1$a;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 4
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lc/t/m/g/b2;->d:Ljava/lang/String;

    const-string v2, "MonitorUploadTask: getMonitorFileData error."

    invoke-static {v1, v2, v0}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 7
    :cond_0
    :goto_0
    iget-object v0, p0, Lc/t/m/g/b2;->c:Lc/t/m/g/z1;

    invoke-static {v0}, Lc/t/m/g/b2;->a(Lc/t/m/g/z1;)V

    return-void
.end method
