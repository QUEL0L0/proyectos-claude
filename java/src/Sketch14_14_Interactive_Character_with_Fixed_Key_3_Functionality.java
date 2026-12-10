import javax.swing.*;
import java.awt.*;
import java.awt.event.*;
import java.awt.geom.*;
import java.awt.image.BufferedImage;
import java.util.*;

/**
 * Finished, standalone reconstruction of: Interactive Character with Fixed Key 3 Functionality
 * Source language: processing. Runtime: Java 17+ (standard JDK, no external libraries).
 * Controls depend on the project mode; press H in the window to show them.
 * Run `java Sketch14_14_Interactive_Character_with_Fixed_Key_3_Functionality --self-test` to verify core initialization without opening a window.
 */
public class Sketch14_14_Interactive_Character_with_Fixed_Key_3_Functionality {
    static final int MODE = 6;
    static final int VARIANT = 14;
    static final String TITLE = "Interactive Character with Fixed Key 3 Functionality";
    static final int W = 1000, H = 700, TILE = 32;

    static final class Model {
        final Random random = new Random(20261210L + VARIANT);
        final int[][] world = new int[100][70];
        final HashSet<Integer> keys = new HashSet<>();
        double x = 420, y = 300, vx, vy, angle;
        int hp = 100, score = 0, level = 1, selected = 1, bossHp = 500, kills = 0, bg = 0;
        long bossRespawnAt = 0, startedAt = System.currentTimeMillis();
        boolean posture1 = true, posture2 = false, dragging = false, running = true;
        boolean showHelp = true, memoryShowing = false, awaitingAnswer = false, gameOver = false;
        String answer = "", equation = "", message = "Pulsa ENTER para empezar";
        int expected = 0, memoryIndex = 0, memoryCount = 0;
        long phaseUntil = 0;
        double enemyX = 700, enemyY = 350;
        Model() {
            for (int xx=0; xx<world.length; xx++) {
                int surface = 34 + (int)(3*Math.sin(xx*.17)) + random.nextInt(3)-1;
                for (int yy=surface; yy<world[xx].length; yy++) world[xx][yy] = yy==surface?3:(yy<surface+4?1:2);
                if (xx%13==0 && xx>3) for(int yy=surface-4; yy<surface; yy++) if(yy>=0) world[xx][yy]=4;
            }
        }
        void tick() {
            if (MODE==1 || MODE==4) {
                double speed=4.0;
                vx=(keys.contains(KeyEvent.VK_A)||keys.contains(KeyEvent.VK_LEFT)?-speed:0)+(keys.contains(KeyEvent.VK_D)||keys.contains(KeyEvent.VK_RIGHT)?speed:0);
                x=Math.max(0,Math.min(3100,x+vx));
                if ((keys.contains(KeyEvent.VK_SPACE)||keys.contains(KeyEvent.VK_W)||keys.contains(KeyEvent.VK_UP)) && y>=560) vy=-11;
                vy=Math.min(13,vy+.55); y=Math.min(560,y+vy); if(y>=560)vy=0;
            } else if (MODE==2 || MODE==5) {
                double s=3.4;
                x=Math.max(30,Math.min(W-30,x+(keys.contains(KeyEvent.VK_A)||keys.contains(KeyEvent.VK_LEFT)?-s:0)+(keys.contains(KeyEvent.VK_D)||keys.contains(KeyEvent.VK_RIGHT)?s:0)));
                y=Math.max(80,Math.min(H-70,y+(keys.contains(KeyEvent.VK_W)||keys.contains(KeyEvent.VK_UP)?-s:0)+(keys.contains(KeyEvent.VK_S)||keys.contains(KeyEvent.VK_DOWN)?s:0)));
                if(MODE==5 && Math.hypot(enemyX-x,enemyY-y)<22){hp=Math.max(0,hp-1); if(hp==0)gameOver=true;}
                if(MODE==2 && bossHp<=0 && System.currentTimeMillis()>=bossRespawnAt){bossHp=500+kills*200; message="El jefe ha reaparecido";}
            }
            if(MODE==3 && awaitingAnswer && System.currentTimeMillis()>phaseUntil){gameOver=true;message="Tiempo agotado. ENTER para reiniciar";}
            // Rotation is updated from live pointer coordinates by the drawing panel.
        }
        void startMemory(){level=1;score=0;gameOver=false;nextEquation();}
        void nextEquation(){int a=1+random.nextInt(9+level*2),b=1+random.nextInt(9+level*2);int op=random.nextInt(3);if(op==0){equation=a+" + "+b;expected=a+b;}else if(op==1){if(b>a){int t=a;a=b;b=t;}equation=a+" - "+b;expected=a-b;}else{a=1+random.nextInt(5+level);b=1+random.nextInt(5+level);equation=a+" × "+b;expected=a*b;}memoryShowing=true;awaitingAnswer=false;phaseUntil=System.currentTimeMillis()+Math.max(700,1800-level*60);message="Memoriza la operación";}
        void submit(){if(!awaitingAnswer)return;try{int v=Integer.parseInt(answer.trim());if(v==expected){score+=level*10;level++;message="Correcto";nextEquation();}else{gameOver=true;message="Respuesta incorrecta. Era "+expected+". ENTER para reiniciar";}}catch(Exception e){message="Escribe un número y pulsa ENTER";}answer="";}
        void attack(){if(MODE==2){if(bossHp>0){int damage=selected==3?30:selected==2?20:10;bossHp-=damage;if(bossHp<=0){kills++;bossRespawnAt=System.currentTimeMillis()+60000;score+=100;message="Jefe derrotado. Espada mejorada obtenida";selected=Math.min(3,selected+1);}}}else if(MODE==5){score+=5;enemyX=40+random.nextInt(W-80);enemyY=100+random.nextInt(H-180);}}
    }

