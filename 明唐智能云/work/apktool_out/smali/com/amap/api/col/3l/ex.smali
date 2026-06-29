.class public final Lcom/amap/api/col/3l/ex;
.super Lcom/amap/api/offlineservice/a;
.source "OfflineMapPage.java"

# interfaces
.implements Landroid/text/TextWatcher;
.implements Landroid/view/View$OnTouchListener;
.implements Landroid/widget/AbsListView$OnScrollListener;
.implements Lcom/amap/api/maps/offlinemap/OfflineMapManager$OfflineLoadedListener;
.implements Lcom/amap/api/maps/offlinemap/OfflineMapManager$OfflineMapDownloadListener;


# instance fields
.field private b:Landroid/widget/ImageView;

.field private c:Landroid/widget/RelativeLayout;

.field private d:Lcom/amap/api/maps/offlinemap/DownLoadExpandListView;

.field private e:Landroid/widget/ListView;

.field private f:Landroid/widget/ExpandableListView;

.field private g:Landroid/widget/ImageView;

.field private h:Landroid/widget/ImageView;

.field private i:Landroid/widget/AutoCompleteTextView;

.field private j:Landroid/widget/RelativeLayout;

.field private k:Landroid/widget/RelativeLayout;

.field private l:Landroid/widget/ImageView;

.field private m:Landroid/widget/ImageView;

.field private n:Landroid/widget/RelativeLayout;

.field private o:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/maps/offlinemap/OfflineMapProvince;",
            ">;"
        }
    .end annotation
.end field

.field private p:Lcom/amap/api/col/3l/er;

.field private q:Lcom/amap/api/maps/offlinemap/OfflineMapManager;

.field private r:Lcom/amap/api/col/3l/eq;

.field private s:Lcom/amap/api/col/3l/es;

.field private t:Z

.field private u:Z

.field private v:I

.field private w:J

.field private x:Lcom/amap/api/col/3l/et;

.field private y:Z


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 45
    invoke-direct {p0}, Lcom/amap/api/offlineservice/a;-><init>()V

    .line 62
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/ex;->o:Ljava/util/List;

    const/4 v0, 0x0

    .line 67
    iput-object v0, p0, Lcom/amap/api/col/3l/ex;->q:Lcom/amap/api/maps/offlinemap/OfflineMapManager;

    const/4 v0, 0x1

    .line 73
    iput-boolean v0, p0, Lcom/amap/api/col/3l/ex;->t:Z

    .line 74
    iput-boolean v0, p0, Lcom/amap/api/col/3l/ex;->u:Z

    const/4 v1, -0x1

    .line 75
    iput v1, p0, Lcom/amap/api/col/3l/ex;->v:I

    const-wide/16 v1, 0x0

    .line 76
    iput-wide v1, p0, Lcom/amap/api/col/3l/ex;->w:J

    .line 78
    iput-boolean v0, p0, Lcom/amap/api/col/3l/ex;->y:Z

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3l/ex;)Landroid/widget/AutoCompleteTextView;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/amap/api/col/3l/ex;->i:Landroid/widget/AutoCompleteTextView;

    return-object p0
.end method

.method static synthetic b(Lcom/amap/api/col/3l/ex;)Landroid/widget/ImageView;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/amap/api/col/3l/ex;->l:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic c(Lcom/amap/api/col/3l/ex;)Landroid/widget/ImageView;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/amap/api/col/3l/ex;->m:Landroid/widget/ImageView;

    return-object p0
.end method

