.class Lcom/mtxny/ibms/datepicker/PickerView$ScrollHandler;
.super Landroid/os/Handler;
.source "PickerView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/datepicker/PickerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ScrollHandler"
.end annotation


# instance fields
.field private mWeakView:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/mtxny/ibms/datepicker/PickerView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Lcom/mtxny/ibms/datepicker/PickerView;)V
    .locals 1

    .line 96
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 97
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/mtxny/ibms/datepicker/PickerView$ScrollHandler;->mWeakView:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method synthetic constructor <init>(Lcom/mtxny/ibms/datepicker/PickerView;Lcom/mtxny/ibms/datepicker/PickerView$1;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/datepicker/PickerView$ScrollHandler;-><init>(Lcom/mtxny/ibms/datepicker/PickerView;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 0

    .line 102
    iget-object p1, p0, Lcom/mtxny/ibms/datepicker/PickerView$ScrollHandler;->mWeakView:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/datepicker/PickerView;

    if-nez p1, :cond_0

    return-void

    .line 105
    :cond_0
    invoke-static {p1}, Lcom/mtxny/ibms/datepicker/PickerView;->access$100(Lcom/mtxny/ibms/datepicker/PickerView;)V

    return-void
.end method
