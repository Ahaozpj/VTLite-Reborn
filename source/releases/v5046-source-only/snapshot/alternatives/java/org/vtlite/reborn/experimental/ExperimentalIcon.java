package org.vtlite.reborn.experimental;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import java.io.IOException;
import java.io.InputStream;

final class ExperimentalIcon {
    private static final String ASSET="reborn/experimental/reborn_experimental_bug28.png";
    private ExperimentalIcon() {}
    static Drawable preferred(Context context, Drawable fallback) {
        try (InputStream input=context.getAssets().open(ASSET)) {
            Drawable normalized=fromStream(context.getResources(), input);
            return normalized==null ? fallback : normalized;
        } catch (IOException|RuntimeException ex) {
            return fallback;
        }
    }
    static Drawable fromStream(Resources resources, InputStream input) {
        BitmapFactory.Options options=new BitmapFactory.Options();
        options.inScaled=false;
        Bitmap image=BitmapFactory.decodeStream(input,null,options);
        if (image==null||image.getWidth()!=112||image.getHeight()!=112) return null;
        image.setDensity(640);
        BitmapDrawable drawable=new BitmapDrawable(resources,image);
        drawable.setFilterBitmap(true);
        return drawable;
    }
}
