.class Lcom/g/gysdk/view/ELoginActivity$3$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/view/ELoginActivity$3;->b()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/g/gysdk/view/ELoginActivity$3;


# direct methods
.method constructor <init>(Lcom/g/gysdk/view/ELoginActivity$3;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/view/ELoginActivity$3$1;->a:Lcom/g/gysdk/view/ELoginActivity$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity$3$1;->a:Lcom/g/gysdk/view/ELoginActivity$3;

    iget-object v0, v0, Lcom/g/gysdk/view/ELoginActivity$3;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-static {v0}, Lcom/g/gysdk/view/ELoginActivity;->f(Lcom/g/gysdk/view/ELoginActivity;)V

    return-void
.end method
