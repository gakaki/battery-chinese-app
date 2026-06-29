.class Lcom/g/gysdk/view/ELoginActivity$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/g/gysdk/EloginActivityParam$UIErrorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/view/ELoginActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/g/gysdk/view/ELoginActivity;


# direct methods
.method constructor <init>(Lcom/g/gysdk/view/ELoginActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/view/ELoginActivity$1;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity$1;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-static {v0}, Lcom/g/gysdk/view/ELoginActivity;->a(Lcom/g/gysdk/view/ELoginActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
