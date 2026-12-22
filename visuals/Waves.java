package app.soundatlas.mobile;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.graphics.drawable.GradientDrawable;
import android.os.PowerManager;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.lang.ref.WeakReference;
import java.nio.ByteBuffer;

public final class Waves {
    private static final String[] MODES={"随声音缓缓流动", "匀速慢流", "静止"};
    private static volatile long signal;
    private static float lowHead, lastSample;
    private static WeakReference<Motion> backdrop=new WeakReference<>(null);

    // Audio thread: consume a sparse sample of the PCM block in place. No array,
    // lock, FFT, JNI call, or change to the audio buffer position.
    public static void meter(ByteBuffer pcm) {
        int end=Math.min(pcm.limit(),3840);
        float lo=0, hi=0, prev=lastSample, low=lowHead;
        int n=0;
        for(int i=0;i+3<end;i+=48){
            float y=(short)((pcm.get(i)&255)|(pcm.get(i+1)<<8));
            float z=(short)((pcm.get(i+2)&255)|(pcm.get(i+3)<<8));
            float sample=(y+z)*.00001525878906f;
            low+=(sample-low)*.335f;
            lo+=Math.abs(low);hi+=Math.abs(sample-low)*.72f+Math.abs(sample-prev)*.28f;
            prev=sample;n++;
        }
        lowHead=low;lastSample=prev;
        if(n<=0)return;
        int a=(int)(Math.min(1,lo/n*13f)*65535+.5f),b=(int)(Math.min(1,hi/n*23f)*65535+.5f);
        signal=(SystemClock.uptimeMillis()<<32)|((long)a<<16)|b;
    }

    public static void install(Activity host) {
        ViewGroup content=host.findViewById(android.R.id.content);
        if(content.getChildCount()!=1)return;
        View original=content.getChildAt(0);
        if(original instanceof FrameLayout)return;
        Motion motion=new Motion(host);
        backdrop=new WeakReference<>(motion);
        FrameLayout scene=new FrameLayout(host);
        scene.setBackgroundColor(0xff081424);
        content.removeView(original);
        original.setBackgroundColor(Color.TRANSPARENT);
        scene.addView(motion,new FrameLayout.LayoutParams(-1,-1));
        scene.addView(original,new FrameLayout.LayoutParams(-1,-1));
        content.addView(scene,new ViewGroup.LayoutParams(-1,-1));
        original.requestApplyInsets();
    }
    public static void controls(LinearLayout host) {
        final Context ctx=host.getContext();
        final TextView chip=new TextView(ctx);
        chip.setTextColor(0xffbeceef);chip.setTextSize(13);
        chip.setGravity(android.view.Gravity.CENTER);chip.setMinHeight(dp(ctx,48));
        chip.setText("背景动效 · "+MODES[prefs(ctx).getInt("mode",0)]);
        GradientDrawable shape=new GradientDrawable(GradientDrawable.Orientation.TL_BR,new int[]{0xc82b3955,0xc0101e31});
        shape.setCornerRadius(dp(ctx,23));shape.setStroke(dp(ctx,1),0x80536a88);chip.setBackground(shape);
        LinearLayout.LayoutParams lp=new LinearLayout.LayoutParams(-1,-2);lp.topMargin=dp(ctx,9);host.addView(chip,lp);
        chip.setOnClickListener(v->new AlertDialog.Builder(ctx).setTitle("背景动效")
            .setSingleChoiceItems(MODES,prefs(ctx).getInt("mode",0),(d,k)->{
                prefs(ctx).edit().putInt("mode",k).apply();
                chip.setText("背景动效 · "+MODES[k]);Motion m=backdrop.get();if(m!=null){m.mode=k;m.invalidate();}
                d.dismiss();
            }).setNegativeButton("取消",null).show());
    }
    private static SharedPreferences prefs(Context c){return c.getSharedPreferences("background-motion",0);}
    private static int dp(Context c,float x){return Math.round(x*c.getResources().getDisplayMetrics().density);}

