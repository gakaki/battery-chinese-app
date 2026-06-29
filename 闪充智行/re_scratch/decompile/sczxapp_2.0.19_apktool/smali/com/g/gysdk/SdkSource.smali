.class public Lcom/g/gysdk/SdkSource;
.super Lcom/getui/gtc/dim/DimSource;


# static fields
.field public static final INSTANCE:Lcom/g/gysdk/SdkSource;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/g/gysdk/SdkSource;

    invoke-direct {v0}, Lcom/g/gysdk/SdkSource;-><init>()V

    sput-object v0, Lcom/g/gysdk/SdkSource;->INSTANCE:Lcom/g/gysdk/SdkSource;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/getui/gtc/dim/DimSource;-><init>()V

    return-void
.end method


# virtual methods
.method public get(Ljava/lang/Object;Lcom/getui/gtc/dim/DimCallback;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<P:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(TP;",
            "Lcom/getui/gtc/dim/DimCallback<",
            "TP;TV;>;)TV;"
        }
    .end annotation

    const-string v0, "dim sys call from gy"

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    if-eqz p2, :cond_0

    invoke-interface {p2, p1}, Lcom/getui/gtc/dim/DimCallback;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method
