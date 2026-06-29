.class public final Lcom/dcloud/zxing2/ChecksumException;
.super Lcom/dcloud/zxing2/ReaderException;
.source "r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9"


# static fields
.field private static final INSTANCE:Lcom/dcloud/zxing2/ChecksumException;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcom/dcloud/zxing2/ChecksumException;

    invoke-direct {v0}, Lcom/dcloud/zxing2/ChecksumException;-><init>()V

    sput-object v0, Lcom/dcloud/zxing2/ChecksumException;->INSTANCE:Lcom/dcloud/zxing2/ChecksumException;

    .line 3
    sget-object v1, Lcom/dcloud/zxing2/ReaderException;->NO_TRACE:[Ljava/lang/StackTraceElement;

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/dcloud/zxing2/ReaderException;-><init>()V

    return-void
.end method

.method private constructor <init>(Ljava/lang/Throwable;)V
    .locals 0

    .line 2
    invoke-direct {p0, p1}, Lcom/dcloud/zxing2/ReaderException;-><init>(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static getChecksumInstance()Lcom/dcloud/zxing2/ChecksumException;
    .locals 1

    .line 1
    sget-boolean v0, Lcom/dcloud/zxing2/ReaderException;->isStackTrace:Z

    if-eqz v0, :cond_0

    new-instance v0, Lcom/dcloud/zxing2/ChecksumException;

    invoke-direct {v0}, Lcom/dcloud/zxing2/ChecksumException;-><init>()V

    return-object v0

    :cond_0
    sget-object v0, Lcom/dcloud/zxing2/ChecksumException;->INSTANCE:Lcom/dcloud/zxing2/ChecksumException;

    return-object v0
.end method

.method public static getChecksumInstance(Ljava/lang/Throwable;)Lcom/dcloud/zxing2/ChecksumException;
    .locals 1

    .line 2
    sget-boolean v0, Lcom/dcloud/zxing2/ReaderException;->isStackTrace:Z

    if-eqz v0, :cond_0

    new-instance v0, Lcom/dcloud/zxing2/ChecksumException;

    invoke-direct {v0, p0}, Lcom/dcloud/zxing2/ChecksumException;-><init>(Ljava/lang/Throwable;)V

    return-object v0

    :cond_0
    sget-object p0, Lcom/dcloud/zxing2/ChecksumException;->INSTANCE:Lcom/dcloud/zxing2/ChecksumException;

    return-object p0
.end method
