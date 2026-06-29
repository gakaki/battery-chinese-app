.class public Lc/t/m/g/a2;
.super Lc/t/m/g/i3;
.source "TML"

# interfaces
.implements Lc/t/m/g/w1;


# static fields
.field public static final l:Ljava/text/SimpleDateFormat;


# instance fields
.field public final e:Ljava/lang/String;

.field public final f:Lc/t/m/g/z1;

.field public final g:Ljava/lang/StringBuffer;

.field public final h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "[B>;>;"
        }
    .end annotation
.end field

.field public i:Z

.field public j:J

.field public k:J


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-string v0, "yyyyMMddHHmmss"

    .line 1
    invoke-static {v0}, Lc/t/m/g/c4;->b(Ljava/lang/String;)Ljava/text/SimpleDateFormat;

    move-result-object v0

    sput-object v0, Lc/t/m/g/a2;->l:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method public constructor <init>(Lc/t/m/g/z1;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Lc/t/m/g/i3;-><init>()V

    .line 58
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lc/t/m/g/a2;->h:Ljava/util/List;

    const/4 v0, 0x0

    .line 64
    iput-boolean v0, p0, Lc/t/m/g/a2;->i:Z

    const-wide/16 v0, 0x0

    .line 66
    iput-wide v0, p0, Lc/t/m/g/a2;->j:J

    .line 67
    iput-wide v0, p0, Lc/t/m/g/a2;->k:J

    .line 68
    iput-object p1, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ReflowImpl"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lc/t/m/g/z1;->m()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lc/t/m/g/a2;->e:Ljava/lang/String;

    .line 70
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Lc/t/m/g/z1;->f()I

    move-result p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuffer;-><init>(I)V

    iput-object v0, p0, Lc/t/m/g/a2;->g:Ljava/lang/StringBuffer;

    return-void
.end method

.method public static synthetic a(Lc/t/m/g/a2;)Lc/t/m/g/z1;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    return-object p0
.end method

.method public static a(Lc/t/m/g/z1;)Ljava/lang/String;
    .locals 2

    .line 191
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lc/t/m/g/z1;->u()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "_"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Lc/t/m/g/a2;->l:Ljava/text/SimpleDateFormat;

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {p0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic b(Lc/t/m/g/a2;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/a2;->e:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public a(Landroid/os/Looper;)I
    .locals 2

    .line 2
    iget-object p1, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {p1}, Lc/t/m/g/z1;->a()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lc/t/m/g/k4;->a(Ljava/lang/String;)Z

    .line 4
    iget-object p1, p0, Lc/t/m/g/a2;->e:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "start reflow id: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {v1}, Lc/t/m/g/z1;->l()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", cacheDir="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {v1}, Lc/t/m/g/z1;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x3e9

    const-wide/16 v0, 0x0

    .line 5
    invoke-virtual {p0, p1, v0, v1}, Lc/t/m/g/i3;->a(IJ)Z

    const/4 p1, 0x0

    return p1
.end method

.method public a()Ljava/lang/String;
    .locals 1

    .line 6
    iget-object v0, p0, Lc/t/m/g/a2;->e:Ljava/lang/String;

    return-object v0
.end method

.method public a(Landroid/os/Message;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 15
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x3eb

    if-eq v0, v1, :cond_0

    .line 16
    iget-object v0, p0, Lc/t/m/g/a2;->e:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "handleInnerMessage:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 17
    :cond_0
    iget v0, p1, Landroid/os/Message;->what:I

    const-wide/32 v1, 0x1b7740

    const/4 v3, 0x1

    const/4 v4, 0x0

    const-wide/16 v5, 0x7530

    const/16 v7, 0x3f0

    const/16 v8, 0x3ed

    const/16 v9, 0x3ec

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 57
    :pswitch_0
    invoke-virtual {p0}, Lc/t/m/g/i3;->d()Landroid/os/Handler;

    move-result-object p1

    invoke-static {p1, v7}, Lc/t/m/g/n4;->a(Landroid/os/Handler;I)V

    .line 58
    invoke-virtual {p0, v7, v5, v6}, Lc/t/m/g/i3;->a(IJ)Z

    .line 60
    iget-wide v0, p0, Lc/t/m/g/a2;->j:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-eqz p1, :cond_2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v7, p0, Lc/t/m/g/a2;->j:J

    sub-long/2addr v0, v7

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    cmp-long p1, v0, v5

    if-lez p1, :cond_2

    .line 62
    invoke-virtual {p0}, Lc/t/m/g/a2;->h()V

    .line 63
    invoke-virtual {p0}, Lc/t/m/g/a2;->i()V

    .line 64
    iput-wide v2, p0, Lc/t/m/g/a2;->k:J

    iput-wide v2, p0, Lc/t/m/g/a2;->j:J

    return-void

    .line 74
    :pswitch_1
    invoke-virtual {p0}, Lc/t/m/g/i3;->d()Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0x3ef

    invoke-static {v0, v1}, Lc/t/m/g/n4;->a(Landroid/os/Handler;I)V

    .line 75
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lc/t/m/g/w1$a;

    .line 78
    invoke-virtual {p0}, Lc/t/m/g/a2;->h()V

    .line 79
    invoke-virtual {p0}, Lc/t/m/g/a2;->i()V

    .line 81
    sget-object v0, Lc/t/m/g/w1$a;->a:Lc/t/m/g/w1$a;

    if-ne p1, v0, :cond_2

    const-string p1, "forceUpload"

    .line 83
    invoke-virtual {p0, p1}, Lc/t/m/g/a2;->d(Ljava/lang/String;)V

    .line 84
    invoke-virtual {p0, v3}, Lc/t/m/g/a2;->a(Z)V

    return-void

    .line 85
    :pswitch_2
    invoke-virtual {p0}, Lc/t/m/g/i3;->d()Landroid/os/Handler;

    move-result-object p1

    const/16 v0, 0x3ee

    invoke-static {p1, v0}, Lc/t/m/g/n4;->a(Landroid/os/Handler;I)V

    .line 86
    invoke-virtual {p0, v4}, Lc/t/m/g/a2;->a(Z)V

    return-void

    .line 87
    :pswitch_3
    invoke-virtual {p0}, Lc/t/m/g/i3;->d()Landroid/os/Handler;

    move-result-object p1

    invoke-static {p1, v8}, Lc/t/m/g/n4;->a(Landroid/os/Handler;I)V

    .line 88
    invoke-virtual {p0, v8, v1, v2}, Lc/t/m/g/i3;->a(IJ)Z

    .line 91
    invoke-virtual {p0, v4}, Lc/t/m/g/a2;->a(Z)V

    .line 93
    invoke-virtual {p0}, Lc/t/m/g/a2;->g()V

    return-void

    .line 94
    :pswitch_4
    invoke-virtual {p0}, Lc/t/m/g/i3;->d()Landroid/os/Handler;

    move-result-object p1

    invoke-static {p1, v9}, Lc/t/m/g/n4;->a(Landroid/os/Handler;I)V

    .line 95
    iget-object p1, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {p1}, Lc/t/m/g/z1;->b()J

    move-result-wide v0

    invoke-virtual {p0, v9, v0, v1}, Lc/t/m/g/i3;->a(IJ)Z

    .line 98
    invoke-virtual {p0}, Lc/t/m/g/a2;->h()V

    .line 99
    invoke-virtual {p0}, Lc/t/m/g/a2;->i()V

    .line 102
    iget-object p1, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {p1}, Lc/t/m/g/z1;->s()Lc/t/m/g/z1$b;

    move-result-object p1

    sget-object v0, Lc/t/m/g/z1$b;->c:Lc/t/m/g/z1$b;

    if-ne p1, v0, :cond_2

    .line 103
    invoke-virtual {p0, v4}, Lc/t/m/g/a2;->a(Z)V

    return-void

    .line 104
    :pswitch_5
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lc/t/m/g/a2;->c(Ljava/lang/String;)V

    return-void

    .line 165
    :pswitch_6
    invoke-virtual {p0}, Lc/t/m/g/a2;->h()V

    .line 166
    invoke-virtual {p0}, Lc/t/m/g/a2;->i()V

    .line 167
    iget-object p1, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {p1}, Lc/t/m/g/z1;->B()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "shutdown"

    .line 168
    invoke-virtual {p0, p1}, Lc/t/m/g/a2;->d(Ljava/lang/String;)V

    .line 171
    :cond_1
    invoke-virtual {p0}, Lc/t/m/g/a2;->l()V

    .line 172
    invoke-virtual {p0}, Lc/t/m/g/i3;->d()Landroid/os/Handler;

    move-result-object p1

    invoke-static {p1}, Lc/t/m/g/n4;->b(Landroid/os/Handler;)V

    return-void

    .line 173
    :pswitch_7
    invoke-virtual {p0}, Lc/t/m/g/i3;->d()Landroid/os/Handler;

    move-result-object p1

    const/16 v0, 0x3e9

    invoke-static {p1, v0}, Lc/t/m/g/n4;->a(Landroid/os/Handler;I)V

    .line 174
    new-instance p1, Lc/t/m/g/b2;

    iget-object v0, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    iget-object v4, p0, Lc/t/m/g/a2;->e:Ljava/lang/String;

    invoke-direct {p1, v0, v4}, Lc/t/m/g/b2;-><init>(Lc/t/m/g/z1;Ljava/lang/String;)V

    invoke-static {v3, p1}, Lc/t/m/g/h5;->a(ILc/t/m/g/r4;)V

    .line 176
    invoke-virtual {p0}, Lc/t/m/g/a2;->l()V

    .line 177
    iget-object p1, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {p1}, Lc/t/m/g/z1;->b()J

    move-result-wide v3

    const-wide/16 v10, 0x2710

    invoke-static {v10, v11, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    invoke-virtual {p0, v9, v3, v4}, Lc/t/m/g/i3;->a(IJ)Z

    .line 178
    invoke-virtual {p0, v8, v1, v2}, Lc/t/m/g/i3;->a(IJ)Z

    .line 179
    invoke-virtual {p0, v7, v5, v6}, Lc/t/m/g/i3;->a(IJ)Z

    :cond_2
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x3e9
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public a(Lc/t/m/g/w1$a;J)V
    .locals 3

    .line 13
    invoke-virtual {p0}, Lc/t/m/g/i3;->d()Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0x3ef

    const/4 v2, 0x0

    invoke-static {v0, v1, v2, v2, p1}, Lc/t/m/g/n4;->a(Landroid/os/Handler;IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 14
    invoke-virtual {p0}, Lc/t/m/g/i3;->d()Landroid/os/Handler;

    move-result-object v0

    invoke-static {v0, p1, p2, p3}, Lc/t/m/g/n4;->a(Landroid/os/Handler;Landroid/os/Message;J)Z

    return-void
.end method

.method public a(Lc/t/m/g/y4$a;)V
    .locals 2

    .line 8
    sget-object v0, Lc/t/m/g/y4$a;->a:Lc/t/m/g/y4$a;

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    const/16 p1, 0x3ee

    const-wide/16 v0, 0x3a98

    .line 12
    invoke-virtual {p0, p1, v0, v1}, Lc/t/m/g/i3;->a(IJ)Z

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 3

    .line 7
    invoke-virtual {p0}, Lc/t/m/g/i3;->d()Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0x3eb

    const/4 v2, 0x0

    invoke-static {v0, v1, v2, v2, p1}, Lc/t/m/g/n4;->b(Landroid/os/Handler;IIILjava/lang/Object;)Z

    return-void
.end method

.method public final a(Z)V
    .locals 10

    .line 180
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 181
    invoke-static {}, Lc/t/m/g/f2;->a()Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "_time_l_u_fs"

    invoke-virtual {p0, v3}, Lc/t/m/g/a2;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide/16 v5, 0x0

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-static {v2, v4, v5}, Lc/t/m/g/f5;->a(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    sub-long v4, v0, v4

    .line 182
    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v4

    const-wide/32 v6, 0xea60

    const/4 v2, 0x1

    cmp-long v8, v4, v6

    if-gez v8, :cond_0

    if-nez p1, :cond_0

    const/4 v6, 0x1

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    .line 184
    :goto_0
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v7

    if-eqz v7, :cond_1

    iget-object v7, p0, Lc/t/m/g/a2;->e:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "uploadLocalFiles: force="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v9, ", dt="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ", ignore="

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v7, v4}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    if-eqz v6, :cond_2

    return-void

    .line 188
    :cond_2
    invoke-static {}, Lc/t/m/g/f2;->a()Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-virtual {p0, v3}, Lc/t/m/g/a2;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v4, v3, v0}, Lc/t/m/g/f5;->b(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;)V

    .line 190
    new-instance v0, Lc/t/m/g/c2;

    iget-object v1, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    iget-object v3, p0, Lc/t/m/g/a2;->e:Ljava/lang/String;

    invoke-direct {v0, v1, p1, v3}, Lc/t/m/g/c2;-><init>(Lc/t/m/g/z1;ZLjava/lang/String;)V

    invoke-static {v2, v0}, Lc/t/m/g/h5;->a(ILc/t/m/g/r4;)V

    return-void
.end method

.method public final b(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 2
    iget-object v0, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-static {v0, p1}, Lc/t/m/g/f2;->a(Lc/t/m/g/z1;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public c()V
    .locals 3

    const/16 v0, 0x3ea

    const-wide/16 v1, 0x0

    .line 1
    invoke-virtual {p0, v0, v1, v2}, Lc/t/m/g/i3;->a(IJ)Z

    return-void
.end method

.method public final c(Ljava/lang/String;)V
    .locals 6

    .line 2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lc/t/m/g/a2;->j:J

    .line 3
    iget-object v0, p0, Lc/t/m/g/a2;->g:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 5
    :goto_0
    iget-boolean v2, p0, Lc/t/m/g/a2;->i:Z

    if-nez v2, :cond_2

    .line 6
    iget-object v2, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {v2}, Lc/t/m/g/z1;->w()Ljava/lang/String;

    move-result-object v2

    .line 7
    invoke-static {v2}, Lc/t/m/g/b5;->a(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 8
    iget-object v3, p0, Lc/t/m/g/a2;->g:Ljava/lang/StringBuffer;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    iget-object v3, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {v3}, Lc/t/m/g/z1;->k()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 10
    :cond_1
    iput-boolean v1, p0, Lc/t/m/g/a2;->i:Z

    :cond_2
    if-eqz v0, :cond_3

    .line 14
    iget-object v1, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {v1}, Lc/t/m/g/z1;->v()Ljava/lang/String;

    move-result-object v1

    .line 15
    invoke-static {v1}, Lc/t/m/g/b5;->a(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 16
    iget-object v2, p0, Lc/t/m/g/a2;->g:Ljava/lang/StringBuffer;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {v2}, Lc/t/m/g/z1;->k()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 20
    :cond_3
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v1

    if-eqz v1, :cond_5

    if-nez v0, :cond_4

    iget-wide v1, p0, Lc/t/m/g/a2;->j:J

    iget-wide v3, p0, Lc/t/m/g/a2;->k:J

    sub-long/2addr v1, v3

    .line 21
    invoke-static {v1, v2}, Ljava/lang/Math;->abs(J)J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    cmp-long v5, v1, v3

    if-lez v5, :cond_5

    .line 22
    :cond_4
    iget-wide v1, p0, Lc/t/m/g/a2;->j:J

    iput-wide v1, p0, Lc/t/m/g/a2;->k:J

    .line 23
    iget-object v1, p0, Lc/t/m/g/a2;->e:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "write: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lc/t/m/g/a2;->g:Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->length()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lc/t/m/g/a2;->h:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lc/t/m/g/z4;->a(Z)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    if-nez v0, :cond_7

    .line 27
    iget-object v0, p0, Lc/t/m/g/a2;->g:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {v1}, Lc/t/m/g/z1;->f()I

    move-result v1

    if-ge v0, v1, :cond_6

    goto :goto_1

    .line 30
    :cond_6
    invoke-virtual {p0}, Lc/t/m/g/a2;->h()V

    .line 31
    invoke-virtual {p0, p1}, Lc/t/m/g/a2;->c(Ljava/lang/String;)V

    goto :goto_2

    .line 32
    :cond_7
    :goto_1
    iget-object v0, p0, Lc/t/m/g/a2;->g:Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    iget-object v0, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {v0}, Lc/t/m/g/z1;->k()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 39
    :goto_2
    iget-object p1, p0, Lc/t/m/g/a2;->h:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iget-object v0, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {v0}, Lc/t/m/g/z1;->i()I

    move-result v0

    if-lt p1, v0, :cond_8

    .line 40
    invoke-virtual {p0}, Lc/t/m/g/a2;->i()V

    :cond_8
    return-void
.end method

.method public final d(Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x0

    .line 1
    iput-boolean v0, p0, Lc/t/m/g/a2;->i:Z

    .line 3
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {v1}, Lc/t/m/g/z1;->a()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {v2}, Lc/t/m/g/z1;->u()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v4

    goto :goto_0

    :cond_0
    move-wide v4, v2

    :goto_0
    cmp-long v1, v4, v2

    if-gtz v1, :cond_1

    goto :goto_1

    .line 8
    :cond_1
    iget-object v1, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-static {v1}, Lc/t/m/g/a2;->a(Lc/t/m/g/z1;)Ljava/lang/String;

    move-result-object v1

    .line 9
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {v3}, Lc/t/m/g/z1;->a()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    invoke-virtual {v0, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    .line 12
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lc/t/m/g/a2;->e:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "renameCurWritingFile: ["

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "] , len="

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ", renameFlag="

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " to "

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_1
    return-void
.end method

.method public final g()V
    .locals 2

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2
    iget-object v1, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {v1}, Lc/t/m/g/z1;->u()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3
    iget-object v1, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {v1}, Lc/t/m/g/z1;->e()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 6
    new-instance v1, Lc/t/m/g/a2$a;

    invoke-direct {v1, p0, v0}, Lc/t/m/g/a2$a;-><init>(Lc/t/m/g/a2;Ljava/util/List;)V

    const/4 v0, 0x1

    invoke-static {v0, v1}, Lc/t/m/g/h5;->a(ILc/t/m/g/r4;)V

    return-void
.end method

.method public final h()V
    .locals 7

    .line 1
    iget-object v0, p0, Lc/t/m/g/a2;->g:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 3
    :cond_0
    iget-object v0, p0, Lc/t/m/g/a2;->g:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4
    iget-object v1, p0, Lc/t/m/g/a2;->g:Ljava/lang/StringBuffer;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 6
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    .line 7
    invoke-static {v1}, Lc/t/m/g/b5;->a([B)Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object v2, Lc/t/m/g/r3;->a:[B

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {v2, v1}, Lc/t/m/g/z1;->a([B)[B

    move-result-object v2

    .line 8
    :goto_0
    invoke-static {v2}, Lc/t/m/g/b5;->a([B)Z

    move-result v3

    if-nez v3, :cond_2

    .line 9
    iget-object v3, p0, Lc/t/m/g/a2;->h:Ljava/util/List;

    new-instance v4, Landroid/util/Pair;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-direct {v4, v5, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 12
    :cond_2
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lc/t/m/g/a2;->e:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "processBufferData: srcStrLen="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", srcBytesLen="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v0, v1

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", encBytesLen="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v0, v2

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", combineListSize="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lc/t/m/g/a2;->h:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_1
    return-void
.end method

.method public final i()V
    .locals 3

    .line 1
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lc/t/m/g/a2;->e:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "processCombineDataList: combineBufSize="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lc/t/m/g/a2;->h:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    iget-object v0, p0, Lc/t/m/g/a2;->h:Ljava/util/List;

    invoke-static {v0}, Lc/t/m/g/b5;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 8
    :cond_1
    :try_start_0
    iget-object v0, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {v0}, Lc/t/m/g/z1;->s()Lc/t/m/g/z1$b;

    move-result-object v0

    sget-object v1, Lc/t/m/g/z1$b;->b:Lc/t/m/g/z1$b;

    if-ne v0, v1, :cond_2

    .line 9
    invoke-virtual {p0}, Lc/t/m/g/a2;->k()V

    goto :goto_0

    .line 10
    :cond_2
    iget-object v0, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {v0}, Lc/t/m/g/z1;->s()Lc/t/m/g/z1$b;

    move-result-object v0

    sget-object v1, Lc/t/m/g/z1$b;->c:Lc/t/m/g/z1$b;

    if-ne v0, v1, :cond_3

    .line 11
    invoke-virtual {p0}, Lc/t/m/g/a2;->j()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 14
    :try_start_1
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lc/t/m/g/a2;->e:Ljava/lang/String;

    const-string v2, "processCombineDataList error."

    invoke-static {v1, v2, v0}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 17
    :cond_3
    :goto_0
    iget-object v0, p0, Lc/t/m/g/a2;->h:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void

    :catchall_1
    move-exception v0

    iget-object v1, p0, Lc/t/m/g/a2;->h:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 18
    throw v0
.end method

.method public final j()V
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 3
    new-instance v3, Ljava/io/File;

    iget-object v4, v0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {v4}, Lc/t/m/g/z1;->a()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {v5}, Lc/t/m/g/z1;->u()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    const-string v5, "_time_create_w_f"

    if-nez v4, :cond_0

    .line 5
    invoke-static {}, Lc/t/m/g/f2;->a()Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-virtual {v0, v5}, Lc/t/m/g/a2;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-static {v4, v6, v7}, Lc/t/m/g/f5;->b(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;)V

    .line 6
    invoke-virtual {v3}, Ljava/io/File;->createNewFile()Z

    .line 8
    :cond_0
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v6

    .line 10
    new-instance v4, Ljava/io/FileOutputStream;

    const/4 v8, 0x1

    invoke-direct {v4, v3, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 11
    iget-object v9, v0, Lc/t/m/g/a2;->h:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_1

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/util/Pair;

    .line 12
    iget-object v10, v10, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v10, [B

    invoke-virtual {v4, v10}, Ljava/io/FileOutputStream;->write([B)V

    goto :goto_0

    .line 14
    :cond_1
    invoke-static {v4}, Lc/t/m/g/p4;->a(Ljava/io/Closeable;)V

    .line 16
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v9

    .line 18
    invoke-static {}, Lc/t/m/g/f2;->a()Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-virtual {v0, v5}, Lc/t/m/g/a2;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-static {v4, v5, v11}, Lc/t/m/g/f5;->a(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .line 20
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v11

    iget-object v3, v0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {v3}, Lc/t/m/g/z1;->j()J

    move-result-wide v13

    const/4 v3, 0x0

    cmp-long v15, v11, v13

    if-ltz v15, :cond_2

    const/4 v11, 0x1

    goto :goto_1

    :cond_2
    const/4 v11, 0x0

    :goto_1
    sub-long v12, v1, v4

    .line 21
    invoke-static {v12, v13}, Ljava/lang/Math;->abs(J)J

    move-result-wide v14

    const-wide/32 v16, 0xf731400

    cmp-long v18, v14, v16

    if-lez v18, :cond_3

    goto :goto_2

    :cond_3
    const/4 v8, 0x0

    .line 23
    :goto_2
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v3

    if-eqz v3, :cond_4

    iget-object v3, v0, Lc/t/m/g/a2;->e:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "processCombineDataListOffline: needRename=["

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v15, ", "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move/from16 v16, v8

    const-string v8, "], writeSize="

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v8, v11

    move-wide/from16 v17, v12

    sub-long v11, v9, v6

    invoke-virtual {v14, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v11, "("

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, "), curT="

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", createTime="

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", dt="

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v1, v17

    invoke-virtual {v14, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_4
    move/from16 v16, v8

    move v8, v11

    :goto_3
    if-nez v8, :cond_6

    if-eqz v16, :cond_5

    goto :goto_4

    :cond_5
    return-void

    :cond_6
    :goto_4
    if-eqz v8, :cond_7

    const-string v1, "exceedFileSize"

    goto :goto_5

    :cond_7
    const-string v1, "exceedThreeDays"

    .line 28
    :goto_5
    invoke-virtual {v0, v1}, Lc/t/m/g/a2;->d(Ljava/lang/String;)V

    return-void
.end method

.method public final k()V
    .locals 10

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 3
    iget-object v1, p0, Lc/t/m/g/a2;->h:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x3b

    const/16 v3, 0x2c

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v1, v5, :cond_0

    .line 4
    iget-object v1, p0, Lc/t/m/g/a2;->h:Ljava/util/List;

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Pair;

    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, [B

    const-string v6, "1,"

    .line 5
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lc/t/m/g/a2;->h:Ljava/util/List;

    invoke-interface {v6, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/util/Pair;

    iget-object v6, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    array-length v3, v1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 8
    :cond_0
    iget-object v1, p0, Lc/t/m/g/a2;->h:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v6, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/util/Pair;

    .line 9
    iget-object v7, v7, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v7, [B

    array-length v7, v7

    add-int/2addr v6, v7

    goto :goto_0

    .line 11
    :cond_1
    new-array v1, v6, [B

    .line 13
    iget-object v7, p0, Lc/t/m/g/a2;->h:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 15
    iget-object v6, p0, Lc/t/m/g/a2;->h:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v7, 0x0

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/util/Pair;

    .line 16
    iget-object v9, v8, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v9, v8, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v9, [B

    array-length v9, v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 18
    iget-object v8, v8, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v8, [B

    .line 19
    array-length v9, v8

    invoke-static {v8, v4, v1, v7, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 20
    array-length v8, v8

    add-int/2addr v7, v8

    goto :goto_1

    .line 24
    :cond_2
    :goto_2
    iget-object v2, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    array-length v3, v1

    int-to-long v6, v3

    invoke-static {v2, v6, v7}, Lc/t/m/g/f2;->a(Lc/t/m/g/z1;J)Z

    move-result v2

    .line 26
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 27
    iget-object v3, p0, Lc/t/m/g/a2;->e:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "processCombineDataList: allBytesLength="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v7, v1

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", listSize="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lc/t/m/g/a2;->h:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", exceedMobileTraffic="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 28
    iget-object v3, p0, Lc/t/m/g/a2;->e:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "processCombineDataList: sbMsgCombine="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    :cond_3
    iget-object v3, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {v3}, Lc/t/m/g/z1;->m()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const-string v6, "CoreLog"

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 31
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {v6}, Lc/t/m/g/z1;->m()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ",Comb,"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "CBUF"

    invoke-static {v3, v0}, Lc/t/m/g/u4;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    if-nez v2, :cond_5

    .line 35
    new-instance v0, Lc/t/m/g/d2;

    iget-object v2, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    iget-object v3, p0, Lc/t/m/g/a2;->e:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-direct {v0, v2, v4, v1, v3}, Lc/t/m/g/d2;-><init>(Lc/t/m/g/z1;Ljava/io/File;[BLjava/lang/String;)V

    invoke-static {v5, v0}, Lc/t/m/g/h5;->a(ILc/t/m/g/r4;)V

    return-void

    .line 37
    :cond_5
    iget-object v0, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {v0}, Lc/t/m/g/z1;->y()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 38
    iget-object v0, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-static {v0}, Lc/t/m/g/a2;->a(Lc/t/m/g/z1;)Ljava/lang/String;

    move-result-object v0

    .line 39
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lc/t/m/g/a2;->f:Lc/t/m/g/z1;

    invoke-virtual {v3}, Lc/t/m/g/z1;->a()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2, v1, v4}, Lc/t/m/g/k4;->a(Ljava/io/File;[BZ)Z

    .line 40
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v2

    if-eqz v2, :cond_6

    iget-object v2, p0, Lc/t/m/g/a2;->e:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "processCombineDataList: exceedMobileTraffic, fileName="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", lenBytes="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v0, v1

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    return-void
.end method

.method public final l()V
    .locals 2

    .line 1
    iget-object v0, p0, Lc/t/m/g/a2;->g:Ljava/lang/StringBuffer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 2
    iget-object v0, p0, Lc/t/m/g/a2;->h:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 3
    iput-boolean v1, p0, Lc/t/m/g/a2;->i:Z

    .line 5
    invoke-virtual {p0}, Lc/t/m/g/a2;->g()V

    return-void
.end method
