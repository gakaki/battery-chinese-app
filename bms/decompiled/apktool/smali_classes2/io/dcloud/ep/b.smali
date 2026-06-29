.class public Lio/dcloud/ep/b;
.super Ljava/lang/Object;


# static fields
.field private static a:Ljava/lang/String; = "X7YBPqS7I0cDrWg8xDIfY0YVZCGmXWQ5ugQWJrvTAemwpG4BtP7JHZQa8SEE90C9\r/jOaV/jrBnYbCXcLfwIDAQAB\r"

.field static b:[C

.field static c:[C

.field private static d:Ljava/lang/String;

.field private static e:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x1a

    new-array v0, v0, [C

    fill-array-data v0, :array_0

    sput-object v0, Lio/dcloud/ep/b;->b:[C

    const/16 v0, 0x47

    new-array v0, v0, [C

    fill-array-data v0, :array_1

    sput-object v0, Lio/dcloud/ep/b;->c:[C

    return-void

    nop

    :array_0
    .array-data 2
        0x78s
        0x76s
        0x2fs
        0x74s
        0x45s
        0x43s
        0x44s
        0x62s
        0x69s
        0x41s
        0x44s
        0x78s
        0x4cs
        0x77s
        0x79s
        0x71s
        0x62s
        0x65s
        0x30s
        0x47s
        0x62s
        0x66s
        0x47s
        0x36s
        0x74s
        0x63s
    .end array-data

    :array_1
    .array-data 2
        0x48s
        0x42s
        0x79s
        0x57s
        0x6as
        0x55s
        0x48s
        0x67s
        0x6ds
        0x33s
        0x43s
        0x70s
        0x5as
        0x61s
        0x63s
        0x72s
        0x49s
        0x78s
        0x4bs
        0x41s
        0x34s
        0x4as
        0x53s
        0x57s
        0x6bs
        0x79s
        0x62s
        0x73s
        0x79s
        0x59s
        0x63s
        0x4fs
        0x79s
        0x33s
        0x44s
        0x76s
        0x32s
        0x74s
        0x79s
        0x4es
        0x77s
        0x4es
        0x41s
        0x36s
        0x4es
        0x61s
        0x44s
        0x4fs
        0x75s
        0x50s
        0x69s
        0x52s
        0x4bs
        0x62s
        0x70s
        0x4es
        0x79s
        0x71s
        0x41s
        0x30s
        0x57s
        0x79s
        0x6cs
        0x4bs
        0x46s
        0x65s
        0x39s
        0x58s
        0x71s
        0x6ds
        0x65s
    .end array-data
.end method

.method static a()Ljava/lang/String;
    .locals 1

    const-string v0, "CBQNDHUQDBUTEhUOFAkNBSo2YTNkODhmYS00YmEwLTQ3OWYtOTQyMi1lNWFhYmUxNTg5N2IxMjg="

    return-object v0
.end method

.method static a(Landroid/content/Context;B)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "type"
        }
    .end annotation

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    const/4 p0, 0x2

    if-ne p1, p0, :cond_2

    sget-object p0, Lio/dcloud/ep/b;->d:Ljava/lang/String;

    .line 1
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lio/dcloud/ep/b;->b()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance p1, Lio/dcloud/ep/b$a;

    invoke-direct {p1}, Lio/dcloud/ep/b$a;-><init>()V

    invoke-static {p1}, Lio/dcloud/ep/K;->j(Lio/dcloud/ep/K$a;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lio/dcloud/ep/b;->d:Ljava/lang/String;

    :cond_1
    sget-object p0, Lio/dcloud/ep/b;->d:Ljava/lang/String;

    return-object p0

    :cond_2
    sget-object p0, Lio/dcloud/ep/b;->e:Ljava/lang/String;

    .line 11
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 12
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "libso.so"

    invoke-static {p1}, Lio/dcloud/common/adapter/util/PlatformUtil;->getFileContent4S(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\r"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lio/dcloud/ep/b;->b:[C

    const/4 v1, 0x0

    .line 13
    invoke-static {v0, v1}, Lio/dcloud/ep/b;->a([CI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lio/dcloud/ep/b;->c:[C

    invoke-static {v0}, Lio/dcloud/ep/b;->a([C)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Lio/dcloud/ep/b;->a:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lio/dcloud/ep/b;->e:Ljava/lang/String;

    :cond_3
    sget-object p0, Lio/dcloud/ep/b;->e:Ljava/lang/String;

    return-object p0
.end method

.method private static a([C)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "args"
        }
    .end annotation

    .line 16
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p0}, Ljava/lang/String;-><init>([C)V

    const-string/jumbo p0, "y"

    const-string v1, ""

    invoke-virtual {v0, p0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static a([CI)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "args",
            "count"
        }
    .end annotation

    .line 17
    new-instance p1, Ljava/lang/String;

    array-length v0, p0

    add-int/lit8 v0, v0, -0x3

    const/4 v1, 0x2

    invoke-direct {p1, p0, v1, v0}, Ljava/lang/String;-><init>([CII)V

    const-string p0, "b"

    const-string v0, ""

    invoke-virtual {p1, p0, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static b()Ljava/lang/String;
    .locals 1

    const-string v0, "M"

    return-object v0
.end method