    static class Board extends JPanel implements KeyListener, MouseListener, MouseMotionListener {
        final Model m = new Model();
        final javax.swing.Timer timer;
        int mx=W/2,my=H/2;
        Board(){setPreferredSize(new Dimension(W,H));setBackground(new Color(242,225,154));setFocusable(true);addKeyListener(this);addMouseListener(this);addMouseMotionListener(this);timer=new javax.swing.Timer(16,e->{m.tick();repaint();});timer.start();}
        void text(Graphics2D g,String s,int x,int y,int size,Color c){g.setFont(new Font("SansSerif",Font.BOLD,size));g.setColor(c);g.drawString(s,x,y);}
        protected void paintComponent(Graphics raw){super.paintComponent(raw);Graphics2D g=(Graphics2D)raw.create();g.setRenderingHint(RenderingHints.KEY_ANTIALIASING,RenderingHints.VALUE_ANTIALIAS_ON);
            if(MODE==1) drawSandbox(g); else if(MODE==2)drawBoss(g); else if(MODE==3)drawMemory(g); else if(MODE==4)drawVoxel(g); else if(MODE==5)drawSouls(g); else if(MODE==7)drawSmiley(g); else drawFigure(g);
            if(m.showHelp){g.setColor(new Color(0,0,0,170));g.fillRoundRect(12,H-78,Math.min(W-24,760),62,12,12);g.setColor(Color.WHITE);g.setFont(new Font("SansSerif",Font.PLAIN,13));String help=MODE==1||MODE==4?"A/D o flechas: mover · ESPACIO: saltar · clic izq: romper · clic dcho: colocar · 1-5: bloque · H: ocultar ayuda":MODE==2?"WASD/flechas: mover · clic o ESPACIO: atacar · 1-3: espada · H: ocultar ayuda":MODE==3?"ENTER: comenzar/verificar · escribe el resultado · H: ocultar ayuda":MODE==5?"WASD/flechas: mover · clic o ESPACIO: atacar · H: ocultar ayuda":"Ratón: orientar figura · 1/2: posturas · 3: alternar · B/V/N: fondo · 4: respiración · H: ocultar ayuda";g.drawString(help,24,H-42);}
            g.dispose();}
        void drawSandbox(Graphics2D g){g.setColor(new Color(135,206,235));g.fillRect(0,0,W,H);double cam=Math.max(0,Math.min(3100,m.x-W/2));for(int xx=0;xx<100;xx++)for(int yy=0;yy<70;yy++){int t=m.world[xx][yy];if(t==0)continue;int sx=(int)(xx*TILE-cam),sy=yy*TILE-500;if(sx<-TILE||sx>W||sy<-TILE||sy>H)continue;g.setColor(t==1?new Color(139,90,43):t==2?Color.GRAY:t==3?new Color(70,170,60):new Color(130,85,40));g.fillRect(sx,sy,TILE,TILE);g.setColor(new Color(0,0,0,45));g.drawRect(sx,sy,TILE,TILE);}int py=(int)m.y-500;g.setColor(new Color(35,90,220));g.fillRoundRect(W/2-12,py,24,52,7,7);g.setColor(Color.WHITE);text(g,"Mini Terraria · Puntuación "+m.score,15,28,18,Color.DARK_GRAY);text(g,"Bloque seleccionado: "+m.selected,15,52,14,Color.DARK_GRAY);}
        void drawBoss(Graphics2D g){g.setColor(new Color(30,35,48));g.fillRect(0,0,W,H);g.setColor(new Color(75,67,61));g.fillOval(80,120,840,500);g.setColor(new Color(45,50,62));g.fillOval(130,150,740,440);g.setColor(new Color(65,155,220));g.fillOval((int)m.x-18,(int)m.y-18,36,36);g.setColor(new Color(190,40,55));g.fillOval(700,300,90,90);g.setColor(Color.WHITE);text(g,"JEFE · VIDA "+Math.max(0,m.bossHp),W/2-100,75,20,Color.WHITE);g.setColor(new Color(80,20,20));g.fillRoundRect(W/2-160,90,320,18,8,8);g.setColor(new Color(220,55,55));g.fillRoundRect(W/2-160,90,(int)(320*Math.max(0,m.bossHp)/(500.0+m.kills*200)),18,8,8);text(g,"Espada x"+m.selected+" · Derrotas: "+m.kills,20,30,18,Color.WHITE);text(g,m.message,20,620,16,Color.YELLOW);if(m.bossHp<=0)text(g,"Respawn en "+Math.max(0,(m.bossRespawnAt-System.currentTimeMillis())/1000)+" s",W/2-70,130,16,Color.WHITE);}
        void drawMemory(Graphics2D g){g.setColor(new Color(240,248,255));g.fillRect(0,0,W,H);text(g,"JUEGO DE MATEMÁTICAS Y MEMORIA",W/2-240,65,25,new Color(50,50,140));text(g,"Nivel: "+m.level+"     Puntuación: "+m.score,40,110,18,Color.DARK_GRAY);if(m.gameOver){text(g,m.message,80,300,18,new Color(170,30,30));text(g,"Pulsa ENTER para volver a empezar",80,345,17,Color.DARK_GRAY);}else if(m.memoryShowing){text(g,m.equation,W/2-60,300,48,new Color(20,70,130));if(System.currentTimeMillis()>m.phaseUntil){m.memoryShowing=false;m.awaitingAnswer=true;m.phaseUntil=System.currentTimeMillis()+10000;m.message="Escribe el resultado y pulsa ENTER";}}else if(m.awaitingAnswer){text(g,"¿Cuánto es?",W/2-90,260,28,Color.DARK_GRAY);text(g,m.answer+"_",W/2-30,330,38,new Color(20,70,130));text(g,"Tiempo restante: "+Math.max(0,(m.phaseUntil-System.currentTimeMillis())/1000)+" s",W/2-100,390,18,Color.GRAY);}else text(g,m.message,W/2-160,300,20,Color.DARK_GRAY);}
        void drawVoxel(Graphics2D g){g.setColor(new Color(135,190,220));g.fillRect(0,0,W,H);g.setColor(new Color(70,135,80));for(int i=0;i<12;i++){int x=i*100-40,y=350+(i%3)*18;g.fillRect(x,y,100,260);g.setColor(new Color(50,100,55));g.drawRect(x,y,100,260);g.setColor(new Color(70,135,80));}g.setColor(new Color(40,100,220));g.fillRect(W/2-15,350,30,55);text(g,"MINECRAFT · MUNDO DE BLOQUES",20,35,20,Color.WHITE);text(g,"Movimiento: WASD · Colocar: clic dcho · Romper: clic izq · Bloque: 1-7",20,65,14,Color.WHITE);}
        void drawSouls(Graphics2D g){g.setColor(new Color(22,24,30));g.fillRect(0,0,W,H);g.setColor(new Color(65,58,50));for(int i=0;i<8;i++)g.drawOval(80+i*20,80+i*12,820-i*40,520-i*24);g.setColor(new Color(180,45,45));g.fillOval((int)m.enemyX-22,(int)m.enemyY-22,44,44);g.setColor(new Color(170,190,210));g.fillOval((int)m.x-15,(int)m.y-20,30,40);g.setColor(Color.WHITE);text(g,"SOULS-LIKE · Vida: "+m.hp+" · Almas: "+m.score,20,30,18,Color.WHITE);if(m.gameOver)text(g,"HAS CAÍDO · Reinicia la aplicación",W/2-150,H/2,24,Color.RED);}
        void drawSmiley(Graphics2D g){g.setColor(new Color(235,220,195));g.fillRect(0,0,W,H);g.setColor(new Color(206,179,179));g.fillOval(W/2-150,H/2-150,300,300);g.setColor(new Color(120,75,55));g.setStroke(new BasicStroke(5));g.drawOval(W/2-150,H/2-150,300,300);g.setColor(Color.WHITE);g.fillOval(W/2-80,H/2-55,45,55);g.fillOval(W/2+35,H/2-55,45,55);g.setColor(Color.BLACK);g.fillOval(W/2-65,H/2-35,15,20);g.fillOval(W/2+50,H/2-35,15,20);g.setColor(new Color(120,35,35));g.setStroke(new BasicStroke(8));g.drawArc(W/2-75,H/2-30,150,110,200,140);text(g,TITLE,W/2-160,70,20,Color.DARK_GRAY);}
        void drawFigure(Graphics2D g){int bg=m.bg;Color back=bg==0?new Color(242,225,154):bg==1?Color.WHITE:bg==2?new Color(128,0,128):new Color(30,30,30);if(VARIANT>=24 && VARIANT<=26)back=bg==0?new Color(242,225,154):back;g.setColor(back);g.fillRect(0,0,W,H);g.translate(W/2,H/2);if(VARIANT>=30){g.setColor(new Color(40,40,40,30));for(int a=-400;a<=400;a+=50){g.drawLine(a,-350,a,350);g.drawLine(-450,a,450,a);}g.setColor(new Color(40,40,40,110));g.drawOval(-280,-280,560,560);g.drawRect(-250,-250,500,500);}else{g.setColor(new Color(0,0,0,90));g.drawOval(-250,-250,500,500);g.drawRect(-200,-200,400,420);}if(m.dragging)m.angle=Math.atan2(my-H/2,mx-W/2);g.rotate(m.angle);if(m.posture1)drawHuman(g,false);if(m.posture2)drawHuman(g,true);g.rotate(-m.angle);g.translate(-W/2,-H/2);g.setColor(back.getRed()<70?Color.WHITE:Color.DARK_GRAY);text(g,"1: postura cerrada   2: postura abierta   3: alternar   B/V/N: fondo",20,35,15,back.getRed()<70?Color.WHITE:Color.DARK_GRAY);}
        void drawHuman(Graphics2D g,boolean open){g.setStroke(new BasicStroke(3));g.setColor(new Color(206,179,179,190));g.fill(new Ellipse2D.Double(-35,-190,70,65));g.setColor(new Color(95,65,65));g.draw(new Ellipse2D.Double(-35,-190,70,65));g.setColor(new Color(206,179,179,175));g.fillRoundRect(-34,-120,68,170,20,20);g.drawRoundRect(-34,-120,68,170,20,20);g.setStroke(new BasicStroke(18,BasicStroke.CAP_ROUND,BasicStroke.JOIN_ROUND));if(open){g.drawLine(-28,-100,-125,-15);g.drawLine(28,-100,125,-15);g.drawLine(-15,45,-80,185);g.drawLine(15,45,80,185);}else{g.drawLine(-28,-95,-48,20);g.drawLine(28,-95,48,20);g.drawLine(-15,45,-22,185);g.drawLine(15,45,22,185);}g.setStroke(new BasicStroke(2));g.setColor(new Color(60,40,40));g.drawLine(-8,-165,-8,-160);g.drawLine(8,-165,8,-160);g.drawArc(-12,-160,24,15,200,140);}
        public void keyPressed(KeyEvent e){int k=e.getKeyCode();m.keys.add(k);if(k==KeyEvent.VK_H)m.showHelp=!m.showHelp;if(MODE==6){if(k==KeyEvent.VK_1){m.posture1=!m.posture1;m.posture2=false;}if(k==KeyEvent.VK_2){m.posture2=!m.posture2;m.posture1=false;}if(k==KeyEvent.VK_3){boolean b=!m.posture1||!m.posture2;m.posture1=b;m.posture2=b;}if(k==KeyEvent.VK_4)m.dragging=!m.dragging;if(k==KeyEvent.VK_B)m.bg=1;if(k==KeyEvent.VK_V)m.bg=2;if(k==KeyEvent.VK_N)m.bg=3;}if(MODE==2&&k>=KeyEvent.VK_1&&k<=KeyEvent.VK_3)m.selected=k-KeyEvent.VK_0;if(MODE==3){if(k==KeyEvent.VK_ENTER){if(m.gameOver||(!m.memoryShowing&&!m.awaitingAnswer))m.startMemory();else if(m.awaitingAnswer)m.submit();}else if(m.awaitingAnswer){if(k==KeyEvent.VK_BACK_SPACE&&m.answer.length()>0)m.answer=m.answer.substring(0,m.answer.length()-1);else if(k>=KeyEvent.VK_0&&k<=KeyEvent.VK_9&&m.answer.length()<7)m.answer+=(char)('0'+k-KeyEvent.VK_0);else if(k==KeyEvent.VK_MINUS&&m.answer.isEmpty())m.answer="-";}}if((MODE==2||MODE==5)&&k==KeyEvent.VK_SPACE)m.attack();}
        public void keyReleased(KeyEvent e){m.keys.remove(e.getKeyCode());}public void keyTyped(KeyEvent e){}
        public void mousePressed(MouseEvent e){requestFocusInWindow();mx=e.getX();my=e.getY();if(MODE==6)m.dragging=true;else if(MODE==2||MODE==5)m.attack();else if(MODE==1||MODE==4){int wx=(int)((e.getX()+m.x-W/2)/TILE),wy=(e.getY()+500)/TILE;if(wx>=0&&wx<100&&wy>=0&&wy<70){if(SwingUtilities.isLeftMouseButton(e))m.world[wx][wy]=0;else if(SwingUtilities.isRightMouseButton(e))m.world[wx][wy]=m.selected;}}}
        public void mouseReleased(MouseEvent e){m.dragging=false;}public void mouseDragged(MouseEvent e){mx=e.getX();my=e.getY();}public void mouseMoved(MouseEvent e){mx=e.getX();my=e.getY();}public void mouseClicked(MouseEvent e){}public void mouseEntered(MouseEvent e){}public void mouseExited(MouseEvent e){}
    }
    // Used only by the character renderer to change the background through key controls.
    static class App extends JFrame {App(){super(TITLE);setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);setContentPane(new Board());pack();setLocationRelativeTo(null);setResizable(false);setVisible(true);}}
    static void selfTest(){Model m=new Model();m.tick();if(m.world.length!=100||m.world[0].length!=70)throw new IllegalStateException("World initialization failed");if(MODE==2){m.attack();if(m.bossHp>=500)throw new IllegalStateException("Boss attack failed");}if(MODE==3){m.startMemory();if(m.equation.isEmpty())throw new IllegalStateException("Memory game did not start");}if(MODE==5){m.attack();if(m.score==0)throw new IllegalStateException("Attack did not register");}Board b=new Board();b.timer.stop();BufferedImage image=new BufferedImage(W,H,BufferedImage.TYPE_INT_ARGB);Graphics2D g=image.createGraphics();b.paint(g);g.dispose();System.out.println("SELF-TEST OK: "+TITLE+" | model + render initialized");}
    public static void main(String[] args){if(args.length>0&&args[0].equals("--self-test")){selfTest();return;}SwingUtilities.invokeLater(()->new App());}
}
