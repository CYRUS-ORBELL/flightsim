import processing.sound.*;

SoundFile movingSound;


float camX = 0,camY = 0, camZ =  (600/2.0) / tan(PI*30.0 / 180.0);
float yaw = 0, pitch = 0, roll =0;    
float sensitivity = 0.005;
float speed = 5;
boolean left, right, forward, back;
float floor = 430;
float ceiling = -100;



void setup() {
  size(1000, 800, P3D);
  movingSound = new SoundFile(this, "helicopterBlades.wav");
  movingSound.loop();
  
}

void draw() {
  background(30);

  if(camY>floor){
      camY -= 10;
  }else if(camY <ceiling){
    camY += 10;
  }

  if(forward){
    camX += sin(yaw) * speed;
    camZ -= cos(yaw) *speed;
    if(camY<floor && camY> ceiling){
      camY += sin(pitch) *speed;
    }
    
  }
  if(back){
    camX -= sin(yaw) * speed;
    camZ += cos(yaw) *speed;
    if(camY<floor && camY> ceiling){
      camY -= sin(pitch) *speed;
    }
  } 
  if(left){
    camX -= cos(yaw) * speed;
    camZ -= sin(yaw) *speed;
  }
  if(right){
    camX += cos(yaw) * speed;
    camZ += sin(yaw) *speed;
  }

  float facingX =  cos(pitch) * sin(yaw);
  float facingY =  sin(pitch);
  float facingZ =  -cos(pitch) * cos(yaw);

  //**
  float rx = -facingZ, ry = 0, rz = facingX;
  float rLen = sqrt(rx*rx + rz*rz);
  rx /= rLen;  rz /= rLen;

  // camera up (unrolled) = right x forward
  float ux = ry*facingZ - rz*facingY;
  float uy = rz*facingX - rx*facingZ;
  float uz = rx*facingY - ry*facingX;

  float upX = ux * cos(roll) + rx * sin(roll);
  float upY = uy * cos(roll) + ry * sin(roll);
  float upZ = uz * cos(roll) + rz * sin(roll);
  print(ux,uy,uz);

  //*/

  camera(camX, camY, camZ, 
        camX + facingX, camY + facingY, camZ + facingZ, 
        upX, upY, upZ);



    //sound 
  if(forward || back || left || right){
    movingSound.rate(1.2);       
    movingSound.amp(3);    
  }else{
    movingSound.rate(1);       
    movingSound.amp(1); 
  }

  //world
  lights();
  fill(118, 171, 174);
  box(45,900,45);
  translate(0,500,0);
  fill(0,0,255);
  box(9999,1,9999);
  fill(255, 215, 88);
  noStroke();
  translate(0,200,0);
  sphere(500);
} 

void mouseDragged() {
  float dx = (mouseX - pmouseX) * sensitivity;
  float dy = (mouseY - pmouseY) * sensitivity;
  if (mouseButton == LEFT) {
    yaw   += dx;
    pitch += dy;
    pitch = constrain(pitch, -HALF_PI + 0.01, HALF_PI - 0.01);
  } else if (mouseButton == RIGHT) {
    roll -= dx;   
  }
}



void keyPressed() {
  if (key == 'w') forward = true;
  if (key == 'a') left = true;
  if (key == 'd') right = true;
  if (key == 's') back = true;
}

void keyReleased() {
  if (key == 'w') forward = false;
  if (key == 'a') left = false;
  if (key == 'd') right = false;
  if (key == 's') back = false;
}