    public static void wake() {Motion m=backdrop.get();if(m!=null)m.invalidate();}
    private static long age(long now,long sig){return (now-(sig>>>32))&0xffffffffL;}
    public static void hero(View v, Canvas c) {
        Motion b=backdrop.get();
        if(b!=null){if(b.hero.get()!=v)b.hero=new WeakReference<>(v);b.front.paint(c,v.getWidth(),v.getHeight(),b.world,b.phase,b.heave,b.detail);}
        else c.drawColor(0xff13273d);
    }
    static final class Motion extends View {
        final ActState host; final Ribbons behind=new Ribbons(false),front=new Ribbons(true);
        WeakReference<View> hero=new WeakReference<>(null);
        int mode,world; double timePhase; float phase,heave,detail;
        long last=0; boolean disabled; int powerEpoch;
        Motion(Activity host){super(host);this.host=new ActState(host);mode=prefs(host).getInt("mode",0);setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);}
        @Override protected void onVisibilityChanged(View v,int vis){super.onVisibilityChanged(v,vis);if(vis==VISIBLE)invalidate();}
        @Override protected void onWindowVisibilityChanged(int vis){super.onWindowVisibilityChanged(vis);last=0;if(vis==VISIBLE)invalidate();}
        @Override protected void onDraw(Canvas c) {
            final long now=SystemClock.uptimeMillis();
            if(++powerEpoch>=100||last==0){powerEpoch=0;PowerManager pm=getContext().getSystemService(PowerManager.class);disabled=!ValueAnimator.areAnimatorsEnabled()||pm!=null&&pm.isPowerSaveMode();}
            float dt=last==0?.05f:Math.max(.009f,Math.min(.14f,(now-last)/1000f));last=now;
            world=host.world();
            final boolean moving=mode!=2&&!disabled&&!host.dim()&&getWindowVisibility()==VISIBLE&&isShown();
            if(moving){
                final long sig=signal;
                long ago=age(now,sig);
                boolean fresh=ago>=0&&ago<270&&mode==0;
                float a=fresh?((sig>>>16)&65535)/65535f:0,z=fresh?(sig&65535)/65535f:0;
                heave=follow(heave,a,dt,.51f,1.85f);
                detail=follow(detail,z,dt,.33f,1.15f);
                timePhase=(timePhase+dt*(.18+heave*.055))%628.3185;
                phase=(float)timePhase;
            }else {heave=detail=0;}
            behind.paint(c,getWidth(),getHeight(),world,phase,heave,detail);
            View v=hero.get();if(v!=null&&v.isShown())v.invalidate();
            // A quiet static frame is enough in dim or system reduced-motion mode.
            if(moving)postInvalidateDelayed(host.listen()?(mode==0&&age(now,signal)<270?42:70):100);
        }
        static float follow(float old,float k,float dt,float attack,float decay){
            return (float)(old+(k-old)*(1-Math.exp(-dt/(k>old?attack:decay))));
        }
    }
    static final class ActState{
        final Main m;ActState(Activity a){m=(Main)a;}
        int world(){return m.scene==null?0:Math.max(0,Math.min(2,m.scene.world));}
        boolean dim(){return m.dim;}
        boolean listen(){return m.tab==0;}
    }
    static final class Ribbons {
        final boolean hero; final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);final Path path=new Path();
        final LinearGradient[] ramp=new LinearGradient[4];
        final int[][] top={{0xff102740,0xff0a1425,0xff152844},{0xff142d2c,0xff0b191e,0xff203937},{0xff252644,0xff12192e,0xff332746}};
        final int[][] ink={{0xff1d3b5b,0xff467c9d,0xff8dd1dd},{0xff214743,0xff418e79,0xffb7d4a0},{0xff3e355d,0xff796fa1,0xffd0a8cd}};
        LinearGradient sky;RadialGradient light;
        int w,h,lastWorld=-1;
        Ribbons(boolean foreground){hero=foreground;}
        void shaders(int width,int height,int world){
            if(width==w&&height==h&&world==lastWorld)return;
            w=width;h=height;lastWorld=world;
            sky=new LinearGradient(0,0,w*.61f,h,top[world],null,Shader.TileMode.CLAMP);
            light=new RadialGradient(w*.69f,h*.24f,Math.max(w*.85f,h*.72f),
                new int[]{withAlpha(ink[world][2],hero?89:53),0x00274660},null,Shader.TileMode.CLAMP);
            for(int i=0;i<4;i++){
                ramp[i]=new LinearGradient(w*.08f,h*(hero?.35f:.14f),w*.72f,h*.99f,
                   new int[]{withAlpha(ink[world][0],hero?110:82),withAlpha(ink[world][1],hero?130-i*13:92-i*9),withAlpha(ink[world][2],hero?91-i*8:51-i*5),0x00101824},
                   new float[]{0,.36f,.62f,1},Shader.TileMode.CLAMP);
            }
        }
        void paint(Canvas c,int width,int height,int world,float t,float power,float small) {
            if(width<=0||height<=0)return;shaders(width,height,world);
            paint.setShader(sky);paint.setAlpha(255);c.drawRect(0,0,w,h,paint);
            paint.setShader(light);c.drawRect(0,0,w,h,paint);
            // Four wide gradient layers. No shimmer, per-frame bitmap or per-pixel shader.
            for(int i=0;i<4;i++){
                float ybase=h*(hero?.49f+i*.098f:.19f+i*.147f);
                float amp=h*((hero?.09f:.043f)+power*(hero?.082f:.038f));
                path.rewind();
                for(int k=0;k<=30;k++){
                    float x=k*w/30f,z=k/30f;
                    float y=ybase+amp*(float)(.67*Math.sin(z*6.2+t*.92+i*.63)+.34*Math.sin(z*11.1-t*.64+i*.68))
                        +h*(hero?.028f:.018f)*small*(float)Math.sin(z*8.2+t*1.06+i);
                    if(k==0)path.moveTo(x,y);else path.lineTo(x,y);
                }
                path.lineTo(w,h);path.lineTo(0,h);path.close();
                paint.setShader(ramp[i]);paint.setAlpha(Math.min(255,(hero?232:193)+(int)(small*25)));c.drawPath(path,paint);
            }
            paint.setAlpha(255);paint.setShader(null);
        }
        static int withAlpha(int c,int a){return (c&0x00ffffff)|(a<<24);}
    }
}
