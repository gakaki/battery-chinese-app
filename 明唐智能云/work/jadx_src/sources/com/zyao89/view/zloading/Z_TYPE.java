package com.zyao89.view.zloading;

import com.zyao89.view.zloading.ball.ElasticBallBuilder;
import com.zyao89.view.zloading.ball.InfectionBallBuilder;
import com.zyao89.view.zloading.ball.IntertwineBuilder;
import com.zyao89.view.zloading.circle.DoubleCircleBuilder;
import com.zyao89.view.zloading.circle.PacManBuilder;
import com.zyao89.view.zloading.circle.RotateCircleBuilder;
import com.zyao89.view.zloading.circle.SingleCircleBuilder;
import com.zyao89.view.zloading.circle.SnakeCircleBuilder;
import com.zyao89.view.zloading.clock.CircleBuilder;
import com.zyao89.view.zloading.clock.ClockBuilder;
import com.zyao89.view.zloading.path.MusicPathBuilder;
import com.zyao89.view.zloading.path.SearchPathBuilder;
import com.zyao89.view.zloading.path.StairsPathBuilder;
import com.zyao89.view.zloading.rect.ChartRectBuilder;
import com.zyao89.view.zloading.rect.StairsRectBuilder;
import com.zyao89.view.zloading.star.LeafBuilder;
import com.zyao89.view.zloading.star.StarBuilder;
import com.zyao89.view.zloading.text.TextBuilder;

/* JADX INFO: loaded from: classes2.dex */
public enum Z_TYPE {
    CIRCLE(CircleBuilder.class),
    CIRCLE_CLOCK(ClockBuilder.class),
    STAR_LOADING(StarBuilder.class),
    LEAF_ROTATE(LeafBuilder.class),
    DOUBLE_CIRCLE(DoubleCircleBuilder.class),
    PAC_MAN(PacManBuilder.class),
    ELASTIC_BALL(ElasticBallBuilder.class),
    INFECTION_BALL(InfectionBallBuilder.class),
    INTERTWINE(IntertwineBuilder.class),
    TEXT(TextBuilder.class),
    SEARCH_PATH(SearchPathBuilder.class),
    ROTATE_CIRCLE(RotateCircleBuilder.class),
    SINGLE_CIRCLE(SingleCircleBuilder.class),
    SNAKE_CIRCLE(SnakeCircleBuilder.class),
    STAIRS_PATH(StairsPathBuilder.class),
    MUSIC_PATH(MusicPathBuilder.class),
    STAIRS_RECT(StairsRectBuilder.class),
    CHART_RECT(ChartRectBuilder.class);

    private final Class<?> mBuilderClass;

    Z_TYPE(Class cls) {
        this.mBuilderClass = cls;
    }

    <T extends ZLoadingBuilder> T newInstance() {
        try {
            return (T) this.mBuilderClass.newInstance();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
