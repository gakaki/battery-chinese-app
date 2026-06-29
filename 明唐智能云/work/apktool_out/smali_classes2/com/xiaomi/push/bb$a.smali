.class Lcom/xiaomi/push/bb$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/push/bb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/xiaomi/push/bb;

.field a:Ljava/lang/String;

.field b:Ljava/lang/String;

.field c:Ljava/lang/String;

.field d:Ljava/lang/String;


# direct methods
.method private constructor <init>(Lcom/xiaomi/push/bb;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/push/bb$a;->a:Lcom/xiaomi/push/bb;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/xiaomi/push/bb$a;->a:Ljava/lang/String;

    iput-object p1, p0, Lcom/xiaomi/push/bb$a;->b:Ljava/lang/String;

    iput-object p1, p0, Lcom/xiaomi/push/bb$a;->c:Ljava/lang/String;

    iput-object p1, p0, Lcom/xiaomi/push/bb$a;->d:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/xiaomi/push/bb;Lcom/xiaomi/push/bc;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/xiaomi/push/bb$a;-><init>(Lcom/xiaomi/push/bb;)V

    return-void
.end method
