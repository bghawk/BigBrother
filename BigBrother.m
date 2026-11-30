#import <ScreenSaver/ScreenSaver.h>
#import <QuartzCore/QuartzCore.h>
#import <math.h>
@interface BigBrotherView : ScreenSaverView
@property double start;
@end
@implementation BigBrotherView
- (instancetype)initWithFrame:(NSRect)frame isPreview:(BOOL)preview {
 if ((self=[super initWithFrame:frame isPreview:preview])) {
 self.animationTimeInterval=1.0/60.0; self.start=CACurrentMediaTime();
 } return self;
}
- (BOOL)hasConfigureSheet { return NO; }
- (void)animateOneFrame { [self setNeedsDisplay:YES]; }
static double smooth(double x) { x=fmax(0,fmin(1,x)); return x*x*(3-2*x); }
static double gaze(double t) {
 double times[]={0,5,13,17,25,29,37,41,49,55,60};
 double v[]={0,0,-1,-1,1,1,-1,-1,1,0,0};
 for(int i=0;i<10;i++) if(t<times[i+1]) return v[i]+(v[i+1]-v[i])*smooth((t-times[i])/(times[i+1]-times[i])); return 0;
}
- (void)drawRect:(NSRect)dirty {
 [super drawRect:dirty];
 CGContextRef c=NSGraphicsContext.currentContext.CGContext; CGRect b=self.bounds;
 CGContextSaveGState(c);
 CGContextSetRGBFillColor(c,0,0,0,1); CGContextFillRect(c,b);
 double t=fmod(CACurrentMediaTime()-self.start,60), blink=1;
 if(t>30 && t<30.65) blink=1-0.995*pow(sin(M_PI*(t-30)/.65),2);
 if(t>57 && t<57.65) blink=1-0.995*pow(sin(M_PI*(t-57)/.65),2);
 double s=fmin(b.size.width/1100,b.size.height/600);
 CGContextTranslateCTM(c,b.size.width/2,b.size.height/2); CGContextScaleCTM(c,s,s);
 CGContextSetRGBStrokeColor(c,.12,.37,.23,.24); CGContextSetLineWidth(c,1);
 for(int x=-500;x<=500;x+=40){ CGContextMoveToPoint(c,x,-260); CGContextAddLineToPoint(c,x,260); }
 for(int y=-240;y<=240;y+=40){ CGContextMoveToPoint(c,-500,y); CGContextAddLineToPoint(c,500,y); }
 CGContextStrokePath(c);
 CGContextSetRGBStrokeColor(c,.2,.8,.45,.55); CGContextSetLineWidth(c,2);
 for(int i=-1;i<=1;i+=2)for(int j=-1;j<=1;j+=2){ CGContextMoveToPoint(c,i*465,j*195); CGContextAddLineToPoint(c,i*490,j*195); CGContextAddLineToPoint(c,i*490,j*170); }
 CGContextStrokePath(c);
 CGMutablePathRef eye=CGPathCreateMutable();
 CGPathMoveToPoint(eye,NULL,-420,0);
 CGPathAddCurveToPoint(eye,NULL,-210,245*blink,210,245*blink,420,0);
 CGPathAddCurveToPoint(eye,NULL,210,-245*blink,-210,-245*blink,-420,0);
 CGPathCloseSubpath(eye);
 CGContextSaveGState(c); CGContextAddPath(c,eye); CGContextClip(c);
 CGContextSetRGBFillColor(c,.16,.94,.48,1); CGContextFillRect(c,CGRectMake(-430,-250,860,500));
 double x=18*gaze(t);
 CGContextSetRGBFillColor(c,.015,.09,.055,1); CGContextFillEllipseInRect(c,CGRectMake(x-151,-151,302,302));
 CGContextSetRGBStrokeColor(c,.24,1,.58,1); CGContextSetLineWidth(c,2);
 CGContextStrokeEllipseInRect(c,CGRectMake(x-127,-127,254,254));
 for(int i=0;i<64;i++){ double a=i*2*M_PI/64; double r=(i%4==0?111:120); CGContextMoveToPoint(c,x+cos(a)*r,sin(a)*r); CGContextAddLineToPoint(c,x+cos(a)*138,sin(a)*138); }
 CGContextStrokePath(c); CGContextSetRGBFillColor(c,.008,.018,.013,1);
 CGContextFillEllipseInRect(c,CGRectMake(x-88,-88,176,176));
 CGContextSetRGBFillColor(c,.65,1,.78,.9); CGContextFillRect(c,CGRectMake(x-42,32,26,12));
 CGContextSetRGBStrokeColor(c,0,.06,.025,.12); CGContextSetLineWidth(c,1);
 for(int y=-190;y<190;y+=5){CGContextMoveToPoint(c,-430,y);CGContextAddLineToPoint(c,430,y);}
 CGContextStrokePath(c); CGContextRestoreGState(c);
 CGContextAddPath(c,eye); CGContextSetRGBStrokeColor(c,.35,1,.62,1); CGContextSetLineWidth(c,3); CGContextStrokePath(c);
 CGPathRelease(eye); CGContextRestoreGState(c);
}
@end