.method private f()V
    .locals 3

    .line 161
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->m:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/high16 v1, 0x41900000    # 18.0f

    .line 162
    invoke-virtual {p0, v1}, Lcom/amap/api/col/3l/ex;->a(F)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 163
    iget-object v1, p0, Lcom/amap/api/col/3l/ex;->m:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 164
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->i:Landroid/widget/AutoCompleteTextView;

    const/high16 v1, 0x41f00000    # 30.0f

    invoke-virtual {p0, v1}, Lcom/amap/api/col/3l/ex;->a(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2, v2}, Landroid/widget/AutoCompleteTextView;->setPadding(IIII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 166
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method private g()V
    .locals 3

    .line 227
    invoke-direct {p0}, Lcom/amap/api/col/3l/ex;->i()V

    .line 228
    new-instance v0, Lcom/amap/api/col/3l/es;

    iget-object v1, p0, Lcom/amap/api/col/3l/ex;->q:Lcom/amap/api/maps/offlinemap/OfflineMapManager;

    iget-object v2, p0, Lcom/amap/api/col/3l/ex;->a:Lcom/amap/api/maps/offlinemap/OfflineMapActivity;

    invoke-direct {v0, v1, v2}, Lcom/amap/api/col/3l/es;-><init>(Lcom/amap/api/maps/offlinemap/OfflineMapManager;Lcom/amap/api/maps/offlinemap/OfflineMapActivity;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/ex;->s:Lcom/amap/api/col/3l/es;

    .line 229
    iget-object v1, p0, Lcom/amap/api/col/3l/ex;->e:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method

.method private h()V
    .locals 4

    .line 236
    new-instance v0, Lcom/amap/api/col/3l/eq;

    iget-object v1, p0, Lcom/amap/api/col/3l/ex;->a:Lcom/amap/api/maps/offlinemap/OfflineMapActivity;

    iget-object v2, p0, Lcom/amap/api/col/3l/ex;->q:Lcom/amap/api/maps/offlinemap/OfflineMapManager;

    iget-object v3, p0, Lcom/amap/api/col/3l/ex;->o:Ljava/util/List;

    invoke-direct {v0, v1, p0, v2, v3}, Lcom/amap/api/col/3l/eq;-><init>(Landroid/content/Context;Lcom/amap/api/col/3l/ex;Lcom/amap/api/maps/offlinemap/OfflineMapManager;Ljava/util/List;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/ex;->r:Lcom/amap/api/col/3l/eq;

    .line 237
    iget-object v1, p0, Lcom/amap/api/col/3l/ex;->d:Lcom/amap/api/maps/offlinemap/DownLoadExpandListView;

    invoke-virtual {v1, v0}, Lcom/amap/api/maps/offlinemap/DownLoadExpandListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 238
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->r:Lcom/amap/api/col/3l/eq;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/eq;->notifyDataSetChanged()V

    return-void
.end method

.method private i()V
    .locals 9

    .line 269
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->q:Lcom/amap/api/maps/offlinemap/OfflineMapManager;

    invoke-virtual {v0}, Lcom/amap/api/maps/offlinemap/OfflineMapManager;->getOfflineMapProvinceList()Ljava/util/ArrayList;

    move-result-object v0

    .line 270
    iget-object v1, p0, Lcom/amap/api/col/3l/ex;->o:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 271
    iget-object v1, p0, Lcom/amap/api/col/3l/ex;->o:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 275
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 277
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 279
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 281
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_4

    .line 282
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/amap/api/maps/offlinemap/OfflineMapProvince;

    .line 283
    invoke-virtual {v6}, Lcom/amap/api/maps/offlinemap/OfflineMapProvince;->getCityList()Ljava/util/ArrayList;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v8, 0x1

    if-eq v7, v8, :cond_0

    .line 285
    iget-object v7, p0, Lcom/amap/api/col/3l/ex;->o:Ljava/util/List;

    add-int/lit8 v8, v5, 0x1

    invoke-interface {v7, v8, v6}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_1

    .line 287
    :cond_0
    invoke-virtual {v6}, Lcom/amap/api/maps/offlinemap/OfflineMapProvince;->getProvinceName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "\u9999\u6e2f"

    .line 288
    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 289
    invoke-virtual {v6}, Lcom/amap/api/maps/offlinemap/OfflineMapProvince;->getCityList()Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    :cond_1
    const-string v8, "\u6fb3\u95e8"

    .line 290
    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 291
    invoke-virtual {v6}, Lcom/amap/api/maps/offlinemap/OfflineMapProvince;->getCityList()Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    :cond_2
    const-string v8, "\u5168\u56fd\u6982\u8981\u56fe"

    .line 292
    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 293
    invoke-virtual {v6}, Lcom/amap/api/maps/offlinemap/OfflineMapProvince;->getCityList()Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Ljava/util/ArrayList;->addAll(ILjava/util/Collection;)Z

    goto :goto_1

    .line 296
    :cond_3
    invoke-virtual {v6}, Lcom/amap/api/maps/offlinemap/OfflineMapProvince;->getCityList()Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 302
    :cond_4
    new-instance v0, Lcom/amap/api/maps/offlinemap/OfflineMapProvince;

    invoke-direct {v0}, Lcom/amap/api/maps/offlinemap/OfflineMapProvince;-><init>()V

    const-string v5, "\u57fa\u672c\u529f\u80fd\u5305+\u76f4\u8f96\u5e02"

    .line 303
    invoke-virtual {v0, v5}, Lcom/amap/api/maps/offlinemap/OfflineMapProvince;->setProvinceName(Ljava/lang/String;)V

    .line 304
    invoke-virtual {v0, v3}, Lcom/amap/api/maps/offlinemap/OfflineMapProvince;->setCityList(Ljava/util/ArrayList;)V

    .line 306
    iget-object v3, p0, Lcom/amap/api/col/3l/ex;->o:Ljava/util/List;

    invoke-interface {v3, v4, v0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 308
    new-instance v0, Lcom/amap/api/maps/offlinemap/OfflineMapProvince;

    invoke-direct {v0}, Lcom/amap/api/maps/offlinemap/OfflineMapProvince;-><init>()V

    const-string v3, "\u76f4\u8f96\u5e02"

    .line 309
    invoke-virtual {v0, v3}, Lcom/amap/api/maps/offlinemap/OfflineMapProvince;->setProvinceName(Ljava/lang/String;)V

    .line 310
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/offlinemap/OfflineMapProvince;->setCityList(Ljava/util/ArrayList;)V

    .line 312
    new-instance v0, Lcom/amap/api/maps/offlinemap/OfflineMapProvince;

    invoke-direct {v0}, Lcom/amap/api/maps/offlinemap/OfflineMapProvince;-><init>()V

    const-string v1, "\u6e2f\u6fb3"

    .line 313
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/offlinemap/OfflineMapProvince;->setProvinceName(Ljava/lang/String;)V

    .line 314
    invoke-virtual {v0, v2}, Lcom/amap/api/maps/offlinemap/OfflineMapProvince;->setCityList(Ljava/util/ArrayList;)V

    .line 315
    iget-object v1, p0, Lcom/amap/api/col/3l/ex;->o:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private j()V
    .locals 3

    .line 540
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->i:Landroid/widget/AutoCompleteTextView;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/AutoCompleteTextView;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 541
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->i:Landroid/widget/AutoCompleteTextView;

    invoke-virtual {v0}, Landroid/widget/AutoCompleteTextView;->clearFocus()V

    .line 542
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->a:Lcom/amap/api/maps/offlinemap/OfflineMapActivity;

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/offlinemap/OfflineMapActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 545
    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodManager;->isActive()Z

    move-result v1

    :cond_0
    if-eqz v1, :cond_1

    .line 548
    iget-object v1, p0, Lcom/amap/api/col/3l/ex;->i:Landroid/widget/AutoCompleteTextView;

    invoke-virtual {v1}, Landroid/widget/AutoCompleteTextView;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_1
    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;)V
    .locals 5

    .line 173
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f070015

    if-ne p1, v0, :cond_0

    .line 175
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->a:Lcom/amap/api/maps/offlinemap/OfflineMapActivity;

    invoke-virtual {p1}, Lcom/amap/api/maps/offlinemap/OfflineMapActivity;->closeScr()V

    return-void

    :cond_0
    const/high16 v0, 0x7f070000

    const/4 v1, 0x1

    const v2, 0x7f020004

    const/high16 v3, 0x7f020000

    const/4 v4, 0x0

    if-ne p1, v0, :cond_2

    .line 178
    iget-boolean p1, p0, Lcom/amap/api/col/3l/ex;->u:Z

    if-eqz p1, :cond_1

    .line 180
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->d:Lcom/amap/api/maps/offlinemap/DownLoadExpandListView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/offlinemap/DownLoadExpandListView;->setVisibility(I)V

    .line 181
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->g:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 182
    iput-boolean v4, p0, Lcom/amap/api/col/3l/ex;->u:Z

    return-void

    .line 185
    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->d:Lcom/amap/api/maps/offlinemap/DownLoadExpandListView;

    invoke-virtual {p1, v4}, Lcom/amap/api/maps/offlinemap/DownLoadExpandListView;->setVisibility(I)V

    .line 186
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->g:Landroid/widget/ImageView;

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 187
    iput-boolean v1, p0, Lcom/amap/api/col/3l/ex;->u:Z

    return-void

    :cond_2
    const v0, 0x7f070005

    if-ne p1, v0, :cond_4

    .line 191
    iget-boolean p1, p0, Lcom/amap/api/col/3l/ex;->t:Z

    if-eqz p1, :cond_3

    .line 193
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->p:Lcom/amap/api/col/3l/er;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/er;->b()V

    .line 194
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->h:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 195
    iput-boolean v4, p0, Lcom/amap/api/col/3l/ex;->t:Z

    return-void

    .line 198
    :cond_3
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->p:Lcom/amap/api/col/3l/er;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/er;->a()V

    .line 199
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->h:Landroid/widget/ImageView;

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 200
    iput-boolean v1, p0, Lcom/amap/api/col/3l/ex;->t:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_4
    return-void

    :catch_0
    move-exception p1

    .line 206
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public final a(Lcom/amap/api/maps/offlinemap/OfflineMapCity;)V
    .locals 3

    .line 243
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->x:Lcom/amap/api/col/3l/et;

    if-nez v0, :cond_0

    .line 244
    new-instance v0, Lcom/amap/api/col/3l/et;

    iget-object v1, p0, Lcom/amap/api/col/3l/ex;->a:Lcom/amap/api/maps/offlinemap/OfflineMapActivity;

    iget-object v2, p0, Lcom/amap/api/col/3l/ex;->q:Lcom/amap/api/maps/offlinemap/OfflineMapManager;

    invoke-direct {v0, v1, v2}, Lcom/amap/api/col/3l/et;-><init>(Landroid/content/Context;Lcom/amap/api/maps/offlinemap/OfflineMapManager;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/ex;->x:Lcom/amap/api/col/3l/et;

    .line 246
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->x:Lcom/amap/api/col/3l/et;

    invoke-virtual {p1}, Lcom/amap/api/maps/offlinemap/OfflineMapCity;->getState()I

    move-result v1

    invoke-virtual {p1}, Lcom/amap/api/maps/offlinemap/OfflineMapCity;->getCity()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/et;->a(ILjava/lang/String;)V

    .line 247
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->x:Lcom/amap/api/col/3l/et;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/et;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 249
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public final a(Z)V
    .locals 3

    const/4 v0, 0x0

    const/16 v1, 0x8

    if-eqz p1, :cond_0

    .line 522
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->j:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 523
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->k:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 524
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->d:Lcom/amap/api/maps/offlinemap/DownLoadExpandListView;

    invoke-virtual {p1, v1}, Lcom/amap/api/maps/offlinemap/DownLoadExpandListView;->setVisibility(I)V

    .line 525
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->f:Landroid/widget/ExpandableListView;

    invoke-virtual {p1, v1}, Landroid/widget/ExpandableListView;->setVisibility(I)V

    .line 526
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->n:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 527
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->e:Landroid/widget/ListView;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setVisibility(I)V

    return-void

    .line 529
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->j:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 530
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->k:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 531
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->n:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 533
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->d:Lcom/amap/api/maps/offlinemap/DownLoadExpandListView;

    iget-boolean v2, p0, Lcom/amap/api/col/3l/ex;->u:Z

    if-eqz v2, :cond_1

    const/4 v2, 0x0

    goto :goto_0

    :cond_1
    const/16 v2, 0x8

    :goto_0
    invoke-virtual {p1, v2}, Lcom/amap/api/maps/offlinemap/DownLoadExpandListView;->setVisibility(I)V

    .line 534
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->f:Landroid/widget/ExpandableListView;

    iget-boolean v2, p0, Lcom/amap/api/col/3l/ex;->t:Z

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    const/16 v0, 0x8

    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/ExpandableListView;->setVisibility(I)V

    .line 535
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->e:Landroid/widget/ListView;

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setVisibility(I)V

    return-void
.end method

.method public final afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    return-void
.end method

.method public final b()V
    .locals 5

    .line 82
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->a:Lcom/amap/api/maps/offlinemap/OfflineMapActivity;

    const/high16 v1, 0x7f030000

    invoke-static {v0, v1}, Lcom/amap/api/col/3l/ez;->a(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f070003

    .line 83
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/offlinemap/DownLoadExpandListView;

    iput-object v1, p0, Lcom/amap/api/col/3l/ex;->d:Lcom/amap/api/maps/offlinemap/DownLoadExpandListView;

    .line 84
    invoke-virtual {v1, p0}, Lcom/amap/api/maps/offlinemap/DownLoadExpandListView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const/high16 v1, 0x7f070000

    .line 85
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, p0, Lcom/amap/api/col/3l/ex;->j:Landroid/widget/RelativeLayout;

    const v1, 0x7f070002

    .line 86
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/amap/api/col/3l/ex;->g:Landroid/widget/ImageView;

    .line 87
    iget-object v1, p0, Lcom/amap/api/col/3l/ex;->j:Landroid/widget/RelativeLayout;

    iget-object v2, p0, Lcom/amap/api/col/3l/ex;->a:Lcom/amap/api/maps/offlinemap/OfflineMapActivity;

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f070005

    .line 88
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, p0, Lcom/amap/api/col/3l/ex;->k:Landroid/widget/RelativeLayout;

    const v1, 0x7f070006

    .line 89
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/amap/api/col/3l/ex;->h:Landroid/widget/ImageView;

    .line 90
    iget-object v1, p0, Lcom/amap/api/col/3l/ex;->k:Landroid/widget/RelativeLayout;

    iget-object v2, p0, Lcom/amap/api/col/3l/ex;->a:Lcom/amap/api/maps/offlinemap/OfflineMapActivity;

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f070004

    .line 91
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, p0, Lcom/amap/api/col/3l/ex;->n:Landroid/widget/RelativeLayout;

    .line 94
    iget-object v1, p0, Lcom/amap/api/col/3l/ex;->c:Landroid/widget/RelativeLayout;

    const v2, 0x7f070015

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/amap/api/col/3l/ex;->b:Landroid/widget/ImageView;

    .line 95
    iget-object v2, p0, Lcom/amap/api/col/3l/ex;->a:Lcom/amap/api/maps/offlinemap/OfflineMapActivity;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 97
    iget-object v1, p0, Lcom/amap/api/col/3l/ex;->c:Landroid/widget/RelativeLayout;

    const v2, 0x7f070017

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/amap/api/col/3l/ex;->m:Landroid/widget/ImageView;

    .line 98
    iget-object v1, p0, Lcom/amap/api/col/3l/ex;->c:Landroid/widget/RelativeLayout;

    const v2, 0x7f070019

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/amap/api/col/3l/ex;->l:Landroid/widget/ImageView;

    .line 99
    new-instance v2, Lcom/amap/api/col/3l/ex$1;

    invoke-direct {v2, p0}, Lcom/amap/api/col/3l/ex$1;-><init>(Lcom/amap/api/col/3l/ex;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 115
    iget-object v1, p0, Lcom/amap/api/col/3l/ex;->c:Landroid/widget/RelativeLayout;

    const v2, 0x7f07001a

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 116
    iget-object v1, p0, Lcom/amap/api/col/3l/ex;->c:Landroid/widget/RelativeLayout;

    const v2, 0x7f070018

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/AutoCompleteTextView;

    iput-object v1, p0, Lcom/amap/api/col/3l/ex;->i:Landroid/widget/AutoCompleteTextView;

    .line 117
    invoke-virtual {v1, p0}, Landroid/widget/AutoCompleteTextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 118
    iget-object v1, p0, Lcom/amap/api/col/3l/ex;->i:Landroid/widget/AutoCompleteTextView;

    invoke-virtual {v1, p0}, Landroid/widget/AutoCompleteTextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 119
    iget-object v1, p0, Lcom/amap/api/col/3l/ex;->c:Landroid/widget/RelativeLayout;

    const v2, 0x7f07001c

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ListView;

    iput-object v1, p0, Lcom/amap/api/col/3l/ex;->e:Landroid/widget/ListView;

    .line 121
    iget-object v1, p0, Lcom/amap/api/col/3l/ex;->c:Landroid/widget/RelativeLayout;

    const v2, 0x7f07001b

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ExpandableListView;

    iput-object v1, p0, Lcom/amap/api/col/3l/ex;->f:Landroid/widget/ExpandableListView;

    .line 122
    invoke-virtual {v1, v0}, Landroid/widget/ExpandableListView;->addHeaderView(Landroid/view/View;)V

    .line 123
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->f:Landroid/widget/ExpandableListView;

    invoke-virtual {v0, p0}, Landroid/widget/ExpandableListView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 124
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->f:Landroid/widget/ExpandableListView;

    invoke-virtual {v0, p0}, Landroid/widget/ExpandableListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    .line 128
    :try_start_0
    new-instance v0, Lcom/amap/api/maps/offlinemap/OfflineMapManager;

    iget-object v1, p0, Lcom/amap/api/col/3l/ex;->a:Lcom/amap/api/maps/offlinemap/OfflineMapActivity;

    invoke-direct {v0, v1, p0}, Lcom/amap/api/maps/offlinemap/OfflineMapManager;-><init>(Landroid/content/Context;Lcom/amap/api/maps/offlinemap/OfflineMapManager$OfflineMapDownloadListener;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/ex;->q:Lcom/amap/api/maps/offlinemap/OfflineMapManager;

    .line 130
    invoke-virtual {v0, p0}, Lcom/amap/api/maps/offlinemap/OfflineMapManager;->setOnOfflineLoadedListener(Lcom/amap/api/maps/offlinemap/OfflineMapManager$OfflineLoadedListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 132
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "e="

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "OfflineMapPage"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    :goto_0
    invoke-direct {p0}, Lcom/amap/api/col/3l/ex;->i()V

    .line 135
    new-instance v0, Lcom/amap/api/col/3l/er;

    iget-object v1, p0, Lcom/amap/api/col/3l/ex;->o:Ljava/util/List;

    iget-object v2, p0, Lcom/amap/api/col/3l/ex;->q:Lcom/amap/api/maps/offlinemap/OfflineMapManager;

    iget-object v3, p0, Lcom/amap/api/col/3l/ex;->a:Lcom/amap/api/maps/offlinemap/OfflineMapActivity;

    invoke-direct {v0, v1, v2, v3}, Lcom/amap/api/col/3l/er;-><init>(Ljava/util/List;Lcom/amap/api/maps/offlinemap/OfflineMapManager;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/ex;->p:Lcom/amap/api/col/3l/er;

    .line 137
    iget-object v1, p0, Lcom/amap/api/col/3l/ex;->f:Landroid/widget/ExpandableListView;

    invoke-virtual {v1, v0}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 139
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->f:Landroid/widget/ExpandableListView;

    iget-object v1, p0, Lcom/amap/api/col/3l/ex;->p:Lcom/amap/api/col/3l/er;

    invoke-virtual {v0, v1}, Landroid/widget/ExpandableListView;->setOnGroupCollapseListener(Landroid/widget/ExpandableListView$OnGroupCollapseListener;)V

    .line 140
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->f:Landroid/widget/ExpandableListView;

    iget-object v1, p0, Lcom/amap/api/col/3l/ex;->p:Lcom/amap/api/col/3l/er;

    invoke-virtual {v0, v1}, Landroid/widget/ExpandableListView;->setOnGroupExpandListener(Landroid/widget/ExpandableListView$OnGroupExpandListener;)V

    .line 141
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->f:Landroid/widget/ExpandableListView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ExpandableListView;->setGroupIndicator(Landroid/graphics/drawable/Drawable;)V

    .line 143
    iget-boolean v0, p0, Lcom/amap/api/col/3l/ex;->t:Z

    const/4 v1, 0x0

    const/high16 v2, 0x7f020000

    const/16 v3, 0x8

    const v4, 0x7f020004

    if-eqz v0, :cond_0

    .line 144
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->h:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 145
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->f:Landroid/widget/ExpandableListView;

    invoke-virtual {v0, v1}, Landroid/widget/ExpandableListView;->setVisibility(I)V

    goto :goto_1

    .line 147
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->h:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 148
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->f:Landroid/widget/ExpandableListView;

    invoke-virtual {v0, v3}, Landroid/widget/ExpandableListView;->setVisibility(I)V

    .line 150
    :goto_1
    iget-boolean v0, p0, Lcom/amap/api/col/3l/ex;->u:Z

    if-eqz v0, :cond_1

    .line 151
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->g:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 152
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->d:Lcom/amap/api/maps/offlinemap/DownLoadExpandListView;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/offlinemap/DownLoadExpandListView;->setVisibility(I)V

    return-void

    .line 154
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->g:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 155
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->d:Lcom/amap/api/maps/offlinemap/DownLoadExpandListView;

    invoke-virtual {v0, v3}, Lcom/amap/api/maps/offlinemap/DownLoadExpandListView;->setVisibility(I)V

    return-void
.end method

.method public final beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public final c()Z
    .locals 2

    .line 429
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->e:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 430
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->i:Landroid/widget/AutoCompleteTextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/AutoCompleteTextView;->setText(Ljava/lang/CharSequence;)V

    .line 431
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->l:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    const/4 v0, 0x0

    .line 432
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/ex;->a(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    .line 436
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 438
    :cond_0
    invoke-super {p0}, Lcom/amap/api/offlineservice/a;->c()Z

    move-result v0

    return v0
.end method

.method public final d()Landroid/widget/RelativeLayout;
    .locals 2

    .line 212
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->c:Landroid/widget/RelativeLayout;

    if-nez v0, :cond_0

    .line 213
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->a:Lcom/amap/api/maps/offlinemap/OfflineMapActivity;

    const v1, 0x7f030004

    invoke-static {v0, v1}, Lcom/amap/api/col/3l/ez;->a(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/amap/api/col/3l/ex;->c:Landroid/widget/RelativeLayout;

    .line 215
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->c:Landroid/widget/RelativeLayout;

    return-object v0
.end method

.method public final e()V
    .locals 1

    .line 220
    iget-object v0, p0, Lcom/amap/api/col/3l/ex;->q:Lcom/amap/api/maps/offlinemap/OfflineMapManager;

    invoke-virtual {v0}, Lcom/amap/api/maps/offlinemap/OfflineMapManager;->destroy()V

    return-void
.end method

.method public final onCheckUpdate(ZLjava/lang/String;)V
    .locals 0

    return-void
.end method

.method public final onDownload(IILjava/lang/String;)V
    .locals 2

    const/16 p2, 0x65

    if-eq p1, p2, :cond_0

    goto :goto_0

    .line 365
    :cond_0
    :try_start_0
    iget-object p2, p0, Lcom/amap/api/col/3l/ex;->a:Lcom/amap/api/maps/offlinemap/OfflineMapActivity;

    const-string p3, "\u7f51\u7edc\u5f02\u5e38"

    const/4 v0, 0x0

    invoke-static {p2, p3, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    .line 366
    iget-object p2, p0, Lcom/amap/api/col/3l/ex;->q:Lcom/amap/api/maps/offlinemap/OfflineMapManager;

    invoke-virtual {p2}, Lcom/amap/api/maps/offlinemap/OfflineMapManager;->pause()V

    :goto_0
    const/4 p2, 0x2

    if-ne p1, p2, :cond_1

    .line 378
    iget-object p2, p0, Lcom/amap/api/col/3l/ex;->r:Lcom/amap/api/col/3l/eq;

    invoke-virtual {p2}, Lcom/amap/api/col/3l/eq;->a()V

    .line 381
    :cond_1
    iget p2, p0, Lcom/amap/api/col/3l/ex;->v:I

    if-eq p2, p1, :cond_5

    .line 383
    iget-object p2, p0, Lcom/amap/api/col/3l/ex;->p:Lcom/amap/api/col/3l/er;

    if-eqz p2, :cond_2

    .line 384
    iget-object p2, p0, Lcom/amap/api/col/3l/ex;->p:Lcom/amap/api/col/3l/er;

    invoke-virtual {p2}, Lcom/amap/api/col/3l/er;->notifyDataSetChanged()V

    .line 387
    :cond_2
    iget-object p2, p0, Lcom/amap/api/col/3l/ex;->r:Lcom/amap/api/col/3l/eq;

    if-eqz p2, :cond_3

    .line 388
    iget-object p2, p0, Lcom/amap/api/col/3l/ex;->r:Lcom/amap/api/col/3l/eq;

    invoke-virtual {p2}, Lcom/amap/api/col/3l/eq;->notifyDataSetChanged()V

    .line 390
    :cond_3
    iget-object p2, p0, Lcom/amap/api/col/3l/ex;->s:Lcom/amap/api/col/3l/es;

    if-eqz p2, :cond_4

    .line 391
    iget-object p2, p0, Lcom/amap/api/col/3l/ex;->s:Lcom/amap/api/col/3l/es;

    invoke-virtual {p2}, Lcom/amap/api/col/3l/es;->notifyDataSetChanged()V

    .line 393
    :cond_4
    iput p1, p0, Lcom/amap/api/col/3l/ex;->v:I

    return-void

    .line 396
    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iget-wide v0, p0, Lcom/amap/api/col/3l/ex;->w:J

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x4b0

    cmp-long p3, p1, v0

    if-lez p3, :cond_7

    .line 397
    iget-boolean p1, p0, Lcom/amap/api/col/3l/ex;->y:Z

    if-eqz p1, :cond_6

    .line 398
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->r:Lcom/amap/api/col/3l/eq;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/eq;->notifyDataSetChanged()V

    .line 400
    :cond_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/amap/api/col/3l/ex;->w:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_7
    return-void

    :catch_0
    move-exception p1

    .line 404
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public final onRemove(ZLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 415
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->r:Lcom/amap/api/col/3l/eq;

    if-eqz p1, :cond_0

    .line 416
    invoke-virtual {p1}, Lcom/amap/api/col/3l/eq;->b()V

    :cond_0
    return-void
.end method

.method public final onScroll(Landroid/widget/AbsListView;III)V
    .locals 0

    return-void
.end method

.method public final onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 0

    const/4 p1, 0x2

    if-ne p2, p1, :cond_0

    const/4 p1, 0x0

    .line 558
    iput-boolean p1, p0, Lcom/amap/api/col/3l/ex;->y:Z

    return-void

    :cond_0
    const/4 p1, 0x1

    .line 560
    iput-boolean p1, p0, Lcom/amap/api/col/3l/ex;->y:Z

    return-void
.end method

.method public final onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 6

    .line 457
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    const/4 p3, 0x0

    if-eqz p2, :cond_0

    .line 458
    invoke-virtual {p0, p3}, Lcom/amap/api/col/3l/ex;->a(Z)V

    .line 459
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->l:Landroid/widget/ImageView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    .line 462
    :cond_0
    iget-object p2, p0, Lcom/amap/api/col/3l/ex;->l:Landroid/widget/ImageView;

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 464
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 465
    iget-object p4, p0, Lcom/amap/api/col/3l/ex;->o:Ljava/util/List;

    const/4 v0, 0x1

    if-eqz p4, :cond_5

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p4

    if-lez p4, :cond_5

    .line 466
    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    .line 467
    iget-object v1, p0, Lcom/amap/api/col/3l/ex;->o:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/maps/offlinemap/OfflineMapProvince;

    .line 468
    invoke-virtual {v2}, Lcom/amap/api/maps/offlinemap/OfflineMapProvince;->getCityList()Ljava/util/ArrayList;

    move-result-object v2

    invoke-interface {p4, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 470
    :cond_1
    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :cond_2
    :goto_1
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/offlinemap/OfflineMapCity;

    .line 471
    invoke-virtual {v1}, Lcom/amap/api/maps/offlinemap/OfflineMapCity;->getCity()Ljava/lang/String;

    move-result-object v2

    .line 472
    invoke-virtual {v1}, Lcom/amap/api/maps/offlinemap/OfflineMapCity;->getPinyin()Ljava/lang/String;

    move-result-object v3

    .line 473
    invoke-virtual {v1}, Lcom/amap/api/maps/offlinemap/OfflineMapCity;->getJianpin()Ljava/lang/String;

    move-result-object v4

    .line 475
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-ne v5, v0, :cond_3

    .line 476
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 477
    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 480
    :cond_3
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_4

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 481
    :cond_4
    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 487
    :cond_5
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_6

    .line 488
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/ex;->a(Z)V

    .line 489
    new-instance p1, Lcom/amap/api/col/3l/ex$2;

    invoke-direct {p1, p0}, Lcom/amap/api/col/3l/ex$2;-><init>(Lcom/amap/api/col/3l/ex;)V

    invoke-static {p2, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 504
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->s:Lcom/amap/api/col/3l/es;

    if-eqz p1, :cond_7

    .line 505
    invoke-virtual {p1, p2}, Lcom/amap/api/col/3l/es;->a(Ljava/util/List;)V

    .line 506
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->s:Lcom/amap/api/col/3l/es;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/es;->notifyDataSetChanged()V

    return-void

    .line 510
    :cond_6
    iget-object p1, p0, Lcom/amap/api/col/3l/ex;->a:Lcom/amap/api/maps/offlinemap/OfflineMapActivity;

    const-string p2, "\u672a\u627e\u5230\u76f8\u5173\u57ce\u5e02"

    invoke-static {p1, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_7
    return-void
.end method

.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 443
    invoke-direct {p0}, Lcom/amap/api/col/3l/ex;->j()V

    .line 444
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const p2, 0x7f070018

    if-ne p1, p2, :cond_0

    .line 445
    invoke-direct {p0}, Lcom/amap/api/col/3l/ex;->f()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final onVerifyComplete()V
    .locals 0

    .line 422
    invoke-direct {p0}, Lcom/amap/api/col/3l/ex;->g()V

    .line 423
    invoke-direct {p0}, Lcom/amap/api/col/3l/ex;->h()V

    return-void
.end method
