.class public Lcom/amap/api/col/3sl/od;
.super Ljava/lang/Object;
.source "Table.java"


# static fields
.field public static final a:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/nio/charset/Charset;",
            ">;"
        }
    .end annotation
.end field

.field private static final b:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/nio/charset/CharsetDecoder;",
            ">;"
        }
    .end annotation
.end field

.field private static final c:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/nio/CharBuffer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 36
    new-instance v0, Lcom/amap/api/col/3sl/od$1;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/od$1;-><init>()V

    sput-object v0, Lcom/amap/api/col/3sl/od;->b:Ljava/lang/ThreadLocal;

    .line 42
    new-instance v0, Lcom/amap/api/col/3sl/od$2;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/od$2;-><init>()V

    sput-object v0, Lcom/amap/api/col/3sl/od;->a:Ljava/lang/ThreadLocal;

    .line 48
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/amap/api/col/3sl/od;->c:Ljava/lang/ThreadLocal;

    return-void
.end method
