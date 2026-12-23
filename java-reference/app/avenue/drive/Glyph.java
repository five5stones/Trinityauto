package app.avenue.drive;

import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.drawable.Drawable;

/* loaded from: classes.dex */
final class Glyph extends Drawable {
    private final String name;
    private final Paint paint;
    private final int size;

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -3;
    }

    Glyph(String str, int i, int i2) {
        Paint paint = new Paint(1);
        this.paint = paint;
        this.name = str;
        this.size = i2;
        paint.setColor(i);
        paint.setStrokeWidth(1.65f);
        paint.setStrokeCap(Paint.Cap.ROUND);
        paint.setStrokeJoin(Paint.Join.ROUND);
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicWidth() {
        return this.size;
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicHeight() {
        return this.size;
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i) {
        this.paint.setAlpha(i);
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
        this.paint.setColorFilter(colorFilter);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        int i;
        canvas.save();
        canvas.translate(getBounds().left, getBounds().top);
        canvas.scale(getBounds().width() / 24.0f, getBounds().height() / 24.0f);
        this.paint.setStyle(Paint.Style.STROKE);
        String str = this.name;
        str.hashCode();
        i = 6;
        switch (str) {
            case "previous":
                canvas.translate(24.0f, 0.0f);
                canvas.scale(-1.0f, 1.0f);
                line(canvas, 18.0f, 5.0f, 18.0f, 19.0f);
                this.paint.setStyle(Paint.Style.FILL);
                line(canvas, 5.0f, 5.0f, 16.0f, 12.0f, 5.0f, 19.0f, 5.0f, 5.0f);
                break;
            case "locate":
                canvas.drawCircle(12.0f, 12.0f, 6.5f, this.paint);
                line(canvas, 12.0f, 2.0f, 12.0f, 5.0f);
                line(canvas, 12.0f, 19.0f, 12.0f, 22.0f);
                line(canvas, 2.0f, 12.0f, 5.0f, 12.0f);
                line(canvas, 19.0f, 12.0f, 22.0f, 12.0f);
                this.paint.setStyle(Paint.Style.FILL);
                canvas.drawCircle(12.0f, 12.0f, 2.6f, this.paint);
                break;
            case "apps":
                this.paint.setStyle(Paint.Style.FILL);
                for (int i2 = 6; i2 <= 18; i2 += 6) {
                    for (int i3 = 6; i3 <= 18; i3 += 6) {
                        canvas.drawCircle(i2, i3, 1.45f, this.paint);
                    }
                }
                break;
            case "maps":
                line(canvas, 3.0f, 6.0f, 9.0f, 3.0f, 15.0f, 6.0f, 21.0f, 3.0f, 21.0f, 18.0f, 15.0f, 21.0f, 9.0f, 18.0f, 3.0f, 21.0f, 3.0f, 6.0f);
                line(canvas, 9.0f, 3.0f, 9.0f, 18.0f);
                line(canvas, 15.0f, 6.0f, 15.0f, 21.0f);
                break;
            case "next":
                line(canvas, 18.0f, 5.0f, 18.0f, 19.0f);
                this.paint.setStyle(Paint.Style.FILL);
                line(canvas, 5.0f, 5.0f, 16.0f, 12.0f, 5.0f, 19.0f, 5.0f, 5.0f);
                break;
            case "open":
                line(canvas, 7.0f, 17.0f, 17.0f, 7.0f, 9.0f, 7.0f);
                line(canvas, 17.0f, 7.0f, 17.0f, 15.0f);
                break;
            case "play":
                this.paint.setStyle(Paint.Style.FILL);
                line(canvas, 8.0f, 4.0f, 20.0f, 12.0f, 8.0f, 20.0f, 8.0f, 4.0f);
                break;
            case "plus":
                line(canvas, 5.0f, 12.0f, 19.0f, 12.0f);
                line(canvas, 12.0f, 5.0f, 12.0f, 19.0f);
                break;
            case "close":
                line(canvas, 6.0f, 6.0f, 18.0f, 18.0f);
                line(canvas, 18.0f, 6.0f, 6.0f, 18.0f);
                break;
            case "minus":
                line(canvas, 5.0f, 12.0f, 19.0f, 12.0f);
                break;
            case "music":
                line(canvas, 10.0f, 17.0f, 10.0f, 5.0f, 20.0f, 3.0f, 20.0f, 15.0f);
                line(canvas, 10.0f, 8.0f, 20.0f, 6.0f);
                canvas.drawOval(4.0f, 15.0f, 10.0f, 20.0f, this.paint);
                canvas.drawOval(14.0f, 13.0f, 20.0f, 18.0f, this.paint);
                break;
            case "pause":
                this.paint.setStyle(Paint.Style.FILL);
                canvas.drawRoundRect(6.5f, 5.0f, 10.5f, 19.0f, 1.0f, 1.0f, this.paint);
                canvas.drawRoundRect(13.5f, 5.0f, 17.5f, 19.0f, 1.0f, 1.0f, this.paint);
                break;
            case "radio":
                canvas.drawRoundRect(3.0f, 7.0f, 21.0f, 20.0f, 2.5f, 2.5f, this.paint);
                line(canvas, 5.0f, 7.0f, 18.0f, 3.0f);
                canvas.drawCircle(8.5f, 13.6f, 2.6f, this.paint);
                line(canvas, 14.0f, 12.0f, 18.0f, 12.0f);
                line(canvas, 14.0f, 16.0f, 18.0f, 16.0f);
                break;
            case "settings":
                while (i <= 18) {
                    int i4 = i == 12 ? 15 : 9;
                    float f = i;
                    line(canvas, 3.0f, f, i4 - 2, f);
                    line(canvas, i4 + 2, f, 21.0f, f);
                    canvas.drawCircle(i4, f, 2.0f, this.paint);
                    i += 6;
                }
                break;
            case "navigate":
                line(canvas, 4.0f, 10.0f, 20.0f, 4.0f, 14.0f, 20.0f, 11.4f, 12.6f, 4.0f, 10.0f);
                break;
            default:
                this.paint.setStyle(Paint.Style.FILL);
                canvas.drawCircle(12.0f, 12.0f, 2.3f, this.paint);
                break;
        }
        canvas.restore();
    }

    private void line(Canvas canvas, float... fArr) {
        Path path = new Path();
        path.moveTo(fArr[0], fArr[1]);
        for (int i = 2; i < fArr.length; i += 2) {
            path.lineTo(fArr[i], fArr[i + 1]);
        }
        canvas.drawPath(path, this.paint);
    }
}